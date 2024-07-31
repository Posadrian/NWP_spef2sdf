# Remove any commented lines
# Check if there a
sed -i 's/#//' *.spec_quality_check.csv

#Fix isclock
sed -i 's/,data,\(.*IsClockPin\)/,clock,\1/' *.spec_quality_check.csv


#
foreach f (`ls *.spec_quality_check.csv`)
set blk = `echo $f | sed 's/.spec_quality_check.csv//'`
cp $f ${blk}_spec.csv
end
