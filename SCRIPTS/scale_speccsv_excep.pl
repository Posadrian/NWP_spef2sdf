#!/usr/intel/bin/perl
# -----------------------------------------------------------------------------------------

# -----------------------------------------------------------------------------------------
# Author:  kroy1
# Date  :  Jul 06, 2023
# Desc  :  Script to scale nom ioc to other corners 
#       
# Notes : One line perl subsitution command:
#       : perl -p -e 's/SOURCEFILE\s+"bsl1qs.ifc"/SCANSOURCEFILE "bsl1qs.ifc"/i;'
#       :
#       : An example of how to do a powerful one line regx greps
#       : grep MSFF bs*.hdl | perl -p -e 'print if /\d\d\d/;'
#       :
#       : Here are some BKM's from JackL's scripts writing techniques:
#       :
#       : - Use [] for optional switches, <> around string arguments
#       : - $usage = "$0 fub <fub> -ward <ward> [-no_sim]"
#       : - $0 is a magic perl variable with the full path to the program being called
# -----------------------------------------------------------------------------------------

use strict;
#use warnings;
use Getopt::Long;
use POSIX qw(ceil);
#use lib '/nfs/site/home/kroy1/knh_fct_scripts/perl/pkgs';
#use IOC::Scale;
# -----------------------------------------------------------------------------------------
# Check args
# -----------------------------------------------------------------------------------------
## Set output to flush regularly
##
select((select(STDOUT),$| = 1)[0]);
select((select(STDERR),$| = 1)[0]);


# Set Default Values for Args
my $lward = $ENV{'WARD'}; # Local ward
my $cwd  = `pwd`; chomp $cwd;
my $debug = 0 ;
my $csv_file = "";
my $cfg_file = "";
my $clk_params_file = "";

# Parse Args from Command Line
$Getopt::Long::ignorecase = 1;
$Getopt::Long::autoabbrev = 1;
&GetOptions(
    "csv=s"    =>  \$csv_file,
    "cfg=s"    =>  \$cfg_file,
    "clkp=s"   =>  \$clk_params_file,
    "debug=s"  =>  \$debug,
    "help|h"   =>  \&help
) || exit(0);  # default message gets printed 'Unknown option: ... ' and then exits 

sub help 
{
   print "\nUsage:";
   print "\n\t $0 -csv <speccsv file> -clkp <clk params> [-cfg <cfg file>] [-debug <0|1>]\n\n";
   exit(0);
}

# ----------------------------------------------------------------------------------------- 
# Global Variables
# ----------------------------------------------------------------------------------------- 
my $scenario;
my $new_file = $csv_file;

# scale input delays to 40% CT; output delays to 60% CT
my $sf_in   = 0.45;
my $sf_out  = 0.45;
my $roundto = 25;

$scenario = $clk_params_file;
$scenario =~ s/.*_params_//; 
$scenario =~ s/.tcl/.csv/; 

$new_file =~ s/.*\///;
$new_file =~ s/.csv//;
$new_file = "$cwd/${new_file}.scaled.$scenario";
my $log_file = $new_file . ".log";

#my $scaler = IOC::Scale->new();

my %clk_ct;
my %clk_sf;

# -----------------------------------------------------------------------------------------  
# Main Procedure
# -----------------------------------------------------------------------------------------  

# 1.0 Data Setup
# **************

## 1.1 Read in Clock Params files. 
## ==========================================================================================
&info_msg("Reading Clock Params File : $clk_params_file");
# Open FileHandle
open (IN, "$clk_params_file") or die "Could not open file: $clk_params_file\n" ;
# Example params file line: set periodCache(xtalclk) 35200
while (<IN>) {
    my $line = $_;
    chomp $line;
    if ( $line =~ m/set periodCache\((\w+)\)\s+(\d+\.?\d+)/ ) {
        my $clock = $1;
        my $period = $2;
        $clk_ct{$clock} = $period;
    }
}

close IN;

if ($debug) {
    print "Debugging hash storing clock periods...\n";
    foreach my $k (sort keys %clk_ct) {
        print "$k: $clk_ct{$k}\n";
    }
}

## 1.1b Read in Clock Cfg file with scaling factors. 
## ==========================================================================================
# Open FileHandle
if(-e $cfg_file) {
  &info_msg("Reading Cfg File : $cfg_file");
  open (IN, "$cfg_file"); 
  # Example line: rstbusclk,in,0.1   <-- this will set a sf of 0.1 on rstbusclk-ed input ports
  my @vals;
  while (<IN>) {
    if(!/^#/) {
      my $line = $_;
      chomp $line;
      @vals = split(',', $line, -1);
      my $clk = $vals[0];
      my $dir = $vals[1];
      my $sf  = $vals[2];
      my $tag = "$clk,$dir";
      $clk_sf{$tag} = $sf;
    }   
  }
}

close IN;

if ($debug) {
    print "Debugging hash storing scaling factor overrides...\n";
    foreach my $k (sort keys %clk_sf) {
        print "$k: $clk_sf{$k}\n";
    }
}

