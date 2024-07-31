foreach f ( `ls *_spec.csv` )
cp $f ${f}.ctfclk
#awk 'BEGIN {FS=","; OFS=",";} {if (($2 ~ /ring_pkt/ || $2 ~ /RING_PKT/) && $2 !~ /hptp/ && $7 !~ /hptpclk/  ) {$7 = "ctfclk" ; $6 = 225 ; $12 = "UNACK" ; if ($4 ~ /out/) {$8 = "f"} ;  if ($4 ~ /in/) {$8 = "r"} ; if ($11 ~ /DE_REQ/ ) { $11 = "STO_UPD"} else {$11 = "DEF"}; } print}' ${f}.ctfclk > $f
#awk 'BEGIN {FS=","; OFS=",";} {if (($2 ~ /ring_pkt/ || $2 ~ /RING_PKT/) && $2 !~ /hptp/ && $7 !~ /hptpclk/ && $11 == "" ) {$7 = "ctfclk" ; $6 = 225.0 ; $12 = "UNACK" ; if ($4 ~ /out/) {$8 = "f"} ;  if ($4 ~ /in/) {$8 = "r"} ; if ($11 ~ /DE_REQ/ ) { $11 = "STO_UPD"} else {$11 = "DEF"}; } print}' ${f}.ctfclk > $f
#awk 'BEGIN {FS=","; OFS=",";} {if (($2 ~ /ring_pkt/ || $2 ~ /RING_PKT/) && $2 !~ /hptp/ && $7 !~ /hptpclk/ && $11 == "" ) {$7 = "ctfclk" ; $6 = 225.0 ; $12 = "UNACK" ; $11 = "DEF"; if ($4 ~ /out/) {$8 = "f"} ;  if ($4 ~ /in/) {$8 = "r"} ; } print}' ${f}.ctfclk > $f
#TEMP
awk 'BEGIN {FS=","; OFS=",";} {if (($2 ~ /ring_pkt/ || $2 ~ /RING_PKT/) && $2 !~ /hptp/ && $7 !~ /hptpclk/) {$7 = "ctfclk" ; $6 = 225.0 ; $12 = "UNACK" ; $11 = "DEF"; if ($4 ~ /out/) {$8 = "f"} ;  if ($4 ~ /in/) {$8 = "r"} ; } print}' ${f}.ctfclk > $f
end

#sed -i 's/\(,ctfclk,.,\)default_clk,/\1ctfclk,/' *spec.csv
#sed -i 's/\(,ctfclk,.,\)ck_feedthru,/\1ctfclk,/' *spec.csv
#sed -i 's/\(,ctfclk,.,\)NA,/\1ctfclk,/' *spec.csv
#sed -i 's/\(,ctfclk,.,\),/\1ctfclk,/' *spec.csv
