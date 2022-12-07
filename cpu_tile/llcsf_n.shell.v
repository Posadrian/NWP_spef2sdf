//-------------------------------------------------------------------
// FILENAME          : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/runs/cpu_tile/1276.4/rtlfp/collateral/td/llcsf_n/llcsf_n_td.v
// USER              : cbheitho
// TIMESTAMP         : Wed Sep  7 04:17:08 2022
// BLOCK             : llcsf_n.design
// NLIB              : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/runs/cpu_tile/1276.4/rtlfp/outputs/rtlfp_write_collateral/nlib/cpu_tile/cpu_tile.nlib
// BUILD_DIR              : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/runs/cpu_tile/1276.4
// CTH_SETUP_CMD       : /nfs/site/proj/hdk/pu_tu/prd/liteinfra/1.8.SP1.p02/commonFlow/bin/cth_psetup -proj gnr/22.03.020 -cfg_ov /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/.cth_setup_files/infraConfig_cbheitho_22098_426529184.cth -ward /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1 -x 'source /p/hdk/cad/eou_utils/22.01.005/bin/setup_r2g' -cfg gnr.cth
// FUSIONCOMPILER_DIR  : /p/hdk/cad/fusioncompiler/S-2021.06-SP5-T-20220702
// ivar(tech,ndm_tech_file)       : /p/hdk/cad/pdk/pdk764_r0.4HP3_22ww20.1/apr/synopsys/tech/m17_6x_2ya_2yb_2yc_2yd_1ye_1ga_mim3x_1gb__bumpp/g1m_8dg_50pp_tp4/p1276_icc2.tf
// HOST              : scfb394909.sc.intel.com
// PROCEDURE         : ::collgen::fc::write_shell_netlist non_pg_shell llcsf_n /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/runs/cpu_tile/1276.4/rtlfp/collateral/td/llcsf_n ./scratch
// PROC_SOURCE       : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/src/cpu_tile/1276.4/rtlfp/scripts/rtlfp_block_overrides/collgen_overrides.tcl
//                   :
// COMMENT           : Shell only Non PG netlist
// WRITE_RUNTIME     : 00:00:00
//-------------------------------------------------------------------