## 1.2 Read in SPEC CSV file with vrf delays. Spec delay (non-ft) updated as follows:
## ==========================================================================================
## Clock                 DataVrfDelay    DataSpecDelay     Dir      Comment
## ==========================================================================================
## default_clk           V               V                 all      no change
## regular,CT<3ns        V>0.3CT  ?      0.45*CT : 0.3*CT   in
## regular,CT<3ns        V>0.3CT  ?      0.45*CT : 0.3*CT   out
## regular,CT>3ns        V>0.1CT  ?      0.2*CT : 0.1*CT   in
## regular,CT>3ns        V>0.1CT  ?      0.2*CT : 0.1*CT   out
#
## ==========================================================================================

&info_msg("Reading SPEC CSV File : $csv_file");
# Open FileHandle
open (IN, "$csv_file") or die "Could not open file: $csv_file\n" ;
# Parse SPEC CSV File
# Example header: Module,Port,PortType,Dir,Slack,Delay(ps),RefClock,RefClkEdge,RefClockPin,FeedthruPort,Status,Update,Comment
# Example lines: paraccasf,sbpe_paraccasf_ufi_asf_hiop_fabric_ufi_a2f_data_0_A2F_data_LL_msg_ack,data,in,-9999,100,default_clk,r,NA,NA

open (OUT, ">$new_file") or die "Could not open file: $new_file\n" ;
open (LOG, ">$log_file") or die "Could not open file: $log_file\n" ;

my @hdr;
my @vals;
my %hdr_ix;
my %clk_port;
my @newlines;
# if some bits of bus are on default clock, map to clock on other bits. Use 30% CT for delay (later change to median spec)
my %bus_default_clk; 

