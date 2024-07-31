echo "Template,Port,Dir,Clock,Edge,SpecDelay" > golden_clk.csv
c latest_conman.csv | g '^specws:[0-9]+' | awk 'BEGIN  {FS=OFS=","} $2 ~ /F/ || $4 ~ /F/ || $2 ~ /AB/ ||  $4 ~ /AB/ {print $7,$9,"out",$10,$11,$21-$15"\n"$24,$26,"in",$27,$28,$38+$32}' | sort -u >> golden_clk.csv
cp  golden_clk.csv  golden_clk.csv.orig
sed -i 's/,fall,/,f,/' golden_clk.csv
sed -i 's/,rise,/,r,/' golden_clk.csv



c latest_conman.csv | g '^FT:[0-9]*,F,|^FT:[0-9]*,AB,' | awk 'BEGIN {FS=OFS=","} {print $3,$5,$6,$8}' | sort -u > golden_ft_b4_srt.csv
c latest_conman.csv |  g '^GFTS:' | awk 'BEGIN {FS=OFS=","} {print $2,$3,$4,$5}' >> golden_ft_b4_srt.csv
echo "Template,InPort,OutPort,SpecDelay" > golden_ft.csv
#cp golden_ft.csv golden_ft.csv.orig
sort -u golden_ft_b4_srt.csv >> golden_ft.csv


#echo "Template,Port,Dir,DIO,Clock,Drv_Ld,Edge" > dio.csv
#g dio: latest_conman.csv | sed 's/^dio://i' >> dio.csv
 
#python /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/IOCInvSpec.py -dspec INV_SPEC/ -gft golden_ft.csv -gclk golden_clk.csv
python /nfs/site/disks/xpg_dmrhub_0156/git/spec2sdf_public/SCRIPTS/IOCInvSpec.py -dspec INV_SPEC/ -gft golden_ft.csv -gclk golden_clk.csv
