
cp dmrimh1.vrf.csv dmrimh1.vrf.csv.lsclk
#cat dmrimh1.vrf.csv.1 | awk 'BEGIN {FS=OFS=","} {if ($8 == "fall") {intlat = $12-$13;$13 = intlat;$14 =intlat + $12 ;} } {print}' > dmrimh1.vrf.csv
#cat dmrimh1.vrf.csv.phase | awk 'BEGIN {FS=OFS=","} {if ($8 == "fall" ) {if ($4 ~ /uclk_/ || $4 ~ /dficlk/ || $4 ~ /lfclk_2g_/) {intlat = 350; } else {intlat = $12-$13;} $13 = intlat;$14 =intlat + $12 ;} } {print}' > dmrimh1.vrf.csv
#cat dmrimh1.vrf.csv.clock | awk 'BEGIN {FS=OFS=","} {if ($4 ~ /^dficlk_ddr/ || $4 ~ /lfclk_2g_/ ) {intlat = $14; }  $13 = intlat;$14 =intlat + $12 ;} } {print}' > dmrimh1.vrf.csv
cat dmrimh1.vrf.csv.lsclk | awk 'BEGIN {FS=OFS=","} {if ($4 ~ /^lsclk_pclk/) {intlat = 800} if (($4 ~ /^lsclk_pclk_vccinf/ && $5 ~ /lsclk_pclk$/)|| ($5 ~ /^lsclk_pclk_vccinf/ && $4 ~ /^lsclk_pclk$/)) {$13 = intlat;$14 =intlat + $12 ; $17 = intlat ; $18 = intlat + $16 ;margin = $1 - 2000 - 200 - 8 ; $1 = margin ; $4 = "lsclk_pclk_vccinf" ; $5 = "lsclk_pclk_vccinf" ; $61 = "1.0"; $62 = "1.0" ; $3 = "-200.0" ; $2 = "2000.0"} } {print}' > dmrimh1.vrf.csv

