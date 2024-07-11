cp dmrimh1.vrf.csv dmrimh1.vrf.csv.ddr
sed -i 's/CONMAN_NOSPEC/ddr1chg4/' dmrimh1.vrf.csv

cp dmrimh1.vrf.csv dmrimh1.vrf.csv.phase
#cat dmrimh1.vrf.csv.1 | awk 'BEGIN {FS=OFS=","} {if ($8 == "fall") {intlat = $12-$13;$13 = intlat;$14 =intlat + $12 ;} } {print}' > dmrimh1.vrf.csv
#cat dmrimh1.vrf.csv.phase | awk 'BEGIN {FS=OFS=","} {if ($8 == "fall" ) {if ($4 ~ /uclk_/ || $4 ~ /dficlk/ || $4 ~ /lfclk_2g_/) {intlat = 350; } else {intlat = $12-$13;} $13 = intlat;$14 =intlat + $12 ;} } {print}' > dmrimh1.vrf.csv
cat dmrimh1.vrf.csv.phase | awk 'BEGIN {FS=OFS=","} {if ($8 == "fall" ) {if ($4 ~ /^uclk_/ || $4 ~ /^dficlk/ || $4 ~ /^lfclk_2g_/ ) {intlat = $14; } else if ($4 ~ /^infraclk/ || $4 ~ /^ctfclk/) { intlat = 1250} else {intlat = $12-$13;} $13 = intlat;$14 =intlat + $12 ;} } {print}' > dmrimh1.vrf.csv