module llcsf_n ( cklcpshift , fdfx_powergood , llc_ip_prim_rst_b , 
    llcsf_n_pca_dft_llc_stf_ult_fstf_pid_strap , 
    llsip_n_cache_infr_cache_cabs_ep_fstf_pid_strap , 
    llsip_n_cache_infr_resp_doit , capture_out , cklcpshift_llc_n_out , 
    llsip_n_cache_infr_fsta_trigev , shift_out , tck_out , trstb_out , 
    ubp_out , ubp_out_1 , uscan_edt_update , uscan_mode , uscan_scanclk , 
    uscan_state , cache_ras_EWBFlow , cache_ras_IgnoreErrors , 
    cache_ras_LocalFatal , hring_left_in_data_bl_data_beparity , 
    hring_left_in_data_bl_data_byte_en , hring_left_in_data_bl_data_data , 
    hring_left_in_data_bl_data_parity , hring_left_in_data_bl_data_poison , 
    hring_left_in_pyld_QoS_rsvd_1 , hring_left_in_pyld_QoS_rsvd_2 , 
    hring_left_in_pyld_ad_addr , hring_left_in_pyld_ad_dest_QoS , 
    hring_left_in_pyld_ad_dest_always_sink , 
    hring_left_in_pyld_ad_dest_cdt_rtn_col_id , 
    hring_left_in_pyld_ad_dest_destport , 
    hring_left_in_pyld_ad_dest_dst_bounce , 
    hring_left_in_pyld_ad_dest_dst_col_id , 
    hring_left_in_pyld_ad_dest_dst_row_id , 
    hring_left_in_pyld_ad_dest_for_me , 
    hring_left_in_pyld_ad_dest_log_dst_id , 
    hring_left_in_pyld_ad_dest_mesh_shared_vs_ded , 
    hring_left_in_pyld_ad_dest_msg_class , 
    hring_left_in_pyld_ad_dest_reserve , 
    hring_left_in_pyld_ad_dest_ta_col_id , 
    hring_left_in_pyld_ad_dest_ta_sector_col_id , 
    hring_left_in_pyld_ad_dest_ta_valid , hring_left_in_pyld_ad_dest_valid , 
    hring_left_in_pyld_ad_fairness_throttle , hring_left_in_pyld_ad_hdr , 
    hring_left_in_pyld_ads_anti_dead_s , 
    hring_left_in_pyld_ak_dest_always_sink , 
    hring_left_in_pyld_ak_dest_cdt_rtn_col_id , 
    hring_left_in_pyld_ak_dest_destport , 
    hring_left_in_pyld_ak_dest_dst_bounce , 
    hring_left_in_pyld_ak_dest_dst_col_id , 
    hring_left_in_pyld_ak_dest_dst_row_id , 
    hring_left_in_pyld_ak_dest_for_me , hring_left_in_pyld_ak_dest_inj_dir , 
    hring_left_in_pyld_ak_dest_is_go_msg , 
    hring_left_in_pyld_ak_dest_log_dst_id , 
    hring_left_in_pyld_ak_dest_mesh_shared_vs_ded , 
    hring_left_in_pyld_ak_dest_msg_class , 
    hring_left_in_pyld_ak_dest_reserve , 
    hring_left_in_pyld_ak_dest_ta_col_id , 
    hring_left_in_pyld_ak_dest_ta_sector_col_id , 
    hring_left_in_pyld_ak_dest_ta_valid , hring_left_in_pyld_ak_dest_valid , 
    hring_left_in_pyld_ak_hdr , hring_left_in_pyld_akc_dest_cdt_rtn_from_TA , 
    hring_left_in_pyld_akc_dest_dst_col_id , 
    hring_left_in_pyld_akc_dest_for_me , hring_left_in_pyld_akc_dest_reserve , 
    hring_left_in_pyld_akc_dest_src_col_id , 
    hring_left_in_pyld_akc_dest_srcport_ad , 
    hring_left_in_pyld_akc_dest_srcport_ak , 
    hring_left_in_pyld_akc_dest_srcport_bl , 
    hring_left_in_pyld_akc_dest_valid , hring_left_in_pyld_akc_hdr , 
    hring_left_in_pyld_bl_addr , hring_left_in_pyld_bl_dest_QoS , 
    hring_left_in_pyld_bl_dest_always_sink , 
    hring_left_in_pyld_bl_dest_cdt_rtn_col_id , 
    hring_left_in_pyld_bl_dest_destport , 
    hring_left_in_pyld_bl_dest_dst_bounce , 
    hring_left_in_pyld_bl_dest_dst_col_id , 
    hring_left_in_pyld_bl_dest_dst_row_id , hring_left_in_pyld_bl_dest_eop , 
    hring_left_in_pyld_bl_dest_for_me , 
    hring_left_in_pyld_bl_dest_log_dst_id , 
    hring_left_in_pyld_bl_dest_mesh_shared_vs_ded , 
    hring_left_in_pyld_bl_dest_msg_class , 
    hring_left_in_pyld_bl_dest_phy_src_id , 
    hring_left_in_pyld_bl_dest_phy_src_port , 
    hring_left_in_pyld_bl_dest_reserve , 
    hring_left_in_pyld_bl_dest_single_pump , 
    hring_left_in_pyld_bl_dest_ta_col_id , 
    hring_left_in_pyld_bl_dest_ta_sector_col_id , 
    hring_left_in_pyld_bl_dest_ta_valid , hring_left_in_pyld_bl_dest_valid , 
    hring_left_in_pyld_bl_fairness_throttle , hring_left_in_pyld_bl_hdr , 
    hring_left_in_pyld_cr_distress , hring_left_in_pyld_cxl_distress , 
    hring_left_in_pyld_ddr_distress , 
    hring_left_in_pyld_ded_cr_dest_non_ta_local , 
    hring_left_in_pyld_ded_cr_dest_non_ta_sbo_left , 
    hring_left_in_pyld_ded_cr_dest_non_ta_sbo_right , 
    hring_left_in_pyld_ded_cr_dest_ta_local , 
    hring_left_in_pyld_ded_cr_dest_ta_sbo_left , 
    hring_left_in_pyld_ded_cr_dest_ta_sbo_right , 
    hring_left_in_pyld_dpt_throttle , hring_left_in_pyld_global_fatal , 
    hring_left_in_pyld_global_scf_active , hring_left_in_pyld_global_viral , 
    hring_left_in_pyld_iv_addr , hring_left_in_pyld_iv_dest , 
    hring_left_in_pyld_sbo_fatal , hring_left_in_pyld_sbo_scf_active , 
    hring_left_in_pyld_thr_distress , hring_left_in_pyld_upi_distress , 
    hring_left_out_data_bl_data_beparity , 
    hring_left_out_data_bl_data_byte_en , hring_left_out_data_bl_data_data , 
    hring_left_out_data_bl_data_parity , hring_left_out_data_bl_data_poison , 
    hring_left_out_pyld_QoS_rsvd_1 , hring_left_out_pyld_QoS_rsvd_2 , 
    hring_left_out_pyld_ad_addr , hring_left_out_pyld_ad_dest_QoS , 
    hring_left_out_pyld_ad_dest_always_sink , 
    hring_left_out_pyld_ad_dest_cdt_rtn_col_id , 
    hring_left_out_pyld_ad_dest_destport , 
    hring_left_out_pyld_ad_dest_dst_bounce , 
    hring_left_out_pyld_ad_dest_dst_col_id , 
    hring_left_out_pyld_ad_dest_dst_row_id , 
    hring_left_out_pyld_ad_dest_for_me , 
    hring_left_out_pyld_ad_dest_log_dst_id , 
    hring_left_out_pyld_ad_dest_mesh_shared_vs_ded , 
    hring_left_out_pyld_ad_dest_msg_class , 
    hring_left_out_pyld_ad_dest_reserve , 
    hring_left_out_pyld_ad_dest_ta_col_id , 
    hring_left_out_pyld_ad_dest_ta_sector_col_id , 
    hring_left_out_pyld_ad_dest_ta_valid , hring_left_out_pyld_ad_dest_valid , 
    hring_left_out_pyld_ad_fairness_throttle , hring_left_out_pyld_ad_hdr , 
    hring_left_out_pyld_ads_anti_dead_s , 
    hring_left_out_pyld_ak_dest_always_sink , 
    hring_left_out_pyld_ak_dest_cdt_rtn_col_id , 
    hring_left_out_pyld_ak_dest_destport , 
    hring_left_out_pyld_ak_dest_dst_bounce , 
    hring_left_out_pyld_ak_dest_dst_col_id , 
    hring_left_out_pyld_ak_dest_dst_row_id , 
    hring_left_out_pyld_ak_dest_for_me , hring_left_out_pyld_ak_dest_inj_dir , 
    hring_left_out_pyld_ak_dest_is_go_msg , 
    hring_left_out_pyld_ak_dest_log_dst_id , 
    hring_left_out_pyld_ak_dest_mesh_shared_vs_ded , 
    hring_left_out_pyld_ak_dest_msg_class , 
    hring_left_out_pyld_ak_dest_reserve , 
    hring_left_out_pyld_ak_dest_ta_col_id , 
    hring_left_out_pyld_ak_dest_ta_sector_col_id , 
    hring_left_out_pyld_ak_dest_ta_valid , hring_left_out_pyld_ak_dest_valid , 
    hring_left_out_pyld_ak_hdr , 
    hring_left_out_pyld_akc_dest_cdt_rtn_from_TA , 
    hring_left_out_pyld_akc_dest_dst_col_id , 
    hring_left_out_pyld_akc_dest_for_me , 
    hring_left_out_pyld_akc_dest_reserve , 
    hring_left_out_pyld_akc_dest_src_col_id , 
    hring_left_out_pyld_akc_dest_srcport_ad , 
    hring_left_out_pyld_akc_dest_srcport_ak , 
    hring_left_out_pyld_akc_dest_srcport_bl , 
    hring_left_out_pyld_akc_dest_valid , hring_left_out_pyld_akc_hdr , 
    hring_left_out_pyld_bl_addr , hring_left_out_pyld_bl_dest_QoS , 
    hring_left_out_pyld_bl_dest_always_sink , 
    hring_left_out_pyld_bl_dest_cdt_rtn_col_id , 
    hring_left_out_pyld_bl_dest_destport , 
    hring_left_out_pyld_bl_dest_dst_bounce , 
    hring_left_out_pyld_bl_dest_dst_col_id , 
    hring_left_out_pyld_bl_dest_dst_row_id , hring_left_out_pyld_bl_dest_eop , 
    hring_left_out_pyld_bl_dest_for_me , 
    hring_left_out_pyld_bl_dest_log_dst_id , 
    hring_left_out_pyld_bl_dest_mesh_shared_vs_ded , 
    hring_left_out_pyld_bl_dest_msg_class , 
    hring_left_out_pyld_bl_dest_phy_src_id , 
    hring_left_out_pyld_bl_dest_phy_src_port , 
    hring_left_out_pyld_bl_dest_reserve , 
    hring_left_out_pyld_bl_dest_single_pump , 
    hring_left_out_pyld_bl_dest_ta_col_id , 
    hring_left_out_pyld_bl_dest_ta_sector_col_id , 
    hring_left_out_pyld_bl_dest_ta_valid , hring_left_out_pyld_bl_dest_valid , 
    hring_left_out_pyld_bl_fairness_throttle , hring_left_out_pyld_bl_hdr , 
    hring_left_out_pyld_cr_distress , hring_left_out_pyld_cxl_distress , 
    hring_left_out_pyld_ddr_distress , 
    hring_left_out_pyld_ded_cr_dest_non_ta_local , 
    hring_left_out_pyld_ded_cr_dest_non_ta_sbo_left , 
    hring_left_out_pyld_ded_cr_dest_non_ta_sbo_right , 
    hring_left_out_pyld_ded_cr_dest_ta_local , 
    hring_left_out_pyld_ded_cr_dest_ta_sbo_left , 
    hring_left_out_pyld_ded_cr_dest_ta_sbo_right , 
    hring_left_out_pyld_dpt_throttle , hring_left_out_pyld_global_fatal , 
    hring_left_out_pyld_global_scf_active , hring_left_out_pyld_global_viral , 
    hring_left_out_pyld_iv_addr , hring_left_out_pyld_iv_dest , 
    hring_left_out_pyld_sbo_fatal , hring_left_out_pyld_sbo_scf_active , 
    hring_left_out_pyld_thr_distress , hring_left_out_pyld_upi_distress , 
    hring_right_in_data_bl_data_beparity , 
    hring_right_in_data_bl_data_byte_en , hring_right_in_data_bl_data_data , 
    hring_right_in_data_bl_data_parity , hring_right_in_data_bl_data_poison , 
    hring_right_in_pyld_QoS_rsvd_1 , hring_right_in_pyld_QoS_rsvd_2 , 
    hring_right_in_pyld_ad_addr , hring_right_in_pyld_ad_dest_QoS , 
    hring_right_in_pyld_ad_dest_always_sink , 
    hring_right_in_pyld_ad_dest_cdt_rtn_col_id , 
    hring_right_in_pyld_ad_dest_destport , 
    hring_right_in_pyld_ad_dest_dst_bounce , 
    hring_right_in_pyld_ad_dest_dst_col_id , 
    hring_right_in_pyld_ad_dest_dst_row_id , 
    hring_right_in_pyld_ad_dest_for_me , 
    hring_right_in_pyld_ad_dest_log_dst_id , 
    hring_right_in_pyld_ad_dest_mesh_shared_vs_ded , 
    hring_right_in_pyld_ad_dest_msg_class , 
    hring_right_in_pyld_ad_dest_reserve , 
    hring_right_in_pyld_ad_dest_ta_col_id , 
    hring_right_in_pyld_ad_dest_ta_sector_col_id , 
    hring_right_in_pyld_ad_dest_ta_valid , hring_right_in_pyld_ad_dest_valid , 
    hring_right_in_pyld_ad_fairness_throttle , hring_right_in_pyld_ad_hdr , 
    hring_right_in_pyld_ads_anti_dead_s , 
    hring_right_in_pyld_ak_dest_always_sink , 
    hring_right_in_pyld_ak_dest_cdt_rtn_col_id , 
    hring_right_in_pyld_ak_dest_destport , 
    hring_right_in_pyld_ak_dest_dst_bounce , 
    hring_right_in_pyld_ak_dest_dst_col_id , 
    hring_right_in_pyld_ak_dest_dst_row_id , 
    hring_right_in_pyld_ak_dest_for_me , hring_right_in_pyld_ak_dest_inj_dir , 
    hring_right_in_pyld_ak_dest_is_go_msg , 
    hring_right_in_pyld_ak_dest_log_dst_id , 
    hring_right_in_pyld_ak_dest_mesh_shared_vs_ded , 
    hring_right_in_pyld_ak_dest_msg_class , 
    hring_right_in_pyld_ak_dest_reserve , 
    hring_right_in_pyld_ak_dest_ta_col_id , 
    hring_right_in_pyld_ak_dest_ta_sector_col_id , 
    hring_right_in_pyld_ak_dest_ta_valid , hring_right_in_pyld_ak_dest_valid , 
    hring_right_in_pyld_ak_hdr , 
    hring_right_in_pyld_akc_dest_cdt_rtn_from_TA , 
    hring_right_in_pyld_akc_dest_dst_col_id , 
    hring_right_in_pyld_akc_dest_for_me , 
    hring_right_in_pyld_akc_dest_reserve , 
    hring_right_in_pyld_akc_dest_src_col_id , 
    hring_right_in_pyld_akc_dest_srcport_ad , 
    hring_right_in_pyld_akc_dest_srcport_ak , 
    hring_right_in_pyld_akc_dest_srcport_bl , 
    hring_right_in_pyld_akc_dest_valid , hring_right_in_pyld_akc_hdr , 
    hring_right_in_pyld_bl_addr , hring_right_in_pyld_bl_dest_QoS , 
    hring_right_in_pyld_bl_dest_always_sink , 
    hring_right_in_pyld_bl_dest_cdt_rtn_col_id , 
    hring_right_in_pyld_bl_dest_destport , 
    hring_right_in_pyld_bl_dest_dst_bounce , 
    hring_right_in_pyld_bl_dest_dst_col_id , 
    hring_right_in_pyld_bl_dest_dst_row_id , hring_right_in_pyld_bl_dest_eop , 
    hring_right_in_pyld_bl_dest_for_me , 
    hring_right_in_pyld_bl_dest_log_dst_id , 
    hring_right_in_pyld_bl_dest_mesh_shared_vs_ded , 
    hring_right_in_pyld_bl_dest_msg_class , 
    hring_right_in_pyld_bl_dest_phy_src_id , 
    hring_right_in_pyld_bl_dest_phy_src_port , 
    hring_right_in_pyld_bl_dest_reserve , 
    hring_right_in_pyld_bl_dest_single_pump , 
    hring_right_in_pyld_bl_dest_ta_col_id , 
    hring_right_in_pyld_bl_dest_ta_sector_col_id , 
    hring_right_in_pyld_bl_dest_ta_valid , hring_right_in_pyld_bl_dest_valid , 
    hring_right_in_pyld_bl_fairness_throttle , hring_right_in_pyld_bl_hdr , 
    hring_right_in_pyld_cr_distress , hring_right_in_pyld_cxl_distress , 
    hring_right_in_pyld_ddr_distress , 
    hring_right_in_pyld_ded_cr_dest_non_ta_local , 
    hring_right_in_pyld_ded_cr_dest_non_ta_sbo_left , 
    hring_right_in_pyld_ded_cr_dest_non_ta_sbo_right , 
    hring_right_in_pyld_ded_cr_dest_ta_local , 
    hring_right_in_pyld_ded_cr_dest_ta_sbo_left , 
    hring_right_in_pyld_ded_cr_dest_ta_sbo_right , 
    hring_right_in_pyld_dpt_throttle , hring_right_in_pyld_global_fatal , 
    hring_right_in_pyld_global_scf_active , hring_right_in_pyld_global_viral , 
    hring_right_in_pyld_iv_addr , hring_right_in_pyld_iv_dest , 
    hring_right_in_pyld_sbo_fatal , hring_right_in_pyld_sbo_scf_active , 
    hring_right_in_pyld_thr_distress , hring_right_in_pyld_upi_distress , 
    hring_right_out_data_bl_data_beparity , 
    hring_right_out_data_bl_data_byte_en , hring_right_out_data_bl_data_data , 
    hring_right_out_data_bl_data_parity , 
    hring_right_out_data_bl_data_poison , hring_right_out_pyld_QoS_rsvd_1 , 
    hring_right_out_pyld_QoS_rsvd_2 , hring_right_out_pyld_ad_addr , 
    hring_right_out_pyld_ad_dest_QoS , 
    hring_right_out_pyld_ad_dest_always_sink , 
    hring_right_out_pyld_ad_dest_cdt_rtn_col_id , 
    hring_right_out_pyld_ad_dest_destport , 
    hring_right_out_pyld_ad_dest_dst_bounce , 
    hring_right_out_pyld_ad_dest_dst_col_id , 
    hring_right_out_pyld_ad_dest_dst_row_id , 
    hring_right_out_pyld_ad_dest_for_me , 
    hring_right_out_pyld_ad_dest_log_dst_id , 
    hring_right_out_pyld_ad_dest_mesh_shared_vs_ded , 
    hring_right_out_pyld_ad_dest_msg_class , 
    hring_right_out_pyld_ad_dest_reserve , 
    hring_right_out_pyld_ad_dest_ta_col_id , 
    hring_right_out_pyld_ad_dest_ta_sector_col_id , 
    hring_right_out_pyld_ad_dest_ta_valid , 
    hring_right_out_pyld_ad_dest_valid , 
    hring_right_out_pyld_ad_fairness_throttle , hring_right_out_pyld_ad_hdr , 
    hring_right_out_pyld_ads_anti_dead_s , 
    hring_right_out_pyld_ak_dest_always_sink , 
    hring_right_out_pyld_ak_dest_cdt_rtn_col_id , 
    hring_right_out_pyld_ak_dest_destport , 
    hring_right_out_pyld_ak_dest_dst_bounce , 
    hring_right_out_pyld_ak_dest_dst_col_id , 
    hring_right_out_pyld_ak_dest_dst_row_id , 
    hring_right_out_pyld_ak_dest_for_me , 
    hring_right_out_pyld_ak_dest_inj_dir , 
    hring_right_out_pyld_ak_dest_is_go_msg , 
    hring_right_out_pyld_ak_dest_log_dst_id , 
    hring_right_out_pyld_ak_dest_mesh_shared_vs_ded , 
    hring_right_out_pyld_ak_dest_msg_class , 
    hring_right_out_pyld_ak_dest_reserve , 
    hring_right_out_pyld_ak_dest_ta_col_id , 
    hring_right_out_pyld_ak_dest_ta_sector_col_id , 
    hring_right_out_pyld_ak_dest_ta_valid , 
    hring_right_out_pyld_ak_dest_valid , hring_right_out_pyld_ak_hdr , 
    hring_right_out_pyld_akc_dest_cdt_rtn_from_TA , 
    hring_right_out_pyld_akc_dest_dst_col_id , 
    hring_right_out_pyld_akc_dest_for_me , 
    hring_right_out_pyld_akc_dest_reserve , 
    hring_right_out_pyld_akc_dest_src_col_id , 
    hring_right_out_pyld_akc_dest_srcport_ad , 
    hring_right_out_pyld_akc_dest_srcport_ak , 
    hring_right_out_pyld_akc_dest_srcport_bl , 
    hring_right_out_pyld_akc_dest_valid , hring_right_out_pyld_akc_hdr , 
    hring_right_out_pyld_bl_addr , hring_right_out_pyld_bl_dest_QoS , 
    hring_right_out_pyld_bl_dest_always_sink , 
    hring_right_out_pyld_bl_dest_cdt_rtn_col_id , 
    hring_right_out_pyld_bl_dest_destport , 
    hring_right_out_pyld_bl_dest_dst_bounce , 
    hring_right_out_pyld_bl_dest_dst_col_id , 
    hring_right_out_pyld_bl_dest_dst_row_id , 
    hring_right_out_pyld_bl_dest_eop , hring_right_out_pyld_bl_dest_for_me , 
    hring_right_out_pyld_bl_dest_log_dst_id , 
    hring_right_out_pyld_bl_dest_mesh_shared_vs_ded , 
    hring_right_out_pyld_bl_dest_msg_class , 
    hring_right_out_pyld_bl_dest_phy_src_id , 
    hring_right_out_pyld_bl_dest_phy_src_port , 
    hring_right_out_pyld_bl_dest_reserve , 
    hring_right_out_pyld_bl_dest_single_pump , 
    hring_right_out_pyld_bl_dest_ta_col_id , 
    hring_right_out_pyld_bl_dest_ta_sector_col_id , 
    hring_right_out_pyld_bl_dest_ta_valid , 
    hring_right_out_pyld_bl_dest_valid , 
    hring_right_out_pyld_bl_fairness_throttle , hring_right_out_pyld_bl_hdr , 
    hring_right_out_pyld_cr_distress , hring_right_out_pyld_cxl_distress , 
    hring_right_out_pyld_ddr_distress , 
    hring_right_out_pyld_ded_cr_dest_non_ta_local , 
    hring_right_out_pyld_ded_cr_dest_non_ta_sbo_left , 
    hring_right_out_pyld_ded_cr_dest_non_ta_sbo_right , 
    hring_right_out_pyld_ded_cr_dest_ta_local , 
    hring_right_out_pyld_ded_cr_dest_ta_sbo_left , 
    hring_right_out_pyld_ded_cr_dest_ta_sbo_right , 
    hring_right_out_pyld_dpt_throttle , hring_right_out_pyld_global_fatal , 
    hring_right_out_pyld_global_scf_active , 
    hring_right_out_pyld_global_viral , hring_right_out_pyld_iv_addr , 
    hring_right_out_pyld_iv_dest , hring_right_out_pyld_sbo_fatal , 
    hring_right_out_pyld_sbo_scf_active , hring_right_out_pyld_thr_distress , 
    hring_right_out_pyld_upi_distress , llc_n_odi1_ov_in_IDVCAPTURE , 
    llc_n_odi1_ov_in_IDVEVENTOUT , llc_n_odi1_ov_in_IDVFREQA , 
    llc_n_odi1_ov_in_IDVFREQB , llc_n_odi1_ov_in_IDVSHIFT , 
    llc_n_odi1_ov_in_IDVTCLK , llc_n_odi1_ov_in_IDVTCTRL , 
    llc_n_odi1_ov_in_IDVTD , llc_n_odi1_ov_in_IDVTRES , 
    llc_n_odi1_ov_in_IDVUPDATE , llc_n_vdm3_ov_out_IDVCAPTURE , 
    llc_n_vdm3_ov_out_IDVEVENTOUT , llc_n_vdm3_ov_out_IDVFREQA , 
    llc_n_vdm3_ov_out_IDVFREQB , llc_n_vdm3_ov_out_IDVSHIFT , 
    llc_n_vdm3_ov_out_IDVTCLK , llc_n_vdm3_ov_out_IDVTCTRL , 
    llc_n_vdm3_ov_out_IDVTD , llc_n_vdm3_ov_out_IDVTRES , 
    llc_n_vdm3_ov_out_IDVUPDATE , llsip_n_cache_infr_llc_infr_EarlyGrnt , 
    llsip_n_cache_infr_llc_infr_Grnt , 
    llsip_n_cache_infr_llc_infr_StateCVWriteEn , 
    llsip_n_cache_infr_llc_infr_TagRead , 
    llsip_n_cache_infr_llc_infr_TagWayFrc , 
    llsip_n_cache_infr_llc_infr_TagWrEn , 
    llsip_n_cache_infr_ras_llcdata_CbDbfErrTypeUnnnH , 
    llsip_n_cache_infr_ras_llcdata_CbDisDataCorrErrUnnnH , 
    llsip_n_cache_infr_ras_llcdata_CbDisDataUnCorrErrUnnnH , 
    llsip_n_cache_infr_ras_llcdata_cache_resp_doit , 
    llsip_n_cache_infr_ras_llcdata_llcdata_DataErrInjEnUnnnH , 
    llsip_n_cache_infr_ras_llcdata_llcdata_DataErrInjSelUnnnH , 
    llsip_n_cache_infr_ras_llcdata_llcdata_ParityErrInjEnUnnnH , 
    llsip_n_cache_infr_ras_llcdata_llcdata_ParityErrInjFlipBitsUnnnH , 
    llsip_n_cache_infr_ras_llcdata_llcdata_ParityErrInjSelUnnnH , 
    llsip_n_cache_infr_ras_llctag_ErrInjMaskUnnnH , 
    llsip_n_cache_infr_ras_llctag_StateCVErrInjEnUnnnH , 
    llsip_n_cache_infr_ras_llctag_StateCVErrInjSelUnnnH , 
    llsip_n_cache_infr_ras_llctag_TagErrInjEnUnnnH , 
    llsip_n_cache_infr_ras_llctag_TagErrInjSelUnnnH , 
    llsip_n_cache_infr_ras_llctag_TwoLMErrInjEnUnnnH , 
    llsip_n_cache_infr_ras_llctag_TwoLMErrInjSelUnnnH , 
    llsip_n_cache_infr_ras_llctag_cache_resp_doit , 
    llsip_n_cache_infr_ras_rsftag_ErrInjMaskUnnnH , 
    llsip_n_cache_infr_ras_rsftag_StateCVErrInjEnUnnnH , 
    llsip_n_cache_infr_ras_rsftag_StateCVErrInjSelUnnnH , 
    llsip_n_cache_infr_ras_rsftag_TagErrInjEnUnnnH , 
    llsip_n_cache_infr_ras_rsftag_TagErrInjSelUnnnH , 
    llsip_n_cache_infr_ras_rsftag_TwoLMErrInjEnUnnnH , 
    llsip_n_cache_infr_ras_rsftag_TwoLMErrInjSelUnnnH , 
    llsip_n_cache_infr_ras_rsftag_cache_resp_doit , 
    llsip_n_cache_infr_rsf_infr_EarlyGrnt , llsip_n_cache_infr_rsf_infr_Grnt , 
    llsip_n_cache_infr_rsf_infr_StateCVWriteEn , 
    llsip_n_cache_infr_rsf_infr_TagRead , 
    llsip_n_cache_infr_rsf_infr_TagWayFrc , 
    llsip_n_cache_infr_rsf_infr_TagWrEn , lsftag_Address , lsftag_EarlyGrnt , 
    lsftag_Grnt , lsftag_HitMask , lsftag_LRUWriteEn , lsftag_StateCVWriteEn , 
    lsftag_TagRead , lsftag_TagWayFrc , lsftag_TagWrEn , lsftag_TwoLMMask , 
    lsftag_Way , lsftag_WriteCV , lsftag_WriteLRU , lsftag_WriteState , 
    lsftag_CV , lsftag_Hit , lsftag_HitState , lsftag_LRU , lsftag_MaskHit , 
    lsftag_OccupiedWays , lsftag_TwoLMHit , lsftag_VicTag , 
    srb_llc_tap_jtag_pri_source_FTAP_TCK , 
    srb_llc_tap_jtag_pri_source_FTAP_TDI , 
    srb_llc_tap_jtag_pri_source_FTAP_TMS , 
    srb_llc_tap_jtag_pri_source_FTAP_TRST_B , 
    srb_llc_tap_jtag_pri_source_ATAP_TDO , 
    srb_llc_tap_jtag_pri_source_ATAP_TDOEN , 
    cbox_llcsf_CmsMeshRepPwrDnOvrdUnnnH , clk_ref400_pdop_llcsf_n_clkin , 
    clk_uclk_gnr_and_llcsf_n_in1 , clk_uclk_pdop_llcsf_n_clkin , 
    clk_uqclk_gnr_pdop_divrst_llcsf_n_init , llc_n_dft_stub_arrayfrz_in , 
    llc_n_iov_pre_odi_ubp_repeaters_ubp_in , 
    llc_n_iov_pre_vdm_ubp_repeaters_ubp_in , llc_n_lcp_fublet0_LcpDatIn , 
    llc_n_usc_sib_next_so , llc_n_vdm3_it_rtdi , 
    llc_stf_flop_rpt0_pstf_ring_pkt , llc_stf_ult_llc_s_usc_uscan_so , 
    llcsf_n_ip_disabled , llcsf_n_safemode , llcsf_sbr_rpt_mnpcup_rtr , 
    llcsf_sbr_rpt_mpccup_rtr , llcsf_sbr_rpt_side_ism_fabric_rtr , 
    llcsf_sbr_rpt_teom_rtr , llcsf_sbr_rpt_tnpput_rtr , 
    llcsf_sbr_rpt_tpayload_rtr , llcsf_sbr_rpt_tpcput_rtr , 
    llsip_n_cache_adhocs_cache_QReqn , 
    llsip_n_cache_adhocs_cache_config_done , 
    llsip_n_cache_adhocs_cache_pwrgood_rst_b , 
    llsip_n_cache_adhocs_llcdata_DataGrnt , llsip_n_cache_adhocs_llctag_Grnt , 
    llsip_n_cache_adhocs_rsftag_Grnt , 
    llsip_n_cache_infr_CbMcCorDataErrU124H , 
    llsip_n_cache_infr_CbMcUnCorDataErrU124H , 
    llsip_n_cache_infr_DpFailU125H , 
    llsip_n_cache_infr_FailPerHipBothChunksUH , 
    llsip_n_cache_infr_ForcePwrGoodPOK , llsip_n_cache_infr_ParityErrUH , 
    llsip_n_cache_infr_bist_grnt_2h_south , 
    llsip_n_cache_infr_cache_sbep_strap_local_portid , 
    llsip_n_cache_infr_cri_rst_b , llsip_n_cache_infr_datavisaUnnnH , 
    llsip_n_cache_infr_fglobal_visa_in_cfg_in_VISA_FRAME , 
    llsip_n_cache_infr_fglobal_visa_in_cfg_in_VISA_SERDATA , 
    llsip_n_cache_infr_fglobal_visa_in_cfg_in_VISA_SERSTB , 
    llsip_n_cache_infr_gpsb_sbep_strap_ncevents_destid , 
    llsip_n_cache_infr_i_cri_addr , llsip_n_cache_infr_i_cri_addvalid_h , 
    llsip_n_cache_infr_i_cri_rw , llsip_n_cache_infr_i_cri_writedata , 
    llsip_n_cache_infr_i_cri_xferstarted_h , 
    llsip_n_cache_infr_jta_clkgate_ovrd , 
    llsip_n_cache_infr_jta_force_clkreq , 
    llsip_n_cache_infr_jta_force_creditreq , 
    llsip_n_cache_infr_jta_force_idle , llsip_n_cache_infr_jta_force_notidle , 
    llsip_n_cache_infr_llc_Address , llsip_n_cache_infr_llc_DataRd , 
    llsip_n_cache_infr_llc_DataWrite , llsip_n_cache_infr_llc_EarlyDataGrnt , 
    llsip_n_cache_infr_llc_StateCVDblErr , 
    llsip_n_cache_infr_llc_StateCVSglErr , llsip_n_cache_infr_llc_TagDblErr , 
    llsip_n_cache_infr_llc_TagSglErr , llsip_n_cache_infr_llc_TwoLMDblErr , 
    llsip_n_cache_infr_llc_TwoLMSglErr , llsip_n_cache_infr_llc_TwoLMWriteEn , 
    llsip_n_cache_infr_llc_lru_xdf_compressed_fail , 
    llsip_n_cache_infr_llc_stcv_xdf_compressed_fail , 
    llsip_n_cache_infr_llc_tag_xdf_compressed_fail , 
    llsip_n_cache_infr_llc_twolm_xdf_compressed_fail , 
    llsip_n_cache_infr_llc_wayencoded , llsip_n_cache_infr_llctag_FuncClkEn , 
    llsip_n_cache_infr_rsf_StateCVDblErr , 
    llsip_n_cache_infr_rsf_StateCVSglErr , llsip_n_cache_infr_rsf_TagDblErr , 
    llsip_n_cache_infr_rsf_TagSglErr , 
    llsip_n_cache_infr_rsf_stcv_xdf_compressed_fail , 
    llsip_n_cache_infr_rsf_tag_xdf_compressed_fail , 
    llsip_n_cache_infr_rsf_wayencoded , llsip_n_cache_infr_strap_mca_bank_id , 
    llsip_n_cache_infr_strap_mca_bank_index , 
    llsip_n_cache_infr_visa_all_dis , llsip_n_cache_infr_visa_customer_dis , 
    llsip_n_i_hmesh_rpt_right_CmsRptClkGate , llsip_n_i_llcdata0_o_CritChunk , 
    llsip_n_i_llcdata0_o_DataGrnt , llsip_n_i_llcdata0_o_DataRd , 
    llsip_n_i_llcdata0_o_DataWay , llsip_n_i_llcdata0_o_DataWayFrc , 
    llsip_n_i_llcdata0_o_DataWrEn , llsip_n_i_llcdata1_DataGrnt_2h , 
    llsip_n_i_llcdata1_WaySel , llsip_n_i_llcdata1_i_Set , 
    llsip_n_i_llcdata1_i_WriteSplitData_183_0 , 
    llsip_n_i_llcdata1_i_lyadata_par , llsip_n_i_llcdata1_trim_fuse_in , 
    llsip_n_i_mem_wrapper_n_DATA_BIST_EN_N , 
    llsip_n_i_mem_wrapper_n_TAG_BIST_EN_N , 
    llsip_n_i_mem_wrapper_n_backdoorhvmmode_in , 
    llsip_n_i_mem_wrapper_n_custom_agumap_in , 
    llsip_n_i_mem_wrapper_n_up_clkungate_in , 
    llsip_n_i_mem_wrapper_n_up_fail_in , 
    llsip_n_i_mem_wrapper_n_up_rstdp_so_in , 
    llsip_n_i_mem_wrapper_n_xdf_error_type_in , 
    llsip_n_i_mem_wrapper_n_xdf_mode_in , 
    llsip_n_i_mem_wrapper_n_xdf_num_entries_in , 
    llsip_n_i_mem_wrapper_n_xdf_override_en_in , 
    llsip_n_i_mem_wrapper_n_xdf_report_first_in , 
    llsip_n_i_mem_wrapper_n_xdf_reset_in , llsip_n_lsf_sig_pipe_TwoLMWriteEn , 
    llsip_n_lsf_sig_pipe_WriteTwoLM , llsip_n_lya_clk_stop_disable , 
    llsip_n_lya_en , llsip_n_lya_mode , llsip_n_lya_segment , 
    llsip_n_lya_slice , srb_llc_tap_address_driver_in , 
    srb_llc_tap_fdfx_earlyboot_exit , srb_llc_tap_fdfx_policy_update , 
    srb_llc_tap_fdfx_secure_policy , stf2_clk_out , stf2_rst_out , 
    llc_n_dft_stub_arrayfrz_out , llc_n_lcp_fublet0_LcpDatOut , 
    llc_n_odi1_ot_rtdo , llc_n_usc_sib_next_si , 
    llc_n_usc_sib_next_update_out , llc_n_usc_sib_sel_out , 
    llc_stf_latch_rpt1_nstf_ring_pkt , llc_stf_ult_llc_s_usc_uscan_si , 
    llcsf_iosf_sb_port_MEOM_toft , llcsf_iosf_sb_port_MNPPUT_toft , 
    llcsf_iosf_sb_port_MPAYLOAD_toft , llcsf_iosf_sb_port_MPCPUT_toft , 
    llcsf_iosf_sb_port_SIDE_ISM_AGENT_toft , llcsf_iosf_sb_port_TNPCUP_toft , 
    llcsf_iosf_sb_port_TPCCUP_toft , llcsf_sbr_rpt_pok_rtr , 
    llsip_n_cache_adhocs_LogicResetUnnnH_1 , 
    llsip_n_cache_adhocs_SafeModeUnnnH_1 , 
    llsip_n_cache_adhocs_cache_LLCPipeDrain , 
    llsip_n_cache_adhocs_cache_QAcceptn , llsip_n_cache_adhocs_cache_QActive , 
    llsip_n_cache_adhocs_fsta_afd_trig_out_3 , 
    llsip_n_cache_infr_CbCRCMCIParityErrUnn1H , 
    llsip_n_cache_infr_CbCRDisableParityErrUnnnH , 
    llsip_n_cache_infr_EnClkMod_2UH , 
    llsip_n_cache_infr_IcDpInjDataErrCRUnn1H , 
    llsip_n_cache_infr_McaConfig_poisonenabled , 
    llsip_n_cache_infr_cbAddrOnlyMatchTriggerU116H , 
    llsip_n_cache_infr_llc_disable , llsip_n_cache_infr_mra_repair_done , 
    llsip_n_cache_infr_mra_repair_done_0 , 
    llsip_n_cache_infr_o_cri_datawidth , llsip_n_cache_infr_o_cri_readdata , 
    llsip_n_cache_infr_o_cri_startxfer_h , llsip_n_cache_infr_o_cri_trdy_l , 
    llsip_n_cache_infr_pmlc_stbypass_out , llsip_n_cache_infr_rsf_disable , 
    llsip_n_cache_infr_visa_lane_out , 
    llsip_n_cache_infr_visa_serial_rd_data_out_infr , 
    llsip_n_i_llcdata1_o_SplitData_183_0 , llsip_n_i_mem_wrapper_n_UC_out , 
    llsip_n_i_mem_wrapper_n_dn_fcabist_addr , 
    llsip_n_i_mem_wrapper_n_dn_fcabist_addr_oob , 
    llsip_n_i_mem_wrapper_n_dn_fcabist_clkungate , 
    llsip_n_i_mem_wrapper_n_dn_fcabist_command , 
    llsip_n_i_mem_wrapper_n_dn_fcabist_delay_write , 
    llsip_n_i_mem_wrapper_n_dn_fcabist_eng_reset_b , 
    llsip_n_i_mem_wrapper_n_dn_fcabist_pri_op , 
    llsip_n_i_mem_wrapper_n_dn_fcabist_rd_inv , 
    llsip_n_i_mem_wrapper_n_dn_fcabist_rstdp_si , 
    llsip_n_i_mem_wrapper_n_dn_fcabist_sec_op , 
    llsip_n_i_mem_wrapper_n_dn_fcabist_wrt_inv , 
    llsip_n_i_mem_wrapper_n_total_error_counter_out , 
    llsip_n_i_mem_wrapper_n_xdf_full_out , llsip_n_lsf_sig_pipe_TwoLMBits ) ;