while (<IN>) {
    s/\r//g;  # Remove the ^M character
    my $line = $_;
    chomp $line;
    # if header, find field indices
    if(/^Module/) {
       print OUT "$line\n";
       @hdr = split(',', $line);
       for( my $i=0; $i<@hdr; $i++) {
            $hdr_ix{$hdr[$i]} = $i;
            print LOG "HDR $i: $hdr[$i] ";
       }
       print LOG "\n";
    } else {
       print LOG "Line: $line\n";
       @vals  = split(',', $line, -1);
       #@vals = map { $_ eq '' ? 'NAL' : $_ } @vals;

       for( my $i=0; $i<@vals; $i++) {
            print LOG "VALS $i: $vals[$i] ";
       }
       print LOG "\n";
       # Default scaling factor is 0.4 for in, and 0.6 for out ports
       my $port  = $vals[$hdr_ix{Port}];
       my $clkport = $vals[$hdr_ix{RefClockPin}];
       my $bus   = $port;
          $bus =~ s/\[.*//;
       my $dir   = $vals[$hdr_ix{Dir}];
       #my $sf    = $dir eq "in" ? $sf_in : $sf_out ; 
       my $sf    = 1;
       my $dly   = $vals[$hdr_ix{"Delay(ps)"}];
       my $clk   = $vals[$hdr_ix{RefClock}];
       my $ct    = $clk_ct{$clk};
       my $is_ft = ($vals[$hdr_ix{FeedthruPort}] eq "NA") || ($vals[$hdr_ix{FeedthruPort}] eq "")  ? 0 : 1 ;
       my $frz_spec  = ($vals[$hdr_ix{Status}] eq "HEALER") || ($vals[$hdr_ix{Status}] eq "")  ? 0 : 1 ;
       #my $is_ft = 0 ;
       #if ( $vals[$hdr_ix{FeedthruPort}] ne "NA" and $vals[$hdr_ix{FeedthruPort}] != "") {
       #    $is_ft = 1;
       #}
       ## New Spec Delay calculated based on truth table; do nothing for default_clk
       my $new_dly = $dly;
       my $newline = $line;
       my $tag = "$clk,$dir";
       print LOG "CLK: $clk is_ft: $is_ft\n";
       if ($frz_spec) {
           push(@newlines, $newline);
           print LOG "STATUS: $vals[$hdr_ix{Status}] skipping scaling process\n";
           next;
       }
       if( $clk ne "default_clk" and $clk ne "" and $clkport ne "" and $clkport ne "NA" and $is_ft==0) {
          print LOG "Main loop - CLK: $clk, is_ft: $is_ft\n";
	  if( not exists $clk_port{$clk} ) {
            $clk_port{$clk} = $clkport;
          }
          # if cfg override provided, use this sf
          if( exists $clk_sf{$tag} ) {
	    $sf = $clk_sf{$tag};
          } elsif( $ct < 3000 ) {
              #print LOG "if CT < 3ns - CLK: $clk, is_ft: $is_ft, sf: $sf\n";
              if( $dly <= 0.2*$ct ) {
                  $sf = 0.2;
                  print LOG "if DLY < 20% - CLK: $clk, is_ft: $is_ft, sf: $sf\n";
              } elsif ($dly >= 0.8*$ct) {
                  $sf = 0.8;
                  print LOG "if DLY > 80% - CLK: $clk, is_ft: $is_ft, sf: $sf\n";
              }
              print LOG "if DLY 20% - 80% - CLK: $clk, is_ft: $is_ft, sf: $sf\n";
          } else {
	    # slow clocks
	    $sf = 0.2;
            print LOG "if slow clock - CLK: $clk, is_ft: $is_ft, sf: $sf\n";
            if( $dly <= 0.1*$ct ) { $sf = 0.1; }
            print LOG "if slow clock and delay <= 10% - CLK: $clk, is_ft: $is_ft, sf: $sf\n";
          }
          if ($sf < 1) {
              $new_dly  = $ct*$sf;
          }
          print LOG "Truth Table: Old Delay: $dly, New Delay: $new_dly, CT: $ct, sf: $sf\n"; 
       }
       # Round up new delay to nearest multiple of 25?
       $new_dly  = int( ceil($new_dly/$roundto))*$roundto ; 
       $vals[$hdr_ix{"Delay(ps)"}] = $new_dly;
       if ($vals[$hdr_ix{"Status"}] eq "HEALER" || $vals[$hdr_ix{"Status"}] eq "") {
           $vals[$hdr_ix{"Status"}] = "DEF" ;
                 
       }
       if ($vals[$hdr_ix{"Update"}] eq "HEALER" || $vals[$hdr_ix{"Update"}] eq "") {
           $vals[$hdr_ix{"Update"}] = "UNACK" ;
                 
       }
       #print "TEST: $vals[$hdr_ix{Comment}] $hdr_ix{RefClock} $hdr_ix{Comment}\n";
       $newline = join(",", @vals);
       my $diff  = $new_dly - $dly;
       print LOG "Old Delay: $dly, New Delay: $new_dly, CT: $ct, sf: $sf, Diff: $diff\n"; 
       #print OUT "$newline\n";
       push(@newlines, $newline);
       # note bus clock and delay
       if($clk ne "default_clk" and $clk ne "" and not exists $bus_default_clk{$bus}{$clk}) {
	  $bus_default_clk{$bus}{$clk} = $new_dly;
	  print LOG "Creating bus clock entry for $bus : $clk\n";
       }
    }
}

if ($debug) {
    print "Debugging hash storing default bus clocks ...\n";
    foreach my $bus (sort keys %bus_default_clk) {
       foreach my $c (sort keys %{$bus_default_clk{$bus}}) {
         print "$bus, $c: $bus_default_clk{$bus}{$c}\n";
       }
    }
}

# Write out newlines after fixing default_clocks on buses
my @vals;
foreach my $line (@newlines) {
   my $newline = $line;
   @vals     = split(',', $line, -1);
   my $port  = $vals[$hdr_ix{Port}];
   my $clkport  = $vals[$hdr_ix{RefClockPin}];
   my $bus   = $port;
   $bus =~ s/\[.*//;
   my $clk   = $vals[$hdr_ix{RefClock}];
   my $dly   = $vals[$hdr_ix{"Delay(ps)"}];
   my $is_ft = ($vals[$hdr_ix{FeedthruPort}] eq "NA") || ($vals[$hdr_ix{FeedthruPort}] eq "")  ? 0 : 1 ;
   if( !$is_ft && ($clk eq "default_clk" or $clk eq "" or $clkport eq "" or $clkport eq "NA")) {
      my $fix_default_clk = 0;
      foreach my $c (sort keys %{$bus_default_clk{$bus}}) {
         $vals[$hdr_ix{RefClock}] = $c;
         $vals[$hdr_ix{RefClockPin}] = $clk_port{$c};
         $vals[$hdr_ix{"Delay(ps)"}] = $bus_default_clk{$bus}{$c};
         if ($vals[$hdr_ix{Comment}] ne "") {
             $vals[$hdr_ix{Comment}] .= ";default_clk_fix";
         } else {
             $vals[$hdr_ix{Comment}] .= "default_clk_fix";
         }
         $newline = join(",", @vals);
         print OUT "$newline\n";
	 $fix_default_clk = 1;
      }
      if (!$fix_default_clk) {
        print OUT "$line\n";
      }
   } else {
     print OUT "$line\n";
   }
}   
#print OUT "$_\n" for @newlines;

close IN;
&info_msg("Done Reading: $csv_file");
close OUT;
close LOG;
&info_msg("Done Writing New CSV:  $new_file");
&info_msg("Done Writing Log file: $log_file");

# xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx #

# SUBROUTINES
# -----------------------------------------------------------------------------------------  

sub info_msg
{
   my $msg = shift;
   my $date = `date +"\%a \%b \%d \%H:\%M:\%S \%Y"`;
   $date =~ s/^\s+//;
   $date =~ s/\s+$//;
   print "-I- [$date] : $msg\n";
}

sub syscmd
{
   my $date = `date +"\%a \%b \%d \%H:\%M:\%S \%Y"`;
   $date =~ s/^\s+//;
   $date =~ s/\s+$//;
   my $cmd = $_[0];
   print "-I- [$date] : $cmd\n";
   system("$cmd");
}




# @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@  #
# BACKLOG
# =============================================================================================================================================================  #



