#iommu asf
sed 's#_rsp_1_#_rsp_0_#' -i ../../../../jhuang94zonesync/asf_csv/parmioasfiommu_uclk_ports_logic_leves_no_wrap_route_opt.csv
sed 's#_req_1_#_req_0_#' -i ../../../../jhuang94zonesync/asf_csv/parmioasfiommu_uclk_ports_logic_leves_no_wrap_route_opt.csv
sed 's#_req_2_#_req_0_#' -i ../../../../jhuang94zonesync/asf_csv/parmioasfiommu_uclk_ports_logic_leves_no_wrap_route_opt.csv
/usr/intel/bin/python3.10.8 combo2.py ../../../../jhuang94zonesync/asf_csv/parmioasfiommu_uclk_ports_logic_leves_no_wrap_route_opt.csv $PROJ_ARCHIVE/arc/parmioasfiommu/compile_final_opto/DMRIMH1A0_RTL0P5_PRD/parmioasfiommu_spec.csv
most merged_file.csv | grep ijtag -v > parmioasfiommu_UFI_spec.csv.raw
sed -i 's#,uclk_io_ctmesh,#,uclk_io,#' parmioasfiommu_UFI_spec.csv.raw
/usr/intel/bin/python3.10.8 convert2.py parmioasfiommu_UFI_spec.csv.raw parmioasfiommu_UFI_spec.csv
grep ,,, parmioasfiommu_UFI_spec.csv > parmioasfiommu_UFI_spec.csv.emptyclk
grep ,,, -v parmioasfiommu_UFI_spec.csv > parmioasfiommu_UFI_spec.csv.realdata
mv parmioasfiommu_UFI_spec.csv.realdata parmioasfiommu_UFI_spec.csv


#asf cxl/ula side
cat ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfcxl_fabric_agent_ports_without_dft_wrapper_comb_check.csv ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfcxl_fabric_agent_ports_without_dft_wrapper_comb_check_agent.csv | sort -u | grep 'um of rtl combo Logic, Direction, Data Delay, Startpoint, Endpoint' -v | grep ^, -v > ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfcxl_fabric_agent_ports_without_dft_wrapper_comb_check.csv.merge.body
echo 'Num of rtl combo Logic, Direction, Data Delay, Startpoint, Endpoint' > ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfcxl_fabric_agent_ports_without_dft_wrapper_comb_check.csv.merge
cat ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfcxl_fabric_agent_ports_without_dft_wrapper_comb_check.csv.merge.body >> ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfcxl_fabric_agent_ports_without_dft_wrapper_comb_check.csv.merge
/usr/intel/bin/python3.10.8 combo2.py ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfcxl_fabric_agent_ports_without_dft_wrapper_comb_check.csv.merge $PROJ_ARCHIVE/arc/parmioasfcxl/compile_final_opto/DMRIMH1A0_0P8_PRD/parmioasfcxl_spec.csv
most merged_file.csv | grep -v ijtag_  > parmioasfcxl_UFI_spec.csv.raw
sed -i 's#,uclk_io_ctmesh,#,uclk_io,#' parmioasfcxl_UFI_spec.csv.raw 
/usr/intel/bin/python3.10.8 convert2.py parmioasfcxl_UFI_spec.csv.raw parmioasfcxl_UFI_spec.csv 

#asf hiop 
cat ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfhiop_fabric_agent_ports_without_dft_wrapper_comb_check.csv ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfhiop_fabric_agent_ports_without_dft_wrapper_comb_check_agent.csv | sort -u | grep 'um of rtl combo Logic, Direction, Data Delay, Startpoint, Endpoint' -v | grep ^, -v > ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfhiop_fabric_agent_ports_without_dft_wrapper_comb_check.csv.merge.body
echo 'Num of rtl combo Logic, Direction, Data Delay, Startpoint, Endpoint' > ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfhiop_fabric_agent_ports_without_dft_wrapper_comb_check.csv.merge
cat ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfhiop_fabric_agent_ports_without_dft_wrapper_comb_check.csv.merge.body >> ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfhiop_fabric_agent_ports_without_dft_wrapper_comb_check.csv.merge 
/usr/intel/bin/python3.10.8 combo2.py ../../../../jhuang94zonesync/asf_csv/ww09.5_parmioasfhiop_fabric_agent_ports_without_dft_wrapper_comb_check.csv.merge $PROJ_ARCHIVE/arc/parmioasfhiop/compile_final_opto/DMRIMH1A0_0P8_PRD/parmioasfhiop_spec.csv
most merged_file.csv | grep -v ijtag_  > parmioasfhiop_UFI_spec.csv.raw
sed -i 's#,uclk_io_ctmesh,#,uclk_io,#' parmioasfhiop_UFI_spec.csv.raw 
/usr/intel/bin/python3.10.8 convert2.py parmioasfhiop_UFI_spec.csv.raw parmioasfhiop_UFI_spec.csv 
