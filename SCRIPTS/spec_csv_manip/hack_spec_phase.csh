foreach f ( `ls *_spec.csv` )
cp $f ${f}.test
cp $f ${f}.phase
awk 'BEGIN {FS=","; OFS=",";} {if ($7 ~ /policy_update/ || $7 ~ /debug_capabilities_enabling/) {if ($4 ~ /out/) {$8 = "r"} ;  if ($4 ~ /in/) {$8 = "f"};  } print}' ${f}.phase > $f
#cp $f ${f}.phase1
#awk 'BEGIN {FS=","; OFS=",";} {if ($7 ~ /tclk/ && ($2 ~ /_shift/ || $2 ~ /_capture/ || $2 ~ /_update/ || $2 ~ /_tdi/)) {if ($4 ~ /out/) {$8 = "f"} ;  if ($4 ~ /in/) {$8 = "r"};  } print}' ${f}.phase1 > $f
end