input  cklcpshift ;
input  fdfx_powergood ;
input  llc_ip_prim_rst_b ;
input  [30:0] llcsf_n_pca_dft_llc_stf_ult_fstf_pid_strap ;
input  [2:0] llsip_n_cache_infr_cache_cabs_ep_fstf_pid_strap ;
input  [1:0] llsip_n_cache_infr_resp_doit ;
output capture_out ;
output cklcpshift_llc_n_out ;
output [2:0] llsip_n_cache_infr_fsta_trigev ;
output shift_out ;
output tck_out ;
output trstb_out ;
output ubp_out ;
output ubp_out_1 ;
output uscan_edt_update ;
output uscan_mode ;
output uscan_scanclk ;
output uscan_state ;
input  cache_ras_EWBFlow ;
input  cache_ras_IgnoreErrors ;
output cache_ras_LocalFatal ;
input  hring_left_in_data_bl_data_beparity ;
input  [31:0] hring_left_in_data_bl_data_byte_en ;
input  [255:0] hring_left_in_data_bl_data_data ;
input  [3:0] hring_left_in_data_bl_data_parity ;
input  hring_left_in_data_bl_data_poison ;
input  hring_left_in_pyld_QoS_rsvd_1 ;
input  hring_left_in_pyld_QoS_rsvd_2 ;
input  [45:0] hring_left_in_pyld_ad_addr ;
input  [1:0] hring_left_in_pyld_ad_dest_QoS ;
input  hring_left_in_pyld_ad_dest_always_sink ;
input  [3:0] hring_left_in_pyld_ad_dest_cdt_rtn_col_id ;
input  hring_left_in_pyld_ad_dest_destport ;
input  hring_left_in_pyld_ad_dest_dst_bounce ;
input  [3:0] hring_left_in_pyld_ad_dest_dst_col_id ;
input  [3:0] hring_left_in_pyld_ad_dest_dst_row_id ;
input  hring_left_in_pyld_ad_dest_for_me ;
input  [7:0] hring_left_in_pyld_ad_dest_log_dst_id ;
input  hring_left_in_pyld_ad_dest_mesh_shared_vs_ded ;
input  [3:0] hring_left_in_pyld_ad_dest_msg_class ;
input  hring_left_in_pyld_ad_dest_reserve ;
input  [3:0] hring_left_in_pyld_ad_dest_ta_col_id ;
input  [2:0] hring_left_in_pyld_ad_dest_ta_sector_col_id ;
input  hring_left_in_pyld_ad_dest_ta_valid ;
input  hring_left_in_pyld_ad_dest_valid ;
input  hring_left_in_pyld_ad_fairness_throttle ;
input  [77:0] hring_left_in_pyld_ad_hdr ;
input  hring_left_in_pyld_ads_anti_dead_s ;
input  hring_left_in_pyld_ak_dest_always_sink ;
input  [3:0] hring_left_in_pyld_ak_dest_cdt_rtn_col_id ;
input  hring_left_in_pyld_ak_dest_destport ;
input  hring_left_in_pyld_ak_dest_dst_bounce ;
input  [3:0] hring_left_in_pyld_ak_dest_dst_col_id ;
input  [3:0] hring_left_in_pyld_ak_dest_dst_row_id ;
input  hring_left_in_pyld_ak_dest_for_me ;
input  hring_left_in_pyld_ak_dest_inj_dir ;
input  hring_left_in_pyld_ak_dest_is_go_msg ;
input  [7:0] hring_left_in_pyld_ak_dest_log_dst_id ;
input  hring_left_in_pyld_ak_dest_mesh_shared_vs_ded ;
input  [2:0] hring_left_in_pyld_ak_dest_msg_class ;
input  hring_left_in_pyld_ak_dest_reserve ;
input  [3:0] hring_left_in_pyld_ak_dest_ta_col_id ;
input  [2:0] hring_left_in_pyld_ak_dest_ta_sector_col_id ;
input  hring_left_in_pyld_ak_dest_ta_valid ;
input  hring_left_in_pyld_ak_dest_valid ;
input  [53:0] hring_left_in_pyld_ak_hdr ;
input  hring_left_in_pyld_akc_dest_cdt_rtn_from_TA ;
input  [3:0] hring_left_in_pyld_akc_dest_dst_col_id ;
input  hring_left_in_pyld_akc_dest_for_me ;
input  hring_left_in_pyld_akc_dest_reserve ;
input  [3:0] hring_left_in_pyld_akc_dest_src_col_id ;
input  hring_left_in_pyld_akc_dest_srcport_ad ;
input  hring_left_in_pyld_akc_dest_srcport_ak ;
input  hring_left_in_pyld_akc_dest_srcport_bl ;
input  hring_left_in_pyld_akc_dest_valid ;
input  [18:0] hring_left_in_pyld_akc_hdr ;
input  [22:0] hring_left_in_pyld_bl_addr ;
input  [1:0] hring_left_in_pyld_bl_dest_QoS ;
input  hring_left_in_pyld_bl_dest_always_sink ;
input  [3:0] hring_left_in_pyld_bl_dest_cdt_rtn_col_id ;
input  hring_left_in_pyld_bl_dest_destport ;
input  hring_left_in_pyld_bl_dest_dst_bounce ;
input  [3:0] hring_left_in_pyld_bl_dest_dst_col_id ;
input  [3:0] hring_left_in_pyld_bl_dest_dst_row_id ;
input  hring_left_in_pyld_bl_dest_eop ;
input  hring_left_in_pyld_bl_dest_for_me ;
input  [7:0] hring_left_in_pyld_bl_dest_log_dst_id ;
input  hring_left_in_pyld_bl_dest_mesh_shared_vs_ded ;
input  [3:0] hring_left_in_pyld_bl_dest_msg_class ;
input  [3:0] hring_left_in_pyld_bl_dest_phy_src_id ;
input  hring_left_in_pyld_bl_dest_phy_src_port ;
input  hring_left_in_pyld_bl_dest_reserve ;
input  hring_left_in_pyld_bl_dest_single_pump ;
input  [3:0] hring_left_in_pyld_bl_dest_ta_col_id ;
input  [2:0] hring_left_in_pyld_bl_dest_ta_sector_col_id ;
input  hring_left_in_pyld_bl_dest_ta_valid ;
input  hring_left_in_pyld_bl_dest_valid ;
input  hring_left_in_pyld_bl_fairness_throttle ;
input  [56:0] hring_left_in_pyld_bl_hdr ;
input  hring_left_in_pyld_cr_distress ;
input  hring_left_in_pyld_cxl_distress ;
input  hring_left_in_pyld_ddr_distress ;
input  [2:0] hring_left_in_pyld_ded_cr_dest_non_ta_local ;
input  [2:0] hring_left_in_pyld_ded_cr_dest_non_ta_sbo_left ;
input  [2:0] hring_left_in_pyld_ded_cr_dest_non_ta_sbo_right ;
input  [2:0] hring_left_in_pyld_ded_cr_dest_ta_local ;
input  [2:0] hring_left_in_pyld_ded_cr_dest_ta_sbo_left ;
input  [2:0] hring_left_in_pyld_ded_cr_dest_ta_sbo_right ;
input  hring_left_in_pyld_dpt_throttle ;
input  hring_left_in_pyld_global_fatal ;
input  hring_left_in_pyld_global_scf_active ;
input  hring_left_in_pyld_global_viral ;
input  [22:0] hring_left_in_pyld_iv_addr ;
input  [37:0] hring_left_in_pyld_iv_dest ;
input  hring_left_in_pyld_sbo_fatal ;
input  hring_left_in_pyld_sbo_scf_active ;
input  hring_left_in_pyld_thr_distress ;
input  hring_left_in_pyld_upi_distress ;
output hring_left_out_data_bl_data_beparity ;
output [31:0] hring_left_out_data_bl_data_byte_en ;
output [255:0] hring_left_out_data_bl_data_data ;
output [3:0] hring_left_out_data_bl_data_parity ;
output hring_left_out_data_bl_data_poison ;
output hring_left_out_pyld_QoS_rsvd_1 ;
output hring_left_out_pyld_QoS_rsvd_2 ;
output [45:0] hring_left_out_pyld_ad_addr ;
output [1:0] hring_left_out_pyld_ad_dest_QoS ;
output hring_left_out_pyld_ad_dest_always_sink ;
output [3:0] hring_left_out_pyld_ad_dest_cdt_rtn_col_id ;
output hring_left_out_pyld_ad_dest_destport ;
output hring_left_out_pyld_ad_dest_dst_bounce ;
output [3:0] hring_left_out_pyld_ad_dest_dst_col_id ;
output [3:0] hring_left_out_pyld_ad_dest_dst_row_id ;
output hring_left_out_pyld_ad_dest_for_me ;
output [7:0] hring_left_out_pyld_ad_dest_log_dst_id ;
output hring_left_out_pyld_ad_dest_mesh_shared_vs_ded ;
output [3:0] hring_left_out_pyld_ad_dest_msg_class ;
output hring_left_out_pyld_ad_dest_reserve ;
output [3:0] hring_left_out_pyld_ad_dest_ta_col_id ;
output [2:0] hring_left_out_pyld_ad_dest_ta_sector_col_id ;
output hring_left_out_pyld_ad_dest_ta_valid ;
output hring_left_out_pyld_ad_dest_valid ;
output hring_left_out_pyld_ad_fairness_throttle ;
output [77:0] hring_left_out_pyld_ad_hdr ;
output hring_left_out_pyld_ads_anti_dead_s ;
output hring_left_out_pyld_ak_dest_always_sink ;
output [3:0] hring_left_out_pyld_ak_dest_cdt_rtn_col_id ;
output hring_left_out_pyld_ak_dest_destport ;
output hring_left_out_pyld_ak_dest_dst_bounce ;
output [3:0] hring_left_out_pyld_ak_dest_dst_col_id ;
output [3:0] hring_left_out_pyld_ak_dest_dst_row_id ;
output hring_left_out_pyld_ak_dest_for_me ;
output hring_left_out_pyld_ak_dest_inj_dir ;
output hring_left_out_pyld_ak_dest_is_go_msg ;
output [7:0] hring_left_out_pyld_ak_dest_log_dst_id ;
output hring_left_out_pyld_ak_dest_mesh_shared_vs_ded ;
output [2:0] hring_left_out_pyld_ak_dest_msg_class ;
output hring_left_out_pyld_ak_dest_reserve ;
output [3:0] hring_left_out_pyld_ak_dest_ta_col_id ;
output [2:0] hring_left_out_pyld_ak_dest_ta_sector_col_id ;
output hring_left_out_pyld_ak_dest_ta_valid ;
output hring_left_out_pyld_ak_dest_valid ;
output [53:0] hring_left_out_pyld_ak_hdr ;
output hring_left_out_pyld_akc_dest_cdt_rtn_from_TA ;
output [3:0] hring_left_out_pyld_akc_dest_dst_col_id ;
output hring_left_out_pyld_akc_dest_for_me ;
output hring_left_out_pyld_akc_dest_reserve ;
output [3:0] hring_left_out_pyld_akc_dest_src_col_id ;
output hring_left_out_pyld_akc_dest_srcport_ad ;
output hring_left_out_pyld_akc_dest_srcport_ak ;
output hring_left_out_pyld_akc_dest_srcport_bl ;
output hring_left_out_pyld_akc_dest_valid ;
output [18:0] hring_left_out_pyld_akc_hdr ;
output [22:0] hring_left_out_pyld_bl_addr ;
output [1:0] hring_left_out_pyld_bl_dest_QoS ;
output hring_left_out_pyld_bl_dest_always_sink ;
output [3:0] hring_left_out_pyld_bl_dest_cdt_rtn_col_id ;
output hring_left_out_pyld_bl_dest_destport ;
output hring_left_out_pyld_bl_dest_dst_bounce ;
output [3:0] hring_left_out_pyld_bl_dest_dst_col_id ;
output [3:0] hring_left_out_pyld_bl_dest_dst_row_id ;
output hring_left_out_pyld_bl_dest_eop ;
output hring_left_out_pyld_bl_dest_for_me ;
output [7:0] hring_left_out_pyld_bl_dest_log_dst_id ;
output hring_left_out_pyld_bl_dest_mesh_shared_vs_ded ;
output [3:0] hring_left_out_pyld_bl_dest_msg_class ;
output [3:0] hring_left_out_pyld_bl_dest_phy_src_id ;
output hring_left_out_pyld_bl_dest_phy_src_port ;
output hring_left_out_pyld_bl_dest_reserve ;
output hring_left_out_pyld_bl_dest_single_pump ;
output [3:0] hring_left_out_pyld_bl_dest_ta_col_id ;
output [2:0] hring_left_out_pyld_bl_dest_ta_sector_col_id ;
output hring_left_out_pyld_bl_dest_ta_valid ;
output hring_left_out_pyld_bl_dest_valid ;
output hring_left_out_pyld_bl_fairness_throttle ;
output [56:0] hring_left_out_pyld_bl_hdr ;
output hring_left_out_pyld_cr_distress ;
output hring_left_out_pyld_cxl_distress ;
output hring_left_out_pyld_ddr_distress ;
output [2:0] hring_left_out_pyld_ded_cr_dest_non_ta_local ;
output [2:0] hring_left_out_pyld_ded_cr_dest_non_ta_sbo_left ;
output [2:0] hring_left_out_pyld_ded_cr_dest_non_ta_sbo_right ;
output [2:0] hring_left_out_pyld_ded_cr_dest_ta_local ;
output [2:0] hring_left_out_pyld_ded_cr_dest_ta_sbo_left ;
output [2:0] hring_left_out_pyld_ded_cr_dest_ta_sbo_right ;
output hring_left_out_pyld_dpt_throttle ;
output hring_left_out_pyld_global_fatal ;
output hring_left_out_pyld_global_scf_active ;
output hring_left_out_pyld_global_viral ;
output [22:0] hring_left_out_pyld_iv_addr ;
output [37:0] hring_left_out_pyld_iv_dest ;
output hring_left_out_pyld_sbo_fatal ;
output hring_left_out_pyld_sbo_scf_active ;
output hring_left_out_pyld_thr_distress ;
output hring_left_out_pyld_upi_distress ;
input  hring_right_in_data_bl_data_beparity ;
input  [31:0] hring_right_in_data_bl_data_byte_en ;
input  [255:0] hring_right_in_data_bl_data_data ;
input  [3:0] hring_right_in_data_bl_data_parity ;
input  hring_right_in_data_bl_data_poison ;
input  hring_right_in_pyld_QoS_rsvd_1 ;
input  hring_right_in_pyld_QoS_rsvd_2 ;
input  [45:0] hring_right_in_pyld_ad_addr ;
input  [1:0] hring_right_in_pyld_ad_dest_QoS ;
input  hring_right_in_pyld_ad_dest_always_sink ;
input  [3:0] hring_right_in_pyld_ad_dest_cdt_rtn_col_id ;
input  hring_right_in_pyld_ad_dest_destport ;
input  hring_right_in_pyld_ad_dest_dst_bounce ;
input  [3:0] hring_right_in_pyld_ad_dest_dst_col_id ;
input  [3:0] hring_right_in_pyld_ad_dest_dst_row_id ;
input  hring_right_in_pyld_ad_dest_for_me ;
input  [7:0] hring_right_in_pyld_ad_dest_log_dst_id ;
input  hring_right_in_pyld_ad_dest_mesh_shared_vs_ded ;
input  [3:0] hring_right_in_pyld_ad_dest_msg_class ;
input  hring_right_in_pyld_ad_dest_reserve ;
input  [3:0] hring_right_in_pyld_ad_dest_ta_col_id ;
input  [2:0] hring_right_in_pyld_ad_dest_ta_sector_col_id ;
input  hring_right_in_pyld_ad_dest_ta_valid ;
input  hring_right_in_pyld_ad_dest_valid ;
input  hring_right_in_pyld_ad_fairness_throttle ;
input  [77:0] hring_right_in_pyld_ad_hdr ;
input  hring_right_in_pyld_ads_anti_dead_s ;
input  hring_right_in_pyld_ak_dest_always_sink ;
input  [3:0] hring_right_in_pyld_ak_dest_cdt_rtn_col_id ;
input  hring_right_in_pyld_ak_dest_destport ;
input  hring_right_in_pyld_ak_dest_dst_bounce ;
input  [3:0] hring_right_in_pyld_ak_dest_dst_col_id ;
input  [3:0] hring_right_in_pyld_ak_dest_dst_row_id ;
input  hring_right_in_pyld_ak_dest_for_me ;
input  hring_right_in_pyld_ak_dest_inj_dir ;
input  hring_right_in_pyld_ak_dest_is_go_msg ;
input  [7:0] hring_right_in_pyld_ak_dest_log_dst_id ;
input  hring_right_in_pyld_ak_dest_mesh_shared_vs_ded ;
input  [2:0] hring_right_in_pyld_ak_dest_msg_class ;
input  hring_right_in_pyld_ak_dest_reserve ;
input  [3:0] hring_right_in_pyld_ak_dest_ta_col_id ;
input  [2:0] hring_right_in_pyld_ak_dest_ta_sector_col_id ;
input  hring_right_in_pyld_ak_dest_ta_valid ;
input  hring_right_in_pyld_ak_dest_valid ;
input  [53:0] hring_right_in_pyld_ak_hdr ;
input  hring_right_in_pyld_akc_dest_cdt_rtn_from_TA ;
input  [3:0] hring_right_in_pyld_akc_dest_dst_col_id ;
input  hring_right_in_pyld_akc_dest_for_me ;
input  hring_right_in_pyld_akc_dest_reserve ;
input  [3:0] hring_right_in_pyld_akc_dest_src_col_id ;
input  hring_right_in_pyld_akc_dest_srcport_ad ;
input  hring_right_in_pyld_akc_dest_srcport_ak ;
input  hring_right_in_pyld_akc_dest_srcport_bl ;
input  hring_right_in_pyld_akc_dest_valid ;
input  [18:0] hring_right_in_pyld_akc_hdr ;
input  [22:0] hring_right_in_pyld_bl_addr ;
input  [1:0] hring_right_in_pyld_bl_dest_QoS ;
input  hring_right_in_pyld_bl_dest_always_sink ;
input  [3:0] hring_right_in_pyld_bl_dest_cdt_rtn_col_id ;
input  hring_right_in_pyld_bl_dest_destport ;
input  hring_right_in_pyld_bl_dest_dst_bounce ;
input  [3:0] hring_right_in_pyld_bl_dest_dst_col_id ;
input  [3:0] hring_right_in_pyld_bl_dest_dst_row_id ;
input  hring_right_in_pyld_bl_dest_eop ;
input  hring_right_in_pyld_bl_dest_for_me ;
input  [7:0] hring_right_in_pyld_bl_dest_log_dst_id ;
input  hring_right_in_pyld_bl_dest_mesh_shared_vs_ded ;
input  [3:0] hring_right_in_pyld_bl_dest_msg_class ;
input  [3:0] hring_right_in_pyld_bl_dest_phy_src_id ;
input  hring_right_in_pyld_bl_dest_phy_src_port ;
input  hring_right_in_pyld_bl_dest_reserve ;
input  hring_right_in_pyld_bl_dest_single_pump ;
input  [3:0] hring_right_in_pyld_bl_dest_ta_col_id ;
input  [2:0] hring_right_in_pyld_bl_dest_ta_sector_col_id ;
input  hring_right_in_pyld_bl_dest_ta_valid ;
input  hring_right_in_pyld_bl_dest_valid ;
input  hring_right_in_pyld_bl_fairness_throttle ;
input  [56:0] hring_right_in_pyld_bl_hdr ;
input  hring_right_in_pyld_cr_distress ;
input  hring_right_in_pyld_cxl_distress ;
input  hring_right_in_pyld_ddr_distress ;
input  [2:0] hring_right_in_pyld_ded_cr_dest_non_ta_local ;
input  [2:0] hring_right_in_pyld_ded_cr_dest_non_ta_sbo_left ;
input  [2:0] hring_right_in_pyld_ded_cr_dest_non_ta_sbo_right ;
input  [2:0] hring_right_in_pyld_ded_cr_dest_ta_local ;
input  [2:0] hring_right_in_pyld_ded_cr_dest_ta_sbo_left ;
input  [2:0] hring_right_in_pyld_ded_cr_dest_ta_sbo_right ;
input  hring_right_in_pyld_dpt_throttle ;
input  hring_right_in_pyld_global_fatal ;
input  hring_right_in_pyld_global_scf_active ;
input  hring_right_in_pyld_global_viral ;
input  [22:0] hring_right_in_pyld_iv_addr ;
input  [37:0] hring_right_in_pyld_iv_dest ;
input  hring_right_in_pyld_sbo_fatal ;
input  hring_right_in_pyld_sbo_scf_active ;
input  hring_right_in_pyld_thr_distress ;
input  hring_right_in_pyld_upi_distress ;
output hring_right_out_data_bl_data_beparity ;
output [31:0] hring_right_out_data_bl_data_byte_en ;
output [255:0] hring_right_out_data_bl_data_data ;
output [3:0] hring_right_out_data_bl_data_parity ;
output hring_right_out_data_bl_data_poison ;
output hring_right_out_pyld_QoS_rsvd_1 ;
output hring_right_out_pyld_QoS_rsvd_2 ;
output [45:0] hring_right_out_pyld_ad_addr ;
output [1:0] hring_right_out_pyld_ad_dest_QoS ;
output hring_right_out_pyld_ad_dest_always_sink ;
output [3:0] hring_right_out_pyld_ad_dest_cdt_rtn_col_id ;
output hring_right_out_pyld_ad_dest_destport ;
output hring_right_out_pyld_ad_dest_dst_bounce ;
output [3:0] hring_right_out_pyld_ad_dest_dst_col_id ;
output [3:0] hring_right_out_pyld_ad_dest_dst_row_id ;
output hring_right_out_pyld_ad_dest_for_me ;
output [7:0] hring_right_out_pyld_ad_dest_log_dst_id ;
output hring_right_out_pyld_ad_dest_mesh_shared_vs_ded ;
output [3:0] hring_right_out_pyld_ad_dest_msg_class ;
output hring_right_out_pyld_ad_dest_reserve ;
output [3:0] hring_right_out_pyld_ad_dest_ta_col_id ;
output [2:0] hring_right_out_pyld_ad_dest_ta_sector_col_id ;
output hring_right_out_pyld_ad_dest_ta_valid ;
output hring_right_out_pyld_ad_dest_valid ;
output hring_right_out_pyld_ad_fairness_throttle ;
output [77:0] hring_right_out_pyld_ad_hdr ;
output hring_right_out_pyld_ads_anti_dead_s ;
output hring_right_out_pyld_ak_dest_always_sink ;
output [3:0] hring_right_out_pyld_ak_dest_cdt_rtn_col_id ;
output hring_right_out_pyld_ak_dest_destport ;
output hring_right_out_pyld_ak_dest_dst_bounce ;
output [3:0] hring_right_out_pyld_ak_dest_dst_col_id ;
output [3:0] hring_right_out_pyld_ak_dest_dst_row_id ;
output hring_right_out_pyld_ak_dest_for_me ;
output hring_right_out_pyld_ak_dest_inj_dir ;
output hring_right_out_pyld_ak_dest_is_go_msg ;
output [7:0] hring_right_out_pyld_ak_dest_log_dst_id ;
output hring_right_out_pyld_ak_dest_mesh_shared_vs_ded ;
output [2:0] hring_right_out_pyld_ak_dest_msg_class ;
output hring_right_out_pyld_ak_dest_reserve ;
output [3:0] hring_right_out_pyld_ak_dest_ta_col_id ;
output [2:0] hring_right_out_pyld_ak_dest_ta_sector_col_id ;
output hring_right_out_pyld_ak_dest_ta_valid ;
output hring_right_out_pyld_ak_dest_valid ;
output [53:0] hring_right_out_pyld_ak_hdr ;
output hring_right_out_pyld_akc_dest_cdt_rtn_from_TA ;
output [3:0] hring_right_out_pyld_akc_dest_dst_col_id ;
output hring_right_out_pyld_akc_dest_for_me ;
output hring_right_out_pyld_akc_dest_reserve ;
output [3:0] hring_right_out_pyld_akc_dest_src_col_id ;
output hring_right_out_pyld_akc_dest_srcport_ad ;
output hring_right_out_pyld_akc_dest_srcport_ak ;
output hring_right_out_pyld_akc_dest_srcport_bl ;
output hring_right_out_pyld_akc_dest_valid ;
output [18:0] hring_right_out_pyld_akc_hdr ;
output [22:0] hring_right_out_pyld_bl_addr ;
output [1:0] hring_right_out_pyld_bl_dest_QoS ;
output hring_right_out_pyld_bl_dest_always_sink ;
output [3:0] hring_right_out_pyld_bl_dest_cdt_rtn_col_id ;
output hring_right_out_pyld_bl_dest_destport ;
output hring_right_out_pyld_bl_dest_dst_bounce ;
output [3:0] hring_right_out_pyld_bl_dest_dst_col_id ;
output [3:0] hring_right_out_pyld_bl_dest_dst_row_id ;
output hring_right_out_pyld_bl_dest_eop ;
output hring_right_out_pyld_bl_dest_for_me ;
output [7:0] hring_right_out_pyld_bl_dest_log_dst_id ;
output hring_right_out_pyld_bl_dest_mesh_shared_vs_ded ;
output [3:0] hring_right_out_pyld_bl_dest_msg_class ;
output [3:0] hring_right_out_pyld_bl_dest_phy_src_id ;
output hring_right_out_pyld_bl_dest_phy_src_port ;
output hring_right_out_pyld_bl_dest_reserve ;
output hring_right_out_pyld_bl_dest_single_pump ;
output [3:0] hring_right_out_pyld_bl_dest_ta_col_id ;
output [2:0] hring_right_out_pyld_bl_dest_ta_sector_col_id ;
output hring_right_out_pyld_bl_dest_ta_valid ;
output hring_right_out_pyld_bl_dest_valid ;
output hring_right_out_pyld_bl_fairness_throttle ;
output [56:0] hring_right_out_pyld_bl_hdr ;
output hring_right_out_pyld_cr_distress ;
output hring_right_out_pyld_cxl_distress ;
output hring_right_out_pyld_ddr_distress ;
output [2:0] hring_right_out_pyld_ded_cr_dest_non_ta_local ;
output [2:0] hring_right_out_pyld_ded_cr_dest_non_ta_sbo_left ;
output [2:0] hring_right_out_pyld_ded_cr_dest_non_ta_sbo_right ;
output [2:0] hring_right_out_pyld_ded_cr_dest_ta_local ;
output [2:0] hring_right_out_pyld_ded_cr_dest_ta_sbo_left ;
output [2:0] hring_right_out_pyld_ded_cr_dest_ta_sbo_right ;
output hring_right_out_pyld_dpt_throttle ;
output hring_right_out_pyld_global_fatal ;
output hring_right_out_pyld_global_scf_active ;
output hring_right_out_pyld_global_viral ;
output [22:0] hring_right_out_pyld_iv_addr ;
output [37:0] hring_right_out_pyld_iv_dest ;
output hring_right_out_pyld_sbo_fatal ;
output hring_right_out_pyld_sbo_scf_active ;
output hring_right_out_pyld_thr_distress ;
output hring_right_out_pyld_upi_distress ;
input  llc_n_odi1_ov_in_IDVCAPTURE ;
input  llc_n_odi1_ov_in_IDVEVENTOUT ;
input  llc_n_odi1_ov_in_IDVFREQA ;
input  llc_n_odi1_ov_in_IDVFREQB ;
input  llc_n_odi1_ov_in_IDVSHIFT ;
input  llc_n_odi1_ov_in_IDVTCLK ;
input  llc_n_odi1_ov_in_IDVTCTRL ;
input  llc_n_odi1_ov_in_IDVTD ;
input  llc_n_odi1_ov_in_IDVTRES ;
input  llc_n_odi1_ov_in_IDVUPDATE ;
output llc_n_vdm3_ov_out_IDVCAPTURE ;
output llc_n_vdm3_ov_out_IDVEVENTOUT ;
output llc_n_vdm3_ov_out_IDVFREQA ;
output llc_n_vdm3_ov_out_IDVFREQB ;
output llc_n_vdm3_ov_out_IDVSHIFT ;
output llc_n_vdm3_ov_out_IDVTCLK ;
output llc_n_vdm3_ov_out_IDVTCTRL ;
output llc_n_vdm3_ov_out_IDVTD ;
output llc_n_vdm3_ov_out_IDVTRES ;
output llc_n_vdm3_ov_out_IDVUPDATE ;
input  llsip_n_cache_infr_llc_infr_EarlyGrnt ;
input  llsip_n_cache_infr_llc_infr_Grnt ;
input  llsip_n_cache_infr_llc_infr_StateCVWriteEn ;
input  llsip_n_cache_infr_llc_infr_TagRead ;
input  llsip_n_cache_infr_llc_infr_TagWayFrc ;
input  llsip_n_cache_infr_llc_infr_TagWrEn ;
output [1:0] llsip_n_cache_infr_ras_llcdata_CbDbfErrTypeUnnnH ;
output llsip_n_cache_infr_ras_llcdata_CbDisDataCorrErrUnnnH ;
output llsip_n_cache_infr_ras_llcdata_CbDisDataUnCorrErrUnnnH ;
output [1:0] llsip_n_cache_infr_ras_llcdata_cache_resp_doit ;
output [1:0] llsip_n_cache_infr_ras_llcdata_llcdata_DataErrInjEnUnnnH ;
output llsip_n_cache_infr_ras_llcdata_llcdata_DataErrInjSelUnnnH ;
output llsip_n_cache_infr_ras_llcdata_llcdata_ParityErrInjEnUnnnH ;
output [1:0] llsip_n_cache_infr_ras_llcdata_llcdata_ParityErrInjFlipBitsUnnnH ;
output llsip_n_cache_infr_ras_llcdata_llcdata_ParityErrInjSelUnnnH ;
output [6:0] llsip_n_cache_infr_ras_llctag_ErrInjMaskUnnnH ;
output llsip_n_cache_infr_ras_llctag_StateCVErrInjEnUnnnH ;
output llsip_n_cache_infr_ras_llctag_StateCVErrInjSelUnnnH ;
output llsip_n_cache_infr_ras_llctag_TagErrInjEnUnnnH ;
output llsip_n_cache_infr_ras_llctag_TagErrInjSelUnnnH ;
output llsip_n_cache_infr_ras_llctag_TwoLMErrInjEnUnnnH ;
output llsip_n_cache_infr_ras_llctag_TwoLMErrInjSelUnnnH ;
output [1:0] llsip_n_cache_infr_ras_llctag_cache_resp_doit ;
output [6:0] llsip_n_cache_infr_ras_rsftag_ErrInjMaskUnnnH ;
output llsip_n_cache_infr_ras_rsftag_StateCVErrInjEnUnnnH ;
output llsip_n_cache_infr_ras_rsftag_StateCVErrInjSelUnnnH ;
output llsip_n_cache_infr_ras_rsftag_TagErrInjEnUnnnH ;
output llsip_n_cache_infr_ras_rsftag_TagErrInjSelUnnnH ;
output llsip_n_cache_infr_ras_rsftag_TwoLMErrInjEnUnnnH ;
output llsip_n_cache_infr_ras_rsftag_TwoLMErrInjSelUnnnH ;
output [1:0] llsip_n_cache_infr_ras_rsftag_cache_resp_doit ;
input  llsip_n_cache_infr_rsf_infr_EarlyGrnt ;
input  llsip_n_cache_infr_rsf_infr_Grnt ;
input  llsip_n_cache_infr_rsf_infr_StateCVWriteEn ;
input  llsip_n_cache_infr_rsf_infr_TagRead ;
input  llsip_n_cache_infr_rsf_infr_TagWayFrc ;
input  llsip_n_cache_infr_rsf_infr_TagWrEn ;
input  [45:0] lsftag_Address ;
input  lsftag_EarlyGrnt ;
input  lsftag_Grnt ;
input  [10:0] lsftag_HitMask ;
input  lsftag_LRUWriteEn ;
input  lsftag_StateCVWriteEn ;
input  lsftag_TagRead ;
input  lsftag_TagWayFrc ;
input  lsftag_TagWrEn ;
input  [23:0] lsftag_TwoLMMask ;
input  [27:0] lsftag_Way ;
input  [20:0] lsftag_WriteCV ;
input  [55:0] lsftag_WriteLRU ;
input  [1:0] lsftag_WriteState ;
output [20:0] lsftag_CV ;
output [27:0] lsftag_Hit ;
output [1:0] lsftag_HitState ;
output [55:0] lsftag_LRU ;
output [27:0] lsftag_MaskHit ;
output [27:0] lsftag_OccupiedWays ;
output [27:0] lsftag_TwoLMHit ;
output [33:0] lsftag_VicTag ;
input  srb_llc_tap_jtag_pri_source_FTAP_TCK ;
input  srb_llc_tap_jtag_pri_source_FTAP_TDI ;
input  srb_llc_tap_jtag_pri_source_FTAP_TMS ;
input  srb_llc_tap_jtag_pri_source_FTAP_TRST_B ;
output srb_llc_tap_jtag_pri_source_ATAP_TDO ;
output srb_llc_tap_jtag_pri_source_ATAP_TDOEN ;
input  cbox_llcsf_CmsMeshRepPwrDnOvrdUnnnH ;
input  clk_ref400_pdop_llcsf_n_clkin ;
input  clk_uclk_gnr_and_llcsf_n_in1 ;
input  clk_uclk_pdop_llcsf_n_clkin ;
input  clk_uqclk_gnr_pdop_divrst_llcsf_n_init ;
input  llc_n_dft_stub_arrayfrz_in ;
input  llc_n_iov_pre_odi_ubp_repeaters_ubp_in ;
input  llc_n_iov_pre_vdm_ubp_repeaters_ubp_in ;
input  llc_n_lcp_fublet0_LcpDatIn ;
input  llc_n_usc_sib_next_so ;
input  llc_n_vdm3_it_rtdi ;
input  [41:0] llc_stf_flop_rpt0_pstf_ring_pkt ;
input  [7:0] llc_stf_ult_llc_s_usc_uscan_so ;
input  llcsf_n_ip_disabled ;
input  llcsf_n_safemode ;
input  llcsf_sbr_rpt_mnpcup_rtr ;
input  llcsf_sbr_rpt_mpccup_rtr ;
input  [2:0] llcsf_sbr_rpt_side_ism_fabric_rtr ;
input  llcsf_sbr_rpt_teom_rtr ;
input  llcsf_sbr_rpt_tnpput_rtr ;
input  [7:0] llcsf_sbr_rpt_tpayload_rtr ;
input  llcsf_sbr_rpt_tpcput_rtr ;
input  llsip_n_cache_adhocs_cache_QReqn ;
input  llsip_n_cache_adhocs_cache_config_done ;
input  llsip_n_cache_adhocs_cache_pwrgood_rst_b ;
input  llsip_n_cache_adhocs_llcdata_DataGrnt ;
input  llsip_n_cache_adhocs_llctag_Grnt ;
input  llsip_n_cache_adhocs_rsftag_Grnt ;
input  llsip_n_cache_infr_CbMcCorDataErrU124H ;
input  llsip_n_cache_infr_CbMcUnCorDataErrU124H ;
input  [1:0] llsip_n_cache_infr_DpFailU125H ;
input  [5:0] llsip_n_cache_infr_FailPerHipBothChunksUH ;
input  llsip_n_cache_infr_ForcePwrGoodPOK ;
input  llsip_n_cache_infr_ParityErrUH ;
input  llsip_n_cache_infr_bist_grnt_2h_south ;
input  [15:0] llsip_n_cache_infr_cache_sbep_strap_local_portid ;
input  llsip_n_cache_infr_cri_rst_b ;
input  [17:0] llsip_n_cache_infr_datavisaUnnnH ;
input  llsip_n_cache_infr_fglobal_visa_in_cfg_in_VISA_FRAME ;
input  llsip_n_cache_infr_fglobal_visa_in_cfg_in_VISA_SERDATA ;
input  llsip_n_cache_infr_fglobal_visa_in_cfg_in_VISA_SERSTB ;
input  [15:0] llsip_n_cache_infr_gpsb_sbep_strap_ncevents_destid ;
input  [15:0] llsip_n_cache_infr_i_cri_addr ;
input  [3:0] llsip_n_cache_infr_i_cri_addvalid_h ;
input  llsip_n_cache_infr_i_cri_rw ;
input  [31:0] llsip_n_cache_infr_i_cri_writedata ;
input  llsip_n_cache_infr_i_cri_xferstarted_h ;
input  llsip_n_cache_infr_jta_clkgate_ovrd ;
input  llsip_n_cache_infr_jta_force_clkreq ;
input  llsip_n_cache_infr_jta_force_creditreq ;
input  llsip_n_cache_infr_jta_force_idle ;
input  llsip_n_cache_infr_jta_force_notidle ;
input  [51:6] llsip_n_cache_infr_llc_Address ;
input  llsip_n_cache_infr_llc_DataRd ;
input  llsip_n_cache_infr_llc_DataWrite ;
input  llsip_n_cache_infr_llc_EarlyDataGrnt ;
input  llsip_n_cache_infr_llc_StateCVDblErr ;
input  llsip_n_cache_infr_llc_StateCVSglErr ;
input  llsip_n_cache_infr_llc_TagDblErr ;
input  llsip_n_cache_infr_llc_TagSglErr ;
input  llsip_n_cache_infr_llc_TwoLMDblErr ;
input  llsip_n_cache_infr_llc_TwoLMSglErr ;
input  llsip_n_cache_infr_llc_TwoLMWriteEn ;
input  llsip_n_cache_infr_llc_lru_xdf_compressed_fail ;
input  llsip_n_cache_infr_llc_stcv_xdf_compressed_fail ;
input  llsip_n_cache_infr_llc_tag_xdf_compressed_fail ;
input  llsip_n_cache_infr_llc_twolm_xdf_compressed_fail ;
input  [4:0] llsip_n_cache_infr_llc_wayencoded ;
input  llsip_n_cache_infr_llctag_FuncClkEn ;
input  llsip_n_cache_infr_rsf_StateCVDblErr ;
input  llsip_n_cache_infr_rsf_StateCVSglErr ;
input  llsip_n_cache_infr_rsf_TagDblErr ;
input  llsip_n_cache_infr_rsf_TagSglErr ;
input  llsip_n_cache_infr_rsf_stcv_xdf_compressed_fail ;
input  llsip_n_cache_infr_rsf_tag_xdf_compressed_fail ;
input  [4:0] llsip_n_cache_infr_rsf_wayencoded ;
input  [4:0] llsip_n_cache_infr_strap_mca_bank_id ;
input  [7:0] llsip_n_cache_infr_strap_mca_bank_index ;
input  llsip_n_cache_infr_visa_all_dis ;
input  llsip_n_cache_infr_visa_customer_dis ;
input  llsip_n_i_hmesh_rpt_right_CmsRptClkGate ;
input  llsip_n_i_llcdata0_o_CritChunk ;
input  llsip_n_i_llcdata0_o_DataGrnt ;
input  llsip_n_i_llcdata0_o_DataRd ;
input  [11:0] llsip_n_i_llcdata0_o_DataWay ;
input  llsip_n_i_llcdata0_o_DataWayFrc ;
input  llsip_n_i_llcdata0_o_DataWrEn ;
input  llsip_n_i_llcdata1_DataGrnt_2h ;
input  [11:0] llsip_n_i_llcdata1_WaySel ;
input  [17:6] llsip_n_i_llcdata1_i_Set ;
input  [183:0] llsip_n_i_llcdata1_i_WriteSplitData_183_0 ;
input  [1:0] llsip_n_i_llcdata1_i_lyadata_par ;
input  [24:0] llsip_n_i_llcdata1_trim_fuse_in ;
input  llsip_n_i_mem_wrapper_n_DATA_BIST_EN_N ;
input  llsip_n_i_mem_wrapper_n_TAG_BIST_EN_N ;
input  llsip_n_i_mem_wrapper_n_backdoorhvmmode_in ;
input  llsip_n_i_mem_wrapper_n_custom_agumap_in ;
input  llsip_n_i_mem_wrapper_n_up_clkungate_in ;
input  llsip_n_i_mem_wrapper_n_up_fail_in ;
input  llsip_n_i_mem_wrapper_n_up_rstdp_so_in ;
input  [1:0] llsip_n_i_mem_wrapper_n_xdf_error_type_in ;
input  [1:0] llsip_n_i_mem_wrapper_n_xdf_mode_in ;
input  [2:0] llsip_n_i_mem_wrapper_n_xdf_num_entries_in ;
input  llsip_n_i_mem_wrapper_n_xdf_override_en_in ;
input  llsip_n_i_mem_wrapper_n_xdf_report_first_in ;
input  llsip_n_i_mem_wrapper_n_xdf_reset_in ;
input  llsip_n_lsf_sig_pipe_TwoLMWriteEn ;
input  [27:0] llsip_n_lsf_sig_pipe_WriteTwoLM ;
input  llsip_n_lya_clk_stop_disable ;
input  llsip_n_lya_en ;
input  [1:0] llsip_n_lya_mode ;
input  [2:0] llsip_n_lya_segment ;
input  llsip_n_lya_slice ;
input  [15:0] srb_llc_tap_address_driver_in ;
input  srb_llc_tap_fdfx_earlyboot_exit ;
input  srb_llc_tap_fdfx_policy_update ;
input  [3:0] srb_llc_tap_fdfx_secure_policy ;
input  stf2_clk_out ;
input  stf2_rst_out ;
output llc_n_dft_stub_arrayfrz_out ;
output llc_n_lcp_fublet0_LcpDatOut ;
output llc_n_odi1_ot_rtdo ;
output llc_n_usc_sib_next_si ;
output llc_n_usc_sib_next_update_out ;
output llc_n_usc_sib_sel_out ;
output [41:0] llc_stf_latch_rpt1_nstf_ring_pkt ;
output [7:0] llc_stf_ult_llc_s_usc_uscan_si ;
output llcsf_iosf_sb_port_MEOM_toft ;
output llcsf_iosf_sb_port_MNPPUT_toft ;
output [7:0] llcsf_iosf_sb_port_MPAYLOAD_toft ;
output llcsf_iosf_sb_port_MPCPUT_toft ;
output [2:0] llcsf_iosf_sb_port_SIDE_ISM_AGENT_toft ;
output llcsf_iosf_sb_port_TNPCUP_toft ;
output llcsf_iosf_sb_port_TPCCUP_toft ;
output llcsf_sbr_rpt_pok_rtr ;
output llsip_n_cache_adhocs_LogicResetUnnnH_1 ;
output llsip_n_cache_adhocs_SafeModeUnnnH_1 ;
output llsip_n_cache_adhocs_cache_LLCPipeDrain ;
output llsip_n_cache_adhocs_cache_QAcceptn ;
output llsip_n_cache_adhocs_cache_QActive ;
output llsip_n_cache_adhocs_fsta_afd_trig_out_3 ;
output llsip_n_cache_infr_CbCRCMCIParityErrUnn1H ;
output llsip_n_cache_infr_CbCRDisableParityErrUnnnH ;
output llsip_n_cache_infr_EnClkMod_2UH ;
output [1:0] llsip_n_cache_infr_IcDpInjDataErrCRUnn1H ;
output llsip_n_cache_infr_McaConfig_poisonenabled ;
output llsip_n_cache_infr_cbAddrOnlyMatchTriggerU116H ;
output llsip_n_cache_infr_llc_disable ;
output llsip_n_cache_infr_mra_repair_done ;
output llsip_n_cache_infr_mra_repair_done_0 ;
output [1:0] llsip_n_cache_infr_o_cri_datawidth ;
output [31:0] llsip_n_cache_infr_o_cri_readdata ;
output llsip_n_cache_infr_o_cri_startxfer_h ;
output llsip_n_cache_infr_o_cri_trdy_l ;
output llsip_n_cache_infr_pmlc_stbypass_out ;
output llsip_n_cache_infr_rsf_disable ;
output [47:0] llsip_n_cache_infr_visa_lane_out ;
output llsip_n_cache_infr_visa_serial_rd_data_out_infr ;
output [183:0] llsip_n_i_llcdata1_o_SplitData_183_0 ;
output llsip_n_i_mem_wrapper_n_UC_out ;
output [36:0] llsip_n_i_mem_wrapper_n_dn_fcabist_addr ;
output llsip_n_i_mem_wrapper_n_dn_fcabist_addr_oob ;
output llsip_n_i_mem_wrapper_n_dn_fcabist_clkungate ;
output llsip_n_i_mem_wrapper_n_dn_fcabist_command ;
output llsip_n_i_mem_wrapper_n_dn_fcabist_delay_write ;
output llsip_n_i_mem_wrapper_n_dn_fcabist_eng_reset_b ;
output [2:0] llsip_n_i_mem_wrapper_n_dn_fcabist_pri_op ;
output llsip_n_i_mem_wrapper_n_dn_fcabist_rd_inv ;
output llsip_n_i_mem_wrapper_n_dn_fcabist_rstdp_si ;
output [1:0] llsip_n_i_mem_wrapper_n_dn_fcabist_sec_op ;
output llsip_n_i_mem_wrapper_n_dn_fcabist_wrt_inv ;
output [14:0] llsip_n_i_mem_wrapper_n_total_error_counter_out ;
output llsip_n_i_mem_wrapper_n_xdf_full_out ;
output [27:0] llsip_n_lsf_sig_pipe_TwoLMBits ;

