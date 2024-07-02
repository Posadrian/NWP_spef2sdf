#!/usr/intel/bin/tcsh -f

# Check if PROJ_ARCHIVE environment variable is set
if ($?PROJ_ARCHIVE) then
    echo "PROJ_ARCHIVE is set. Please run this script under a new xterm without any env setup."
    exit 1
endif

# Check if a block name is provided
if ($#argv != 1) then
    echo "Usage: $0 <block_name>"
    exit 1
endif

set block_name = $argv[1]
set dir_name = "cv_hook_$block_name"

# Check if directory exists
if (-d $dir_name) then
    echo -n "Directory $dir_name already exists. Remove it? (y/n): "
    set answer = $<
    if ($answer == "y" || $answer == "Y") then
        rm -rf $dir_name
        mkdir $dir_name
        echo "Directory $dir_name recreated."
    else
        echo "Operation cancelled."
        exit 1
    endif
else
    mkdir $dir_name
    echo "Directory $dir_name created."
endif
echo "#\!/usr/intel/bin/tcsh -f" > $dir_name/single_run.cmd
#echo "#!/usr/intel/bin/tcsh" > $dir_name/run.cmd
echo '$SETUP_R2G'" -b $block_name" >> $dir_name/single_run.cmd
echo '/nfs/site/disks/xpg_dmrhub_0156/git/GOLDEN_SPEC/sdf/auto_update_hook.tcsh' >> $dir_name/single_run.cmd
echo 'exit' >> $dir_name/single_run.cmd
chmod +x $dir_name/single_run.cmd
/p/hdk/bin/cth_psetup -p dmr -cfg DMRIMH1A0_0p5_g1i -ward $dir_name -cmd single_run.cmd
echo "you can use below command to start cv run immediately with the hooked check-in"
echo "/p/hdk/bin/cth_cr -p dmr -b $block_name -workspace PVASM_DMRIMH1A0_0P5 -kill -rerun"
