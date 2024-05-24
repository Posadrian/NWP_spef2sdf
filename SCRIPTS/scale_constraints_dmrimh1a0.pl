#!/usr/intel/bin/perl

use Getopt::Long;

&GetOptions("block:s"       => \$opt_template,
            "ward:s"        => \$opt_ward,
            "tech:s"        => \$opt_tech,
            "from:s"        => \$opt_from,
            "to:s"          => \$opt_to,
            "file:s"        => \$opt_file,
            "from_param:s"  => \$opt_from_param,
            "to_param:s"    => \$opt_to_param,
            "from_uncertainty:s"  => \$opt_from_uncert,
            "to_uncertainty:s"    => \$opt_to_uncert,
            "speckle"       => \$opt_speckle,
            "d"             => \$opt_debug,
        ) || &usage;


sub usage {
  warn "scale_constraints.pl -from <corner> -to <corner> -file <ioc_file> [-from_param <global_clock_param_file>] [-to <global_clock_param_file>] [-outf <outfile>]\n";
  warn "    New IO Constraints is written to STDOUT\n";
  warn "    Required Switches:\n";
  warn "        -from <corner>                            :  source corner from which to scale from\n";
  warn "        -to   <corner>                            :  destination corner from which to scale to\n";
  warn "        -file <ioc_file>                          :  Input constraint file\n";
  warn "    Optional Switches:\n";
  warn "        -from_param <clock_param_file>     :  Get source corner clock data from clock_param file \n";
#  warn "                                                         Default:  $WARD/collateral/timing_<source_corner>/global_clock_params.tcl\n";
  warn "                                                         Default:  $ENV{ward}/runs/${opt_template}/${opt_tech}/release/latest/clock_collateral/${opt_template}_clock_params_${opt_from}.tcl\n";
  warn "        -to_param <clock_param_file>       :  Get dest corner clock data from clock_param file \n";
#  warn "                                                         Default:  $WARD/collateral/timing_<dest_corner>/global_clock_params.tcl\n";
  warn "                                                         Default:  $ENV{ward}/runs/${opt_template}/${opt_tech}/release/latest/clock_collateral/${opt_template}_clock_params_${opt_to}.tcl\n";
  warn "        -from_uncertainty <clock uncertainty file>     :  Get source corner clock uncertainty from clock_uncertainty file \n";
#  warn "                                                         Default:  $WARD/collateral/timing_<source_corner>/global_clock_params.tcl\n";
  warn "                                                         Default:  $ENV{ward}/runs/${opt_template}/${opt_tech}/release/latest/clock_collateral/clock_uncertainty_${opt_from}.tcl\n";
  warn "        -to_uncertainty <clock uncertainty file>       :  Get dest corner clock uncertainty from clock_uncertainty file \n";
#  warn "                                                         Default:  $WARD/collateral/timing_<dest_corner>/global_clock_params.tcl\n";
  warn "                                                         Default:  $ENV{ward}/runs/${opt_template}/${opt_tech}/release/latest/clock_collateral/clock_uncertainty_${opt_to}.tcl\n";
  warn "        -d                                        :  debug switch\n";
  warn "\n";
  exit(1);
}


########################################################
##   Switch/Data checking
########################################################
if ($opt_template eq "") {
  warn "-E-  Block not specified with -block <block> option\n";
  warn "-E-    Can not continue\n";
  exit(1);
}
if ($opt_ward eq "") {
  warn "-E- Ward was not specified with -ward option\n";
  warn "-E-   exiting...\n";
  exit(1);
}
if ($opt_tech eq "") {
  warn "-E- Tech was not specified with -tech option\n";
  warn "-E-   exiting...\n";
  exit(1);
}

if ($opt_from eq "") {
  warn "-E-  Required switch: '-from <corner>'  was not specified.\n";
  warn "-E-    Can not continue.\n";
  warn "-E-  Usage:\n";
  &usage;
}
if ($opt_to eq "") {
  warn "-E-  Required switch: '-to <corner>'  was not specified.\n";
  warn "-E-    Can not continue.\n";
  warn "-E-  Usage:\n";
  &usage;
}
if ($opt_file eq "") {
  warn "-E-  Required switch: '-file <ioc_file>'  was not specified.\n";
  warn "-E-    Can not continue.\n";
  warn "-E-  Usage:\n";
  &usage;
}

