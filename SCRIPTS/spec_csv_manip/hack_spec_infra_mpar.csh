foreach f ( `ls *_spec.csv` )
cp $f ${f}.infraclk
#awk 'BEGIN {FS=","; OFS=",";} {if ($11 == "" && (($2 ~ /dtf_/ && $7 ~ /dtfclk/) || $2 ~ /dtf.*arbiter2dst/ || $2 ~ /dtf*Signals_Producer/ || $2 ~ /dtf*arbiter2encoder/ || $7 ~ /dtfclk1/)) {if ($7 ~ /dtfclk1/) {$9 = dtfclk1} else {$7 = "dtfclk"} ; $6 = 250 ; $12 = "UNACK" ; $8 = "r" ; if ($11 ~ /DE_REQ/ ) { $11 = "STO_UPD"} else {$11 = "DEF"}; } print}' ${f}.dtfclk > $f
#awk 'BEGIN {FS=","; OFS=",";} {if (($2 ~ /apb_deseri/ || $2 ~ /IOSF__SB/) && $7 ~ /infraclk/ ) { $6 = 540 ; $11 = "DEF"; $12 = "UNACK" ; $8 = "r" ;  } print}' ${f}.infraclk > $f
awk 'BEGIN {FS=","; OFS=",";} {if (($2 ~ /apb_deseri/ || $2 ~ /IOSF__SB/) && $7 ~ /infraclk/ ) { $6 = 540 ; $11 = "DEF"; $12 = "UNACK" ;  } print}' ${f}.infraclk > $f
end

#sed -i 's/\(,dtfclk,.,\)default_clk,/\1dtfclk,/' *spec.csv
#sed -i 's/\(,dtfclk,.,\)ck_feedthru,/\1dtfclk,/' *spec.csv
#sed -i 's/\(,dtfclk,.,\)NA,/\1dtfclk,/' *spec.csv
#sed -i 's/\(,dtfclk,.,\),/\1dtfclk,/' *spec.csv
#