wire clk_mesh_uclk_gnr_or_llcsf_n_out ;
wire clk_mesh_uclk_ldop_llcsf_n_clkout ;
wire clk_uclk_gnr_or_llcsf_n_out ;
wire clk_uclk_ldop_llcsf_n_clkout ;
wire llcsf_n_pca_dft_clk_uclk_pdop_div_by_4_llcsf_n_clkout ;
wire llcsf_n_pca_dft_clk_uclk_pdop_llcsf_n_clkfree ;
wire llcsf_n_pca_dft_clk_ref400_pdop_llcsf_n_clkout ;
wire uclk_r311_0_0 ;
wire uclk_r311_2_0 ;
wire uclk_r312_0_0 ;
wire uclk_r312_2_0 ;
wire uclk_r322_0_0 ;
wire uclk_stage0_0 ;

gnr_ldop_0_1 clk_mesh_uclk_ldop_llcsf_n ( 
    .clkout ( clk_mesh_uclk_ldop_llcsf_n_clkout ) , 
    .en ( clk_mesh_uclk_gnr_or_llcsf_n_out ) , 
    .uclk_r311_2_0 ( uclk_r311_2_0 ) , .uclk_r312_2_0 ( uclk_r312_2_0 ) , 
    .uclk_r311_0_0 ( uclk_r311_0_0 ) , .uclk_r312_0_0 ( uclk_r312_0_0 ) , 
    .uclk_r322_0_0 ( uclk_r322_0_0 ) ) ;