# The rest of the options are optional.  If they are empty, add the default.
if ($opt_from_param eq "") { $opt_from_param = "$ENV{ward}/runs/${opt_template}/${opt_tech}/release/latest/clock_collateral/${opt_template}_clock_params_${opt_from}.tcl" }
if ($opt_to_param eq "") { $opt_to_param = "$ENV{ward}/runs/${opt_template}/${opt_tech}/release/latest/clock_collateral/${opt_template}_clock_params_${opt_to}.tcl" }

if ($opt_debug) { print "from_param = $opt_from_param\n"; }
if ($opt_debug) { print "to_param = $opt_to_param\n"; }

# Check for existance of required input files
&file_exists($opt_file);
&file_exists($opt_from_param);
&file_exists($opt_to_param);

# create my db variable that I use all over the place
my $db = +{};
# Store all the switches in the var
$db->{from_corner} = $opt_from;
$db->{to_corner}   = $opt_to;
$db->{ioc_file}    = $opt_file;
$db->{from_param}  = $opt_from_param;
$db->{to_param}    = $opt_to_param;
$db->{from_uncertainty}  = $opt_from_uncert;
$db->{to_uncertainty}    = $opt_to_uncert;

# Step #1 - Read the 'from' global_clock_params.tcl file and get the clock information for that corner
$db->{corner_data} = +{};
&ReadGlobalClockParams($db->{from_param}, $db->{from_corner}, $db->{corner_data});
&ReadGlobalClockParams($db->{to_param},   $db->{to_corner},   $db->{corner_data});
&ReadClockUncertainty($db->{from_uncertainty}, $db->{from_corner}, $db->{corner_data});
&ReadClockUncertainty($db->{to_uncertainty}, $db->{to_corner}, $db->{corner_data});

# Step #2 - Calculate the scale factos of the constraints
&calcScaleFactors($db);

# Step #3 - Now that I have the scale factors, open up the IOC file and look for 
&scale_ioc($opt_file, $db->{from_corner}, $db->{to_corner}, $db);



