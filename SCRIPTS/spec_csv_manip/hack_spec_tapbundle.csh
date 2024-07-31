foreach f ( `ls *_spec.csv` )
cp $f ${f}.tclk
awk 'BEGIN {FS=","; OFS=",";} {if (($11 == "" &&($2 ~ /TDI/ || $2 ~ /TRST/ || $2 ~ /TMS/ || $2 ~ /TDO/)) ) {$7 = "tclk" ; if ($2 ~ /TDO/) {$6 = 1960} else {$6 = 980} ; if ($4 ~ /out/ && $2 !~ /TDO/) {$8 = "f" } ;  if ($4 ~ /in/) {$8 = "r" } ; if ($11 ~ /DE_REQ/ ) { $11 = "STO_UPD"} } print}' ${f}.tclk > $f
end

#sed -i 's/\(,tclk,.,\),/\1tclk,/' *spec.csv
#sed -i 's/\(,tclk,.,\)ck_feedthru,/\1tclk,/' *spec.csv
#sed -i 's/\(,tclk,.,\)default_clk,/\1tclk,/' *spec.csv
#sed -i 's/\(,tclk,.,\)NA,/\1tclk,/' *spec.csv
