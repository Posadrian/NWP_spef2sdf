foreach f ( `ls *_spec.csv` )
cp $f ${f}.dtfclk.all
#awk 'BEGIN {FS=","; OFS=",";} {if ($11 == "" && (($2 ~ /dtf_/ && $7 ~ /dtfclk/) || $2 ~ /dtf.*arbiter2dst/ || $2 ~ /dtf*Signals_Producer/ || $2 ~ /dtf*arbiter2encoder/ || $7 ~ /dtfclk1/)) {if ($7 ~ /dtfclk1/) {$9 = dtfclk1} else {$7 = "dtfclk"} ; $6 = 250 ; $12 = "UNACK" ; $8 = "r" ; if ($11 ~ /DE_REQ/ ) { $11 = "STO_UPD"} else {$11 = "DEF"}; } print}' ${f}.dtfclk > $f
#awk 'BEGIN {FS=","; OFS=",";} {if (($11 == "") && ($10 == "" || $10 ~ /NA/ ) && (($2 ~ /dtf_/ && $7 ~ /dtfclk/) || $2 ~ /dtf.*arbiter2dst/ || $2 ~ /dtf.*Signals_Producer/ || $2 ~ /dtf.*arbiter2encoder/ || $7 ~ /dtfclk1/)) {if ($7 ~ /dtfclk1/) {$9 = dtfclk1} else {$7 = "dtfclk"} ; $6 = 250 ; $12 = "UNACK" ; $8 = "r" ;  } print}' ${f}.dtfclk > $f
awk 'BEGIN {FS=","; OFS=",";} {if (($11 == "" || $11 == "DEF" || $11 == "DE_REQ") && ($10 == "" || $10 ~ /NA/ ) && ((($7 ~ /dtfclk/) && ($2 ~ /dtf.*arbiter2dst/ || $2 ~ /dtf.*Signals_Producer/ || $2 ~ /dtf.*arbiter2encoder/ || $2 ~ /dtf_/ || $2 ~ /dtfa_/)) || (($7 ~ /default_clk/) && ($2 ~ /dtf.*arbiter2dst/ || $2 ~ /dtf.*Signals_Producer/ || $2 ~ /dtf.*arbiter2encoder/ ))||$7 ~ /dtfclk1/)) {if ($7 ~ /dtfclk1/) {$9 = "dtfclk1"} else {$7 = "dtfclk" ;if ($9 ~ /default_clk/) { $9 = "dtfclk"}} ; $6 = 250 ; $12 = "UNACK" ; $8 = "r" ; if ($11 == "DE_REQ") { $11 = "STO_UPD" ; } else {$11 = "DEF"; }} print}' ${f}.dtfclk.all > $f
end

#sed -i 's/\(,dtfclk,.,\)default_clk,/\1dtfclk,/' *spec.csv
#sed -i 's/\(,dtfclk,.,\)ck_feedthru,/\1dtfclk,/' *spec.csv
#sed -i 's/\(,dtfclk,.,\)NA,/\1dtfclk,/' *spec.csv
#sed -i 's/\(,dtfclk,.,\),/\1dtfclk,/' *spec.csv
#