sub scale_ioc {
  my ($file, $from, $to, $db) = @_;
  my $clock;
  my $val;
  my $scaled_val;
  my $fh = $db->{outfh};
  # Open the source IOC file
  open(IN, "gzcat -f $file|");
  if ($opt_speckle) { 
    while(<IN>) {
     # Look for certain things in the IO constraint file and scale them
     if (/\^\s*\#/) { print; next; }
     if (/(DELAY|CHECK|VALID)/) {
       ($clock) = (/\-clock\s+(.+?)\s+/);
       ($val) = (/-time\s(\d+\.*\d*)/);
       $clock =~ s/_VIRTUAL//g;
       if (/(DELAY)/) {
         $scaled_val = sprintf "%.2f", $val * 1;
       } else {
         $scaled_val = sprintf "%.2f", $val * $db->{scale_factors}{$from}{$to}{$clock};
       }
       if ($opt_debug) { print "Scaling: value=$val, sf = $db->{scale_factors}{$from}{$to}{$clock}, scaled_value = $scaled_val\n"; }
       #bmw 1/4/21 - Changed due to not matching when the value was specified before the clock
       #s/(set_\w+_delay.+) $val (.+)/$1 $scaled_val $2/;
       #s/(set_\w+_delay.*)\s+\d+\.*\d*(.+)/$1 $scaled_val $2/;
       s/(.* -time) $val (.+)/$1 $scaled_val $2/;
       print;
       next;
     }
    
     # Change create_clock commands for VIRTUAL clocks
     if (/ISCLOCK/) {
       if (/ref_clk/) {
        ($clock) = (/-ref_clk\s+(.+?)\s+/);
       } else {
        ($clock) = (/^(.+?)\s+/);
       }
       $clock =~ s/_VIRTUAL//g;
       $period =~ (/-period\s+(.+?)\s*/);
       $fall =~ (/-fall\s+(.+?)\s*/);
       $new_period = $db->{corner_data}{$to}{$clock}{period};
       $new_fall = $db->{corner_data}{$to}{$clock}{fall};
       if ($opt_debug) { print "Changing CT: clock: $clock, new_value=$new_period, $new_fall\n"; }
       s/\-period\s+.+?(\s)/\-period $new_period$1/;
       s/\-fall\s+.+?(\s)/\-fall $new_fall$1/;
       print;
       next
     }
     print;
    }
    close IN;
  } else {
    while(<IN>) {
     # Look for certain things in the IO constraint file and scale them
     if (/\^\s*\#/) { print; next; }
     if (/set_(input|output)_delay/) {
       ($clock) = (/\-clock\s+(.+?)\s+/);
       #print "clock = $clock\n";
       ($val) = (/\s(-?\d+\.*\d*)/);
       #print "val = $val\n";

       if ($val eq "") {
           $val = "\$constraint";
           if (/ -fall /) {print; next; }
       }
       #print "val = $val\n";
       $clock =~ s/_VIRTUAL//g;
       my $scaled_num = $db->{scale_factors}{$from}{$to}{$clock};
       if ($opt_debug) { print "scaled number = $scaled_num\n"; }
       #bmw 10/4/21 - Changed to handle negative number scaling properly
       #  The first attempt at handling negative numbers fixed the syntax issue, but a scale factor > 1 produced an easier constraint for negative numbers and a harder constraint for positive numbers and vice versa
       my $sf = sprintf "%.2f" , $db->{scale_factors}{$from}{$to}{$clock};
       
       
       if ($val >= 0 && $val ne "\$constraint") {
           #print "val = $val : val gt 0\n $sf";
         $scaled_val = sprintf "%.2f", $val * $db->{scale_factors}{$from}{$to}{$clock};
       } elsif ($val < 0) {
           #print "val = $val : val lt 0\n";
         my $new_val = abs($val);
         $scaled_val = -($new_val + ($new_val - ($sf*$new_val)));
       } elsif ($val eq "\$constraint") {
           $scaled_val = "[expr \$constraint * $sf]";
           #print "val = $val : val  empty scaled val : $scaled_val\n";
           print "  set constraint $scaled_val\n";
       }
       if ($opt_debug) { print "Scaling: value = $val, sf = $db->{scale_factors}{$from}{$to}{$clock}, scaled_value = $scaled_val\n"; }
       #bmw 1/4/21 - Changed due to not matching when the value was specified before the clock
       #s/(set_\w+_delay.+) $val (.+)/$1 $scaled_val $2/;
       #s/(set_\w+_delay.*)\s+\d+\.*\d*(.+)/$1 $scaled_val $2/;
       #s/(set_\w+_delay.*-clock .* -?)$new_val (.+)/$1$scaled_val $2/;
       #s/(set_\w+_delay.*-clock .* -?)$new_val (.*)/$1$scaled_val $2/;
       s/(set_\w+_delay.+) $val (.+)/$1 $scaled_val $2/;
       print;
       next;
     }

     
     # Change create_clock commands for VIRTUAL clocks
     if (/create_clock/) {
       ($clock) = (/\-name\s+(.+?)\s+/);
       $clock =~ s/_VIRTUAL//g;
       $period =~ (/-period\s+(.+?)\s*/);
       $new_period = $db->{corner_data}{$to}{$clock}{period};
       if ($opt_debug) { print "Changing CT: clock: $clock, new_value=$new_period\n"; }
       s/\-period\s+.+?(\s)/\-period $new_period$1/;
       print;
       next
     }
     print;
    }
    close IN;
  }
}
  
sub calcScaleFactors {
  my ($db) = @_;
  
  foreach my $fc (keys %{$db->{corner_data}}) {
    next if ($fc eq "");
    foreach my $fclock (keys %{$db->{corner_data}{$fc}}) {
      my $from_period = $db->{corner_data}{$fc}{$fclock}{period};
      next if ($from_period == "");
      my $from_uncertainty = $db->{corner_data}{$fc}{$fclock}{uncertainty};
      my $eff_from_period = $from_period - 0.3333*$from_uncertainty;
      if ($opt_debug) { print "From info: fc = '$fc, Clock = '$fclock', Period= '$from_period', Uncertainty = '$from_uncertainty', Effective From Period = '$eff_from_period'\n"; }
      foreach my $tc (keys %{$db->{corner_data}}) {
        next if ($tc eq "");
        next if ($fc eq $tc);
        my $to_period = $db->{corner_data}{$tc}{$fclock}{period};
        next if ($to_period == "");
        my $to_uncertainty = $db->{corner_data}{$tc}{$fclock}{uncertainty};
        my $eff_to_period = $to_period - 0.3333*$to_uncertainty;
        if ($opt_debug) { print "To info: tc = '$tc, Clock = '$fclock', Period= '$to_period', Uncertainty = '$to_uncertainty', Effective To Period = '$eff_to_period'\n"; }
        if ($opt_debug) { print "From info_2: fc = '$fc, Clock = '$fclock', Period= '$from_period', Uncertainty = '$from_uncertainty', Effective From Period = '$eff_from_period'\n"; }
        next if ($eff_from_period == 0);
        #my $scale_factor = $eff_to_period / $eff_from_period;
        my $scale_factor = sprintf "%.2f", $eff_to_period / $eff_from_period;
        if ($opt_debug) { print "Scale factor for $fclock = $scale_factor\n"; }
        #my $scale_factor = $to_period / $from_period;
        $db->{scale_factors}{$fc}{$tc}{$fclock} = $scale_factor;
        if ($opt_debug) { print "-D-   Scale Factor: ($fc -> $tc) clock = $fclock scale factor = $scale_factor\n"; }
      }
    }
  }
  return;
}

sub ReadGlobalClockParams {
  my ($gcp_file, $corner_name, $db) = @_;

  open(IN, "gzcat -f $gcp_file|");
  
  while(<IN>) {
    next if (/^\s*\#/);
    next if (/^\s*$/);
    chomp;

    if (/^\s*set periodCache\((.+?)\)\s+(\d+)/) {
      $db->{$corner_name}{$1}{period} = $2;
      #warn "Storing '$1', Period='$2'\n";
      #print "Storing '$1', Period='$2'\n";
      if ($opt_debug) { print "Storing '$1', Period='$2'\n"; }
    }
    if (/^\s*set waveCache\((.+?)\)\s+\{\d+ (\d+)/) {
      $db->{$corner_name}{$1}{fall} = $2;
      #warn "Storing '$1', Fall='$2'\n";
      #print "Storing '$1', Fall='$2'\n";
      if ($opt_debug) { print "Storing '$1', Fall='$2'\n"; }
      next;
    }
  }
  close IN;
}

sub ReadClockUncertainty {
  my ($cuncert_file, $corner_name, $db) = @_;

  open(IN, "gzcat -f $cuncert_file|");
  
  while(<IN>) {
    next if (/^\s*\#/);
    next if (/^\s*$/);
    chomp;

    if (/^\s*set_clock_uncertainty.*-setup.*rise_from.*get_clocks -quiet \{(.+?) .*rise_to.*get_clocks -quiet \{(.+?) .*\s+\[expr (\d+)/) {
        if ($opt_debug) { print "\\\\\\\\\\\\\\\\\\\\\\\\ Storing Clock = '$1', Uncertainty = '$3'\n"; }
        my ($baseclk1, $domain) = split(/_vccddrd/, $1);
        my ($baseclk2, $domain) = split(/_vccddrd/, $2);
      if ($baseclk1 eq $baseclk2){
        $db->{$corner_name}{$baseclk1}{uncertainty} = $3;
        if ($opt_debug) { print "Storing Clock = '$baseclk1', To Clock = '$baseclk2', Uncertainty = '$3'\n"; }
      }
    }
    if (/^\s*set_clock_uncertainty.*-setup.*-from.*get_clocks -quiet \{(.+?) .*-to.*get_clocks -quiet \{(.+?) .*\s+\[expr (\d+)/) {
        if ($opt_debug) { print "######################## Storing Clock = '$1', Uncertainty = '$3'\n"; }
        my ($baseclk1, $domain) = split(/_vccddrd/, $1);
        my ($baseclk2, $domain) = split(/_vccddrd/, $2);
      if ($baseclk1 eq $baseclk2){
        $db->{$corner_name}{$baseclk1}{uncertainty} = $3;
        if ($opt_debug) { print "Storing Clock = '$baseclk1', To Clock = '$baseclk2', Uncertainty = '$3'\n"; }
      }
    }
  }
  close IN;
}


sub file_exists {
  my ($file) = @_;
  if (! -e $file) {
    warn "-E-  file '$file' does not exist!\n";
    warn "-E-     Can not continue\n";
    exit(1);
  }
}


