
cp dmrimh1.vrf.csv dmrimh1.vrf.csv.clock
#cat dmrimh1.vrf.csv.1 | awk 'BEGIN {FS=OFS=","} {if ($8 == "fall") {intlat = $12-$13;$13 = intlat;$14 =intlat + $12 ;} } {print}' > dmrimh1.vrf.csv
#cat dmrimh1.vrf.csv.phase | awk 'BEGIN {FS=OFS=","} {if ($8 == "fall" ) {if ($4 ~ /uclk_/ || $4 ~ /dficlk/ || $4 ~ /lfclk_2g_/) {intlat = 350; } else {intlat = $12-$13;} $13 = intlat;$14 =intlat + $12 ;} } {print}' > dmrimh1.vrf.csv
#cat dmrimh1.vrf.csv.clock | awk 'BEGIN {FS=OFS=","} {if ($4 ~ /^dficlk_ddr/ || $4 ~ /lfclk_2g_/ ) {intlat = $14; }  $13 = intlat;$14 =intlat + $12 ;} } {print}' > dmrimh1.vrf.csv
cat dmrimh1.vrf.csv.clock | awk 'BEGIN {FS=OFS=","} {if ($4 ~ /^dficlk_ddr/) {intlat = 440} if ($4 ~ /^croclk/) {intlat = 1250} if ($4 ~ /^lfclk_.g_mio/ ) {intlat = 900; }  if ($4 ~ /^lfclk_.g_pclk/ ) {intlat = 800; }  if ($4 ~ /^infraclk/ ) {intlat = 1250 } if ($4 ~ /^infraclk/ || $4 ~ /^dficlk_ddr/ || $4 ~ /^lfclk_/ || $4 ~ /^croclk/) {$13 = intlat;$14 =intlat + $12 ;} } {print}' > dmrimh1.vrf.csv