gnr_ldop_1 clk_uclk_ldop_llcsf_n ( .clkout ( clk_uclk_ldop_llcsf_n_clkout ) , 
    .en ( clk_uclk_gnr_or_llcsf_n_out ) , .uclk_r311_0_0 ( uclk_r311_0_0 ) , 
    .uclk_r311_2_0 ( uclk_r311_2_0 ) , .uclk_r312_0_0 ( uclk_r312_0_0 ) , 
    .uclk_r312_2_0 ( uclk_r312_2_0 ) , .uclk_r322_0_0 ( uclk_r322_0_0 ) , 
    .uclk_stage0_0 ( uclk_stage0_0 ) ) ;
llcsf_n_pca_dft llcsf_n_pca_dft ( 
    .clk_ref400_pdop_llcsf_n_clkin ( clk_ref400_pdop_llcsf_n_clkin ) , 
    .clk_uclk_pdop_llcsf_n_clkin ( clk_uclk_pdop_llcsf_n_clkin ) , 
    .clk_ref400_pdop_llcsf_n_clkout ( llcsf_n_pca_dft_clk_ref400_pdop_llcsf_n_clkout ) , 
    .clk_uclk_pdop_div_by_4_llcsf_n_clkout ( llcsf_n_pca_dft_clk_uclk_pdop_div_by_4_llcsf_n_clkout ) , 
    .clk_uclk_pdop_llcsf_n_clkfree ( llcsf_n_pca_dft_clk_uclk_pdop_llcsf_n_clkfree ) , 
    .uclk_stage0_0 ( uclk_stage0_0 ) ) ;
endmodule
