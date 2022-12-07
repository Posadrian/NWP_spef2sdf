//-------------------------------------------------------------------
// FILENAME          : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/runs/cpu_tile/1276.4/rtlfp/collateral/td/cbox/cbox_td.v
// USER              : cbheitho
// TIMESTAMP         : Sat Sep 10 17:23:20 2022
// BLOCK             : cbox.design
// NLIB              : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/runs/cpu_tile/1276.4/rtlfp/outputs/rtlfp_write_collateral/nlib/cpu_tile/cpu_tile.nlib
// BUILD_DIR              : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/runs/cpu_tile/1276.4
// CTH_SETUP_CMD       : /nfs/site/proj/hdk/pu_tu/prd/liteinfra/1.8.SP1.p02/commonFlow/bin/cth_psetup -proj gnr/22.03.020 -cfg_ov /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/.cth_setup_files/infraConfig_cbheitho_22098_426529184.cth -ward /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1 -x 'source /p/hdk/cad/eou_utils/22.01.005/bin/setup_r2g' -cfg gnr.cth
// FUSIONCOMPILER_DIR  : /p/hdk/cad/fusioncompiler/S-2021.06-SP5-T-20220702
// ivar(tech,ndm_tech_file)       : /p/hdk/cad/pdk/pdk764_r0.4HP3_22ww20.1/apr/synopsys/tech/m17_6x_2ya_2yb_2yc_2yd_1ye_1ga_mim3x_1gb__bumpp/g1m_8dg_50pp_tp4/p1276_icc2.tf
// HOST              : scdh074307.sc.intel.com
// PROCEDURE         : ::collgen::fc::write_shell_netlist non_pg_shell cbox /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/runs/cpu_tile/1276.4/rtlfp/collateral/td/cbox ./scratch
// PROC_SOURCE       : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/src/cpu_tile/1276.4/rtlfp/scripts/rtlfp_block_overrides/collgen_overrides.tcl
//                   :
// COMMENT           : Shell only Non PG netlist
// WRITE_RUNTIME     : 00:00:00
//-------------------------------------------------------------------


module cbox ( b2idi_IDIC2UStrap_Hash , b2idi_IDIC2UStrap_Parity , 
    cbox_b2idi_visa_all_disable , cbox_b2idi_visa_custormer_disable , 
    cbox_dft_usc_fdfx_powergood , cbox_isolation_control_in , 
    cbox_pwr_mgmt_in , cbox_sleep_fuse_in , cbox_visa_all_dis_cha , 
    cbox_visa_all_disable_chacms , cbox_visa_customer_dis_cha , 
    cbox_visa_customer_disable_chacms , cha_local_block , cklcpshift , 
    clk_uclk_adop_clkout_cbox_in , scf_coretile_core_b2idi_dfxact , 
    scf_coretile_core_cbox_visa_serial_cfg_in , 
    scf_coretile_core_cha_asta_dfxact , 
    scf_coretile_core_cms_asta_dfxact_chacms , 
    scf_coretile_core_ip_safe_mode , strap_cms_port_used_cms_cha_cms_pld , 
    CmsMeshRepPwrDnOvrdUnnnH , CmsMeshRepPwrDnOvrdUnnnH_hring , 
    cklcpshift_cbox_out , clk_uclk_adop_miscp_sc_clkout , 
    scf_coretile_core_cbadhocs_fsta_trigev_cha , 
    scf_coretile_core_cms_fsta_trigev_chacms , 
    scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP , 
    cbox0_odi_fub_ov_in_IDVCAPTURE , cbox0_odi_fub_ov_in_IDVEVENTOUT , 
    cbox0_odi_fub_ov_in_IDVFREQA , cbox0_odi_fub_ov_in_IDVFREQB , 
    cbox0_odi_fub_ov_in_IDVSHIFT , cbox0_odi_fub_ov_in_IDVTCLK , 
    cbox0_odi_fub_ov_in_IDVTCTRL , cbox0_odi_fub_ov_in_IDVTD , 
    cbox0_odi_fub_ov_in_IDVTRES , cbox0_odi_fub_ov_in_IDVUPDATE , 
    cha_iov_fub_out0_idv_out_IDVCAPTURE , 
    cha_iov_fub_out0_idv_out_IDVEVENTOUT , cha_iov_fub_out0_idv_out_IDVFREQA , 
    cha_iov_fub_out0_idv_out_IDVFREQB , cha_iov_fub_out0_idv_out_IDVSHIFT , 
    cha_iov_fub_out0_idv_out_IDVTCLK , cha_iov_fub_out0_idv_out_IDVTCTRL , 
    cha_iov_fub_out0_idv_out_IDVTD , cha_iov_fub_out0_idv_out_IDVTRES , 
    cha_iov_fub_out0_idv_out_IDVUPDATE , cha_llcras_LocalFatal , 
    cha_llcras_EWBFlow , cha_llcras_IgnoreErrors , cha_llctag_CV , 
    cha_llctag_Hit , cha_llctag_HitState , cha_llctag_LRU , 
    cha_llctag_MaskHit , cha_llctag_OccupiedWays , cha_llctag_TwoLMBits , 
    cha_llctag_TwoLMHit , cha_llctag_VicTag , cha_llctag_Address , 
    cha_llctag_EarlyGrnt , cha_llctag_FuncClkEn , cha_llctag_Grnt , 
    cha_llctag_HitMask , cha_llctag_LRUWriteEn , cha_llctag_StateCVWriteEn , 
    cha_llctag_TagRead , cha_llctag_TagWayFrc , cha_llctag_TagWrEn , 
    cha_llctag_TwoLMMask , cha_llctag_TwoLMWriteEn , cha_llctag_Way , 
    cha_llctag_WriteCV , cha_llctag_WriteLRU , cha_llctag_WriteState , 
    cha_llctag_WriteTwoLM , cha_rsftag_CV , cha_rsftag_Hit , 
    cha_rsftag_HitState , cha_rsftag_MaskHit , cha_rsftag_OccupiedWays , 
    cha_rsftag_TwoLMHit , cha_rsftag_VicTag , cha_rsftag_Address , 
    cha_rsftag_EarlyGrnt , cha_rsftag_FuncClkEn , cha_rsftag_Grnt , 
    cha_rsftag_HitMask , cha_rsftag_StateCVWriteEn , cha_rsftag_TagRead , 
    cha_rsftag_TagWayFrc , cha_rsftag_TagWrEn , cha_rsftag_TwoLMMask , 
    cha_rsftag_Way , cha_rsftag_WriteCV , cha_rsftag_WriteState , 
    cha_sftag_CV , cha_sftag_Hit , cha_sftag_HitState , cha_sftag_LRU , 
    cha_sftag_MaskHit , cha_sftag_OccupiedWays , cha_sftag_TwoLMBits , 
    cha_sftag_TwoLMHit , cha_sftag_VicTag , cha_sftag_Address , 
    cha_sftag_EarlyGrnt , cha_sftag_FuncClkEn , cha_sftag_Grnt , 
    cha_sftag_HitMask , cha_sftag_LRUWriteEn , cha_sftag_StateCVWriteEn , 
    cha_sftag_TagRead , cha_sftag_TagWayFrc , cha_sftag_TagWrEn , 
    cha_sftag_TwoLMMask , cha_sftag_TwoLMWriteEn , cha_sftag_Way , 
    cha_sftag_WriteCV , cha_sftag_WriteLRU , cha_sftag_WriteState , 
    cha_sftag_WriteTwoLM , hring_left_in_data_bl_data_beparity , 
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
    hring_right_out_pyld_upi_distress , vring_down_in_data_bl_data_beparity , 
    vring_down_in_data_bl_data_byte_en , vring_down_in_data_bl_data_data , 
    vring_down_in_data_bl_data_parity , vring_down_in_data_bl_data_poison , 
    vring_down_in_pyld_QoS_rsvd_1 , vring_down_in_pyld_QoS_rsvd_2 , 
    vring_down_in_pyld_ad_addr , vring_down_in_pyld_ad_dest_QoS , 
    vring_down_in_pyld_ad_dest_always_sink , 
    vring_down_in_pyld_ad_dest_cdt_rtn_port , 
    vring_down_in_pyld_ad_dest_cdt_rtn_row_id , 
    vring_down_in_pyld_ad_dest_destport , 
    vring_down_in_pyld_ad_dest_dst_bounce , 
    vring_down_in_pyld_ad_dest_dst_col_id , 
    vring_down_in_pyld_ad_dest_dst_row_id , 
    vring_down_in_pyld_ad_dest_for_me , vring_down_in_pyld_ad_dest_hdir , 
    vring_down_in_pyld_ad_dest_hpol , vring_down_in_pyld_ad_dest_log_dst_id , 
    vring_down_in_pyld_ad_dest_mesh_shared_vs_ded , 
    vring_down_in_pyld_ad_dest_msg_class , 
    vring_down_in_pyld_ad_dest_reserve , 
    vring_down_in_pyld_ad_dest_tgr_bounce , vring_down_in_pyld_ad_dest_valid , 
    vring_down_in_pyld_ad_fairness_throttle , vring_down_in_pyld_ad_hdr , 
    vring_down_in_pyld_ads_anti_dead_s , 
    vring_down_in_pyld_ak_dest_always_sink , 
    vring_down_in_pyld_ak_dest_cdt_rtn_port , 
    vring_down_in_pyld_ak_dest_cdt_rtn_row_id , 
    vring_down_in_pyld_ak_dest_destport , 
    vring_down_in_pyld_ak_dest_dst_bounce , 
    vring_down_in_pyld_ak_dest_dst_col_id , 
    vring_down_in_pyld_ak_dest_dst_row_id , 
    vring_down_in_pyld_ak_dest_for_me , vring_down_in_pyld_ak_dest_hdir , 
    vring_down_in_pyld_ak_dest_hpol , vring_down_in_pyld_ak_dest_is_go_msg , 
    vring_down_in_pyld_ak_dest_log_dst_id , 
    vring_down_in_pyld_ak_dest_mesh_shared_vs_ded , 
    vring_down_in_pyld_ak_dest_msg_class , 
    vring_down_in_pyld_ak_dest_reserve , vring_down_in_pyld_ak_dest_valid , 
    vring_down_in_pyld_ak_hdr , vring_down_in_pyld_akc_dest_dst_row_id , 
    vring_down_in_pyld_akc_dest_for_me , vring_down_in_pyld_akc_dest_reserve , 
    vring_down_in_pyld_akc_dest_src_row_id , 
    vring_down_in_pyld_akc_dest_srcport_ad , 
    vring_down_in_pyld_akc_dest_srcport_ak , 
    vring_down_in_pyld_akc_dest_srcport_bl , 
    vring_down_in_pyld_akc_dest_valid , vring_down_in_pyld_akc_hdr , 
    vring_down_in_pyld_bl_addr , vring_down_in_pyld_bl_dest_QoS , 
    vring_down_in_pyld_bl_dest_always_sink , 
    vring_down_in_pyld_bl_dest_cdt_rtn_port , 
    vring_down_in_pyld_bl_dest_cdt_rtn_row_id , 
    vring_down_in_pyld_bl_dest_destport , 
    vring_down_in_pyld_bl_dest_dst_bounce , 
    vring_down_in_pyld_bl_dest_dst_col_id , 
    vring_down_in_pyld_bl_dest_dst_row_id , vring_down_in_pyld_bl_dest_eop , 
    vring_down_in_pyld_bl_dest_for_me , vring_down_in_pyld_bl_dest_hdir , 
    vring_down_in_pyld_bl_dest_hpol , vring_down_in_pyld_bl_dest_log_dst_id , 
    vring_down_in_pyld_bl_dest_mesh_shared_vs_ded , 
    vring_down_in_pyld_bl_dest_msg_class , 
    vring_down_in_pyld_bl_dest_reserve , 
    vring_down_in_pyld_bl_dest_single_pump , 
    vring_down_in_pyld_bl_dest_tgr_bounce , vring_down_in_pyld_bl_dest_valid , 
    vring_down_in_pyld_bl_fairness_throttle , vring_down_in_pyld_bl_hdr , 
    vring_down_in_pyld_cr_distress , vring_down_in_pyld_cxl_distress , 
    vring_down_in_pyld_ddr_distress , 
    vring_down_in_pyld_ded_cr_dest_non_ta_local , 
    vring_down_in_pyld_ded_cr_dest_non_ta_sbo_bot , 
    vring_down_in_pyld_ded_cr_dest_non_ta_sbo_top , 
    vring_down_in_pyld_dpt_throttle , vring_down_in_pyld_global_fatal , 
    vring_down_in_pyld_global_scf_active , vring_down_in_pyld_global_viral , 
    vring_down_in_pyld_iv_addr , vring_down_in_pyld_iv_dest , 
    vring_down_in_pyld_sbo_fatal , vring_down_in_pyld_sbo_scf_active , 
    vring_down_in_pyld_thr_distress , vring_down_in_pyld_upi_distress , 
    vring_down_out_data_bl_data_beparity , 
    vring_down_out_data_bl_data_byte_en , vring_down_out_data_bl_data_data , 
    vring_down_out_data_bl_data_parity , vring_down_out_data_bl_data_poison , 
    vring_down_out_pyld_QoS_rsvd_1 , vring_down_out_pyld_QoS_rsvd_2 , 
    vring_down_out_pyld_ad_addr , vring_down_out_pyld_ad_dest_QoS , 
    vring_down_out_pyld_ad_dest_always_sink , 
    vring_down_out_pyld_ad_dest_cdt_rtn_port , 
    vring_down_out_pyld_ad_dest_cdt_rtn_row_id , 
    vring_down_out_pyld_ad_dest_destport , 
    vring_down_out_pyld_ad_dest_dst_bounce , 
    vring_down_out_pyld_ad_dest_dst_col_id , 
    vring_down_out_pyld_ad_dest_dst_row_id , 
    vring_down_out_pyld_ad_dest_for_me , vring_down_out_pyld_ad_dest_hdir , 
    vring_down_out_pyld_ad_dest_hpol , 
    vring_down_out_pyld_ad_dest_log_dst_id , 
    vring_down_out_pyld_ad_dest_mesh_shared_vs_ded , 
    vring_down_out_pyld_ad_dest_msg_class , 
    vring_down_out_pyld_ad_dest_reserve , 
    vring_down_out_pyld_ad_dest_tgr_bounce , 
    vring_down_out_pyld_ad_dest_valid , 
    vring_down_out_pyld_ad_fairness_throttle , vring_down_out_pyld_ad_hdr , 
    vring_down_out_pyld_ads_anti_dead_s , 
    vring_down_out_pyld_ak_dest_always_sink , 
    vring_down_out_pyld_ak_dest_cdt_rtn_port , 
    vring_down_out_pyld_ak_dest_cdt_rtn_row_id , 
    vring_down_out_pyld_ak_dest_destport , 
    vring_down_out_pyld_ak_dest_dst_bounce , 
    vring_down_out_pyld_ak_dest_dst_col_id , 
    vring_down_out_pyld_ak_dest_dst_row_id , 
    vring_down_out_pyld_ak_dest_for_me , vring_down_out_pyld_ak_dest_hdir , 
    vring_down_out_pyld_ak_dest_hpol , vring_down_out_pyld_ak_dest_is_go_msg , 
    vring_down_out_pyld_ak_dest_log_dst_id , 
    vring_down_out_pyld_ak_dest_mesh_shared_vs_ded , 
    vring_down_out_pyld_ak_dest_msg_class , 
    vring_down_out_pyld_ak_dest_reserve , vring_down_out_pyld_ak_dest_valid , 
    vring_down_out_pyld_ak_hdr , vring_down_out_pyld_akc_dest_dst_row_id , 
    vring_down_out_pyld_akc_dest_for_me , 
    vring_down_out_pyld_akc_dest_reserve , 
    vring_down_out_pyld_akc_dest_src_row_id , 
    vring_down_out_pyld_akc_dest_srcport_ad , 
    vring_down_out_pyld_akc_dest_srcport_ak , 
    vring_down_out_pyld_akc_dest_srcport_bl , 
    vring_down_out_pyld_akc_dest_valid , vring_down_out_pyld_akc_hdr , 
    vring_down_out_pyld_bl_addr , vring_down_out_pyld_bl_dest_QoS , 
    vring_down_out_pyld_bl_dest_always_sink , 
    vring_down_out_pyld_bl_dest_cdt_rtn_port , 
    vring_down_out_pyld_bl_dest_cdt_rtn_row_id , 
    vring_down_out_pyld_bl_dest_destport , 
    vring_down_out_pyld_bl_dest_dst_bounce , 
    vring_down_out_pyld_bl_dest_dst_col_id , 
    vring_down_out_pyld_bl_dest_dst_row_id , vring_down_out_pyld_bl_dest_eop , 
    vring_down_out_pyld_bl_dest_for_me , vring_down_out_pyld_bl_dest_hdir , 
    vring_down_out_pyld_bl_dest_hpol , 
    vring_down_out_pyld_bl_dest_log_dst_id , 
    vring_down_out_pyld_bl_dest_mesh_shared_vs_ded , 
    vring_down_out_pyld_bl_dest_msg_class , 
    vring_down_out_pyld_bl_dest_reserve , 
    vring_down_out_pyld_bl_dest_single_pump , 
    vring_down_out_pyld_bl_dest_tgr_bounce , 
    vring_down_out_pyld_bl_dest_valid , 
    vring_down_out_pyld_bl_fairness_throttle , vring_down_out_pyld_bl_hdr , 
    vring_down_out_pyld_cr_distress , vring_down_out_pyld_cxl_distress , 
    vring_down_out_pyld_ddr_distress , 
    vring_down_out_pyld_ded_cr_dest_non_ta_local , 
    vring_down_out_pyld_ded_cr_dest_non_ta_sbo_bot , 
    vring_down_out_pyld_ded_cr_dest_non_ta_sbo_top , 
    vring_down_out_pyld_dpt_throttle , vring_down_out_pyld_global_fatal , 
    vring_down_out_pyld_global_scf_active , vring_down_out_pyld_global_viral , 
    vring_down_out_pyld_iv_addr , vring_down_out_pyld_iv_dest , 
    vring_down_out_pyld_sbo_fatal , vring_down_out_pyld_sbo_scf_active , 
    vring_down_out_pyld_thr_distress , vring_down_out_pyld_upi_distress , 
    vring_up_in_data_bl_data_beparity , vring_up_in_data_bl_data_byte_en , 
    vring_up_in_data_bl_data_data , vring_up_in_data_bl_data_parity , 
    vring_up_in_data_bl_data_poison , vring_up_in_pyld_QoS_rsvd_1 , 
    vring_up_in_pyld_QoS_rsvd_2 , vring_up_in_pyld_ad_addr , 
    vring_up_in_pyld_ad_dest_QoS , vring_up_in_pyld_ad_dest_always_sink , 
    vring_up_in_pyld_ad_dest_cdt_rtn_port , 
    vring_up_in_pyld_ad_dest_cdt_rtn_row_id , 
    vring_up_in_pyld_ad_dest_destport , vring_up_in_pyld_ad_dest_dst_bounce , 
    vring_up_in_pyld_ad_dest_dst_col_id , 
    vring_up_in_pyld_ad_dest_dst_row_id , vring_up_in_pyld_ad_dest_for_me , 
    vring_up_in_pyld_ad_dest_hdir , vring_up_in_pyld_ad_dest_hpol , 
    vring_up_in_pyld_ad_dest_log_dst_id , 
    vring_up_in_pyld_ad_dest_mesh_shared_vs_ded , 
    vring_up_in_pyld_ad_dest_msg_class , vring_up_in_pyld_ad_dest_reserve , 
    vring_up_in_pyld_ad_dest_tgr_bounce , vring_up_in_pyld_ad_dest_valid , 
    vring_up_in_pyld_ad_fairness_throttle , vring_up_in_pyld_ad_hdr , 
    vring_up_in_pyld_ads_anti_dead_s , vring_up_in_pyld_ak_dest_always_sink , 
    vring_up_in_pyld_ak_dest_cdt_rtn_port , 
    vring_up_in_pyld_ak_dest_cdt_rtn_row_id , 
    vring_up_in_pyld_ak_dest_destport , vring_up_in_pyld_ak_dest_dst_bounce , 
    vring_up_in_pyld_ak_dest_dst_col_id , 
    vring_up_in_pyld_ak_dest_dst_row_id , vring_up_in_pyld_ak_dest_for_me , 
    vring_up_in_pyld_ak_dest_hdir , vring_up_in_pyld_ak_dest_hpol , 
    vring_up_in_pyld_ak_dest_is_go_msg , vring_up_in_pyld_ak_dest_log_dst_id , 
    vring_up_in_pyld_ak_dest_mesh_shared_vs_ded , 
    vring_up_in_pyld_ak_dest_msg_class , vring_up_in_pyld_ak_dest_reserve , 
    vring_up_in_pyld_ak_dest_valid , vring_up_in_pyld_ak_hdr , 
    vring_up_in_pyld_akc_dest_dst_row_id , vring_up_in_pyld_akc_dest_for_me , 
    vring_up_in_pyld_akc_dest_reserve , vring_up_in_pyld_akc_dest_src_row_id , 
    vring_up_in_pyld_akc_dest_srcport_ad , 
    vring_up_in_pyld_akc_dest_srcport_ak , 
    vring_up_in_pyld_akc_dest_srcport_bl , vring_up_in_pyld_akc_dest_valid , 
    vring_up_in_pyld_akc_hdr , vring_up_in_pyld_bl_addr , 
    vring_up_in_pyld_bl_dest_QoS , vring_up_in_pyld_bl_dest_always_sink , 
    vring_up_in_pyld_bl_dest_cdt_rtn_port , 
    vring_up_in_pyld_bl_dest_cdt_rtn_row_id , 
    vring_up_in_pyld_bl_dest_destport , vring_up_in_pyld_bl_dest_dst_bounce , 
    vring_up_in_pyld_bl_dest_dst_col_id , 
    vring_up_in_pyld_bl_dest_dst_row_id , vring_up_in_pyld_bl_dest_eop , 
    vring_up_in_pyld_bl_dest_for_me , vring_up_in_pyld_bl_dest_hdir , 
    vring_up_in_pyld_bl_dest_hpol , vring_up_in_pyld_bl_dest_log_dst_id , 
    vring_up_in_pyld_bl_dest_mesh_shared_vs_ded , 
    vring_up_in_pyld_bl_dest_msg_class , vring_up_in_pyld_bl_dest_reserve , 
    vring_up_in_pyld_bl_dest_single_pump , 
    vring_up_in_pyld_bl_dest_tgr_bounce , vring_up_in_pyld_bl_dest_valid , 
    vring_up_in_pyld_bl_fairness_throttle , vring_up_in_pyld_bl_hdr , 
    vring_up_in_pyld_cr_distress , vring_up_in_pyld_cxl_distress , 
    vring_up_in_pyld_ddr_distress , 
    vring_up_in_pyld_ded_cr_dest_non_ta_local , 
    vring_up_in_pyld_ded_cr_dest_non_ta_sbo_bot , 
    vring_up_in_pyld_ded_cr_dest_non_ta_sbo_top , 
    vring_up_in_pyld_dpt_throttle , vring_up_in_pyld_global_fatal , 
    vring_up_in_pyld_global_scf_active , vring_up_in_pyld_global_viral , 
    vring_up_in_pyld_iv_addr , vring_up_in_pyld_iv_dest , 
    vring_up_in_pyld_sbo_fatal , vring_up_in_pyld_sbo_scf_active , 
    vring_up_in_pyld_thr_distress , vring_up_in_pyld_upi_distress , 
    vring_up_out_data_bl_data_beparity , vring_up_out_data_bl_data_byte_en , 
    vring_up_out_data_bl_data_data , vring_up_out_data_bl_data_parity , 
    vring_up_out_data_bl_data_poison , vring_up_out_pyld_QoS_rsvd_1 , 
    vring_up_out_pyld_QoS_rsvd_2 , vring_up_out_pyld_ad_addr , 
    vring_up_out_pyld_ad_dest_QoS , vring_up_out_pyld_ad_dest_always_sink , 
    vring_up_out_pyld_ad_dest_cdt_rtn_port , 
    vring_up_out_pyld_ad_dest_cdt_rtn_row_id , 
    vring_up_out_pyld_ad_dest_destport , 
    vring_up_out_pyld_ad_dest_dst_bounce , 
    vring_up_out_pyld_ad_dest_dst_col_id , 
    vring_up_out_pyld_ad_dest_dst_row_id , vring_up_out_pyld_ad_dest_for_me , 
    vring_up_out_pyld_ad_dest_hdir , vring_up_out_pyld_ad_dest_hpol , 
    vring_up_out_pyld_ad_dest_log_dst_id , 
    vring_up_out_pyld_ad_dest_mesh_shared_vs_ded , 
    vring_up_out_pyld_ad_dest_msg_class , vring_up_out_pyld_ad_dest_reserve , 
    vring_up_out_pyld_ad_dest_tgr_bounce , vring_up_out_pyld_ad_dest_valid , 
    vring_up_out_pyld_ad_fairness_throttle , vring_up_out_pyld_ad_hdr , 
    vring_up_out_pyld_ads_anti_dead_s , 
    vring_up_out_pyld_ak_dest_always_sink , 
    vring_up_out_pyld_ak_dest_cdt_rtn_port , 
    vring_up_out_pyld_ak_dest_cdt_rtn_row_id , 
    vring_up_out_pyld_ak_dest_destport , 
    vring_up_out_pyld_ak_dest_dst_bounce , 
    vring_up_out_pyld_ak_dest_dst_col_id , 
    vring_up_out_pyld_ak_dest_dst_row_id , vring_up_out_pyld_ak_dest_for_me , 
    vring_up_out_pyld_ak_dest_hdir , vring_up_out_pyld_ak_dest_hpol , 
    vring_up_out_pyld_ak_dest_is_go_msg , 
    vring_up_out_pyld_ak_dest_log_dst_id , 
    vring_up_out_pyld_ak_dest_mesh_shared_vs_ded , 
    vring_up_out_pyld_ak_dest_msg_class , vring_up_out_pyld_ak_dest_reserve , 
    vring_up_out_pyld_ak_dest_valid , vring_up_out_pyld_ak_hdr , 
    vring_up_out_pyld_akc_dest_dst_row_id , 
    vring_up_out_pyld_akc_dest_for_me , vring_up_out_pyld_akc_dest_reserve , 
    vring_up_out_pyld_akc_dest_src_row_id , 
    vring_up_out_pyld_akc_dest_srcport_ad , 
    vring_up_out_pyld_akc_dest_srcport_ak , 
    vring_up_out_pyld_akc_dest_srcport_bl , vring_up_out_pyld_akc_dest_valid , 
    vring_up_out_pyld_akc_hdr , vring_up_out_pyld_bl_addr , 
    vring_up_out_pyld_bl_dest_QoS , vring_up_out_pyld_bl_dest_always_sink , 
    vring_up_out_pyld_bl_dest_cdt_rtn_port , 
    vring_up_out_pyld_bl_dest_cdt_rtn_row_id , 
    vring_up_out_pyld_bl_dest_destport , 
    vring_up_out_pyld_bl_dest_dst_bounce , 
    vring_up_out_pyld_bl_dest_dst_col_id , 
    vring_up_out_pyld_bl_dest_dst_row_id , vring_up_out_pyld_bl_dest_eop , 
    vring_up_out_pyld_bl_dest_for_me , vring_up_out_pyld_bl_dest_hdir , 
    vring_up_out_pyld_bl_dest_hpol , vring_up_out_pyld_bl_dest_log_dst_id , 
    vring_up_out_pyld_bl_dest_mesh_shared_vs_ded , 
    vring_up_out_pyld_bl_dest_msg_class , vring_up_out_pyld_bl_dest_reserve , 
    vring_up_out_pyld_bl_dest_single_pump , 
    vring_up_out_pyld_bl_dest_tgr_bounce , vring_up_out_pyld_bl_dest_valid , 
    vring_up_out_pyld_bl_fairness_throttle , vring_up_out_pyld_bl_hdr , 
    vring_up_out_pyld_cr_distress , vring_up_out_pyld_cxl_distress , 
    vring_up_out_pyld_ddr_distress , 
    vring_up_out_pyld_ded_cr_dest_non_ta_local , 
    vring_up_out_pyld_ded_cr_dest_non_ta_sbo_bot , 
    vring_up_out_pyld_ded_cr_dest_non_ta_sbo_top , 
    vring_up_out_pyld_dpt_throttle , vring_up_out_pyld_global_fatal , 
    vring_up_out_pyld_global_scf_active , vring_up_out_pyld_global_viral , 
    vring_up_out_pyld_iv_addr , vring_up_out_pyld_iv_dest , 
    vring_up_out_pyld_sbo_fatal , vring_up_out_pyld_sbo_scf_active , 
    vring_up_out_pyld_thr_distress , vring_up_out_pyld_upi_distress , 
    Strap_mca_bank_id_cbutils , Strap_mca_bank_index_cbutils , 
    b2idi_IDIC2UStrap_DataHdrSep , b2idi_sbr_rpt_mnpcup_rtr , 
    b2idi_sbr_rpt_mpccup_rtr , b2idi_sbr_rpt_side_ism_fabric_rtr , 
    b2idi_sbr_rpt_teom_rtr , b2idi_sbr_rpt_tnpput_rtr , 
    b2idi_sbr_rpt_tpayload_rtr , b2idi_sbr_rpt_tpcput_rtr , capture_dr_en , 
    capture_out , cbox0_iov_odi_ubp_repeaters_ubp_in , cbox_dft_usc_sib_sel , 
    cbox_dft_usc_sib_si , cbox_dft_usc_sib_update , cbox_dft_usc_uscan_si , 
    cha_cms_strap_dest_port_id , cha_iosf_portid_strap , 
    cha_lcp_buf_in_LcpDatIn , cha_sbr_rpt_mnpcup_rtr , 
    cha_sbr_rpt_mpccup_rtr , cha_sbr_rpt_side_ism_fabric_rtr , 
    cha_sbr_rpt_teom_rtr , cha_sbr_rpt_tnpput_rtr , cha_sbr_rpt_tparity_rtr , 
    cha_sbr_rpt_tpayload_rtr , cha_sbr_rpt_tpcput_rtr , cha_strap_rev_id , 
    clk_uclk_gnr_or_cbox_in1 , clk_uqclk_gnr_pdop_divrst_cbox_init , 
    cms_iosf_portid_strap , cms_sbr_rpt_mnpcup_rtr , cms_sbr_rpt_mpccup_rtr , 
    cms_sbr_rpt_side_ism_fabric_rtr , cms_sbr_rpt_teom_rtr , 
    cms_sbr_rpt_tnpput_rtr , cms_sbr_rpt_tpayload_rtr , 
    cms_sbr_rpt_tpcput_rtr , core_c2u_strap_version , 
    gpsb_sbep_strap_mca_destid , gpsb_sbep_strap_pmon_destid , llcdata_Data , 
    llcdata_Parity , llcdata_Poison , mca_bank_id_coretile_cms_pld , 
    mca_bank_index_coretile_cms_pld , pmu_freeze_in , 
    scf_coretile_core_Strap_idi_ena_go_err_on_wb_cbpipes , 
    scf_coretile_core_Strap_idi_ena_spec_snoop_cbpipes , 
    scf_coretile_core_b2idi_config_done , scf_coretile_core_b2idi_fpgpok , 
    scf_coretile_core_bisr_clk_pd_vinf , 
    scf_coretile_core_bisr_reset_pd_vinf , 
    scf_coretile_core_bisr_shift_en_pd_vinf , 
    scf_coretile_core_cbox_pipep_repeater_wrap_clock_gater_en , 
    scf_coretile_core_cha_cms_data_bisr_si_pd , 
    scf_coretile_core_cha_cms_data_fary_ijtag_select , 
    scf_coretile_core_cha_cms_pld_fary_ijtag_select , 
    scf_coretile_core_cha_config_done , 
    scf_coretile_core_cha_datap_fary_ijtag_select , 
    scf_coretile_core_cha_fpgpok , scf_coretile_core_cha_ip_prim_rst_b , 
    scf_coretile_core_cha_ip_pwrgood_rst_b , 
    scf_coretile_core_cha_ism_iosf_jtag_JTA_CLKGATE_OVRD , 
    scf_coretile_core_cha_ism_iosf_jtag_JTA_FORCE_CLKREQ , 
    scf_coretile_core_cha_ism_iosf_jtag_JTA_FORCE_CREDITREQ , 
    scf_coretile_core_cha_ism_iosf_jtag_JTA_FORCE_IDLE , 
    scf_coretile_core_cha_ism_iosf_jtag_JTA_FORCE_NOTIDLE , 
    scf_coretile_core_cha_pipep_fary_ijtag_select , 
    scf_coretile_core_cha_pldp_fary_ijtag_select , 
    scf_coretile_core_cha_strap_hotplugen_cbadhocs , 
    scf_coretile_core_cha_strap_scalability_cbadhocs , 
    scf_coretile_core_cha_strap_txt_plt_enabled_cbadhocs , 
    scf_coretile_core_cha_strap_wayness_cbadhocs , 
    scf_coretile_core_cms_config_done , scf_coretile_core_cms_fpgpok , 
    scf_coretile_core_cmsidi_ip_prim_rst_b , 
    scf_coretile_core_cmsidi_ip_pwrgood_rst_b , 
    scf_coretile_core_idi_data_if_C2U_DATA_BYTE_ENABLE , 
    scf_coretile_core_idi_data_if_C2U_DATA_BYTE_ENABLE_PARITY , 
    scf_coretile_core_idi_data_if_C2U_DATA_DATA , 
    scf_coretile_core_idi_data_if_C2U_DATA_PARITY , 
    scf_coretile_core_idi_data_if_C2U_DATA_POISON , 
    scf_coretile_core_idi_if_C2U_DATA_VALID , 
    scf_coretile_core_idi_pld_if_C2U_DATA_BOGUS , 
    scf_coretile_core_idi_pld_if_C2U_DATA_CHUNKVALID , 
    scf_coretile_core_idi_pld_if_C2U_DATA_FULL_LINE , 
    scf_coretile_core_idi_pld_if_C2U_DATA_SPARE , 
    scf_coretile_core_idi_pld_if_C2U_DATA_UQID , 
    scf_coretile_core_idi_pld_if_C2U_REQ_ADDRESS , 
    scf_coretile_core_idi_pld_if_C2U_REQ_ADDRPARITY , 
    scf_coretile_core_idi_pld_if_C2U_REQ_CACHELOCALLY , 
    scf_coretile_core_idi_pld_if_C2U_REQ_CLOS , 
    scf_coretile_core_idi_pld_if_C2U_REQ_CQID_11_0 , 
    scf_coretile_core_idi_pld_if_C2U_REQ_HASH , 
    scf_coretile_core_idi_pld_if_C2U_REQ_LENGTH , 
    scf_coretile_core_idi_pld_if_C2U_REQ_LPID_1_0 , 
    scf_coretile_core_idi_pld_if_C2U_REQ_NONTEMPORAL , 
    scf_coretile_core_idi_pld_if_C2U_REQ_OPCODE , 
    scf_coretile_core_idi_pld_if_C2U_REQ_OPGROUP , 
    scf_coretile_core_idi_pld_if_C2U_REQ_RMID , 
    scf_coretile_core_idi_pld_if_C2U_REQ_SAI , 
    scf_coretile_core_idi_pld_if_C2U_REQ_SLFSNP , 
    scf_coretile_core_idi_pld_if_C2U_REQ_SPARE , 
    scf_coretile_core_idi_pld_if_C2U_REQ_TOPOLOGY , 
    scf_coretile_core_idi_pld_if_C2U_REQ_VALID , 
    scf_coretile_core_idi_pld_if_C2U_RSP_MONEXIST , 
    scf_coretile_core_idi_pld_if_C2U_RSP_OPCODE , 
    scf_coretile_core_idi_pld_if_C2U_RSP_SPARE , 
    scf_coretile_core_idi_pld_if_C2U_RSP_UQID , 
    scf_coretile_core_idi_pld_if_C2U_RSP_VALID , 
    scf_coretile_core_idi_pld_if_U2C_DATA_CREDIT_RETURN , 
    scf_coretile_core_idi_pld_if_U2C_REQ_CREDIT_RETURN , 
    scf_coretile_core_idi_pld_if_U2C_RSP_CREDIT_RETURN , 
    scf_coretile_core_idi_ras_if_C2U_StickyFatalErr , 
    scf_coretile_core_misc_isig_1 , shift_dr_en , shift_out , 
    strap_bot_sbo_row_id_cms_cha_cms_pld , 
    strap_bot_sbo_row_id_valid_cms_cha_cms_pld , 
    strap_col_neighbor_lt_id_cms_cha_cms_pld , 
    strap_col_neighbor_rt_id_cms_cha_cms_pld , 
    strap_flipped_die_cms_cha_cms_pld , strap_flipped_sector_cms_cha_cms_pld , 
    strap_flipped_tile_cms_cha_cms_pld , strap_iv_ia_col_vec_cms_cha_cms_pld , 
    strap_iv_io_col_vec_cms_cha_cms_pld , 
    strap_left_sbo_col_id_cms_cha_cms_pld , 
    strap_left_sbo_col_id_valid_cms_cha_cms_pld , 
    strap_mirrored_die_cms_cha_cms_pld , 
    strap_mirrored_sector_cms_cha_cms_pld , 
    strap_mirrored_tile_cms_cha_cms_pld , strap_my_col_id_cms_cha_cms_pld , 
    strap_my_row_id_cms_cha_cms_pld , strap_my_sector_col_id_cms_cha_cms_pld , 
    strap_my_sector_row_id_cms_cha_cms_pld , strap_num_cols_cms_cha_cms_pld , 
    strap_num_rows_cms_cha_cms_pld , strap_right_sbo_col_id_cms_cha_cms_pld , 
    strap_right_sbo_col_id_valid_cms_cha_cms_pld , 
    strap_ring_turn_dn_cms_cha_cms_pld , strap_ring_turn_lt_cms_cha_cms_pld , 
    strap_ring_turn_rt_cms_cha_cms_pld , strap_ring_turn_up_cms_cha_cms_pld , 
    strap_row_neighbor_dn_id_cms_cha_cms_pld , 
    strap_row_neighbor_up_id_cms_cha_cms_pld , 
    strap_swizzled_cols_cms_cha_cms_pld , 
    strap_swizzled_rows_cms_cha_cms_pld , 
    strap_top_sbo_row_id_cms_cha_cms_pld , 
    strap_top_sbo_row_id_valid_cms_cha_cms_pld , tck_out , tck_out_1 , 
    tdi_out , test_logic_reset , trstb_out , update_dr_en , uscan_edt_update , 
    uscan_mode , uscan_scanclk , uscan_state , b2idi_iosf_sb_port_MEOM_toft , 
    b2idi_iosf_sb_port_MNPPUT_toft , b2idi_iosf_sb_port_MPAYLOAD_toft , 
    b2idi_iosf_sb_port_MPCPUT_toft , b2idi_iosf_sb_port_SIDE_ISM_AGENT_toft , 
    b2idi_iosf_sb_port_TNPCUP_toft , b2idi_iosf_sb_port_TPCCUP_toft , 
    b2idi_sbr_rpt_pok_rtr , cbox0_odi_fub_ot_rtdo , cbox_dft_usc_sib_so , 
    cbox_dft_usc_uscan_so , cbox_fublet0_LcpDatOut , 
    cbox_llcsf_CmsMeshRepPwrDnOvrdUnnnH , cha_iosf_sb_port_MEOM_toft , 
    cha_iosf_sb_port_MNPPUT_toft , cha_iosf_sb_port_MPARITY_toft , 
    cha_iosf_sb_port_MPAYLOAD_toft , cha_iosf_sb_port_MPCPUT_toft , 
    cha_iosf_sb_port_SIDE_ISM_AGENT_toft , cha_iosf_sb_port_TNPCUP_toft , 
    cha_iosf_sb_port_TPCCUP_toft , cha_sbr_rpt_pok_rtr , 
    cms_iosf_sb_port_MEOM_toft , cms_iosf_sb_port_MNPPUT_toft , 
    cms_iosf_sb_port_MPAYLOAD_toft , cms_iosf_sb_port_MPCPUT_toft , 
    cms_iosf_sb_port_SIDE_ISM_AGENT_toft , cms_iosf_sb_port_TNPCUP_toft , 
    cms_iosf_sb_port_TPCCUP_toft , cms_sbr_rpt_pok_rtr , 
    core_u2c_strap_version , llcdata_WriteData , llcdata_WriteParity , 
    llcdata_WritePoison , llcdatctrl_CritChunk , llcdatctrl_DataGrnt , 
    llcdatctrl_DataRd , llcdatctrl_DataWay , llcdatctrl_DataWayFrc , 
    llcdatctrl_DataWrEn , llcdatctrl_EarlyDataGrnt , 
    scf_coretile_core_b2idi_qactive , scf_coretile_core_cbox_visa_lane_out , 
    scf_coretile_core_cbox_visa_serial_rd_data_out , 
    scf_coretile_core_cha_cms_data_aary_ijtag_so , 
    scf_coretile_core_cha_cms_data_aary_mbist_diag_done , 
    scf_coretile_core_cha_cms_pld_aary_ijtag_so , 
    scf_coretile_core_cha_cms_pld_aary_mbist_diag_done , 
    scf_coretile_core_cha_datap_aary_ijtag_so , 
    scf_coretile_core_cha_datap_aary_mbist_diag_done , 
    scf_coretile_core_cha_pipep_aary_ijtag_so , 
    scf_coretile_core_cha_pipep_aary_mbist_diag_done , 
    scf_coretile_core_cha_pipep_bisr_so_pd , 
    scf_coretile_core_cha_pldp_aary_ijtag_so , 
    scf_coretile_core_cha_pldp_aary_mbist_diag_done , 
    scf_coretile_core_cha_qactive , 
    scf_coretile_core_cms_cha_cms_pld_CmsMeshRepClkGateUnnnH , 
    scf_coretile_core_cms_qactive , 
    scf_coretile_core_idi_data_if_U2C_DATA_DATA , 
    scf_coretile_core_idi_data_if_U2C_DATA_PARITY , 
    scf_coretile_core_idi_data_if_U2C_DATA_POISON , 
    scf_coretile_core_idi_pld_if_C2U_DATA_CREDIT_RETURN , 
    scf_coretile_core_idi_pld_if_C2U_REQ_CREDIT_RETURN , 
    scf_coretile_core_idi_pld_if_C2U_RSP_CREDIT_RETURN , 
    scf_coretile_core_idi_pld_if_U2C_DATA_CHUNKVALID , 
    scf_coretile_core_idi_pld_if_U2C_DATA_CQID_11_0 , 
    scf_coretile_core_idi_pld_if_U2C_DATA_GO_ERR , 
    scf_coretile_core_idi_pld_if_U2C_DATA_PRE , 
    scf_coretile_core_idi_pld_if_U2C_DATA_SPARE , 
    scf_coretile_core_idi_pld_if_U2C_DATA_VALID , 
    scf_coretile_core_idi_pld_if_U2C_REQ_ADDRESS , 
    scf_coretile_core_idi_pld_if_U2C_REQ_ADDRPARITY , 
    scf_coretile_core_idi_pld_if_U2C_REQ_OPCODE , 
    scf_coretile_core_idi_pld_if_U2C_REQ_REQDATA , 
    scf_coretile_core_idi_pld_if_U2C_REQ_SPARE , 
    scf_coretile_core_idi_pld_if_U2C_REQ_VALID , 
    scf_coretile_core_idi_pld_if_U2C_RSP_CQID_11_0 , 
    scf_coretile_core_idi_pld_if_U2C_RSP_OPCODE , 
    scf_coretile_core_idi_pld_if_U2C_RSP_PRE_2_0 , 
    scf_coretile_core_idi_pld_if_U2C_RSP_RSPDATA , 
    scf_coretile_core_idi_pld_if_U2C_RSP_SPARE , 
    scf_coretile_core_idi_pld_if_U2C_RSP_VALID ) ;
input  b2idi_IDIC2UStrap_Hash ;
input  b2idi_IDIC2UStrap_Parity ;
input  cbox_b2idi_visa_all_disable ;
input  cbox_b2idi_visa_custormer_disable ;
input  cbox_dft_usc_fdfx_powergood ;
input  cbox_isolation_control_in ;
input  [3:0] cbox_pwr_mgmt_in ;
input  cbox_sleep_fuse_in ;
input  cbox_visa_all_dis_cha ;
input  cbox_visa_all_disable_chacms ;
input  cbox_visa_customer_dis_cha ;
input  cbox_visa_customer_disable_chacms ;
input  cha_local_block ;
input  cklcpshift ;
input  clk_uclk_adop_clkout_cbox_in ;
input  [4:0] scf_coretile_core_b2idi_dfxact ;
input  [2:0] scf_coretile_core_cbox_visa_serial_cfg_in ;
input  [5:0] scf_coretile_core_cha_asta_dfxact ;
input  [5:0] scf_coretile_core_cms_asta_dfxact_chacms ;
input  scf_coretile_core_ip_safe_mode ;
input  [1:0] strap_cms_port_used_cms_cha_cms_pld ;
output CmsMeshRepPwrDnOvrdUnnnH ;
output CmsMeshRepPwrDnOvrdUnnnH_hring ;
output cklcpshift_cbox_out ;
output clk_uclk_adop_miscp_sc_clkout ;
output [12:0] scf_coretile_core_cbadhocs_fsta_trigev_cha ;
output [11:0] scf_coretile_core_cms_fsta_trigev_chacms ;
output [4:0] scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP ;
input  cbox0_odi_fub_ov_in_IDVCAPTURE ;
input  cbox0_odi_fub_ov_in_IDVEVENTOUT ;
input  cbox0_odi_fub_ov_in_IDVFREQA ;
input  cbox0_odi_fub_ov_in_IDVFREQB ;
input  cbox0_odi_fub_ov_in_IDVSHIFT ;
input  cbox0_odi_fub_ov_in_IDVTCLK ;
input  cbox0_odi_fub_ov_in_IDVTCTRL ;
input  cbox0_odi_fub_ov_in_IDVTD ;
input  cbox0_odi_fub_ov_in_IDVTRES ;
input  cbox0_odi_fub_ov_in_IDVUPDATE ;
output cha_iov_fub_out0_idv_out_IDVCAPTURE ;
output cha_iov_fub_out0_idv_out_IDVEVENTOUT ;
output cha_iov_fub_out0_idv_out_IDVFREQA ;
output cha_iov_fub_out0_idv_out_IDVFREQB ;
output cha_iov_fub_out0_idv_out_IDVSHIFT ;
output cha_iov_fub_out0_idv_out_IDVTCLK ;
output cha_iov_fub_out0_idv_out_IDVTCTRL ;
output cha_iov_fub_out0_idv_out_IDVTD ;
output cha_iov_fub_out0_idv_out_IDVTRES ;
output cha_iov_fub_out0_idv_out_IDVUPDATE ;
input  cha_llcras_LocalFatal ;
output cha_llcras_EWBFlow ;
output cha_llcras_IgnoreErrors ;
input  [21:0] cha_llctag_CV ;
input  [11:0] cha_llctag_Hit ;
input  [2:0] cha_llctag_HitState ;
input  [23:0] cha_llctag_LRU ;
input  [11:0] cha_llctag_MaskHit ;
input  [11:0] cha_llctag_OccupiedWays ;
input  [11:0] cha_llctag_TwoLMBits ;
input  [11:0] cha_llctag_TwoLMHit ;
input  [33:0] cha_llctag_VicTag ;
output [45:0] cha_llctag_Address ;
output cha_llctag_EarlyGrnt ;
output cha_llctag_FuncClkEn ;
output cha_llctag_Grnt ;
output [10:0] cha_llctag_HitMask ;
output cha_llctag_LRUWriteEn ;
output cha_llctag_StateCVWriteEn ;
output cha_llctag_TagRead ;
output cha_llctag_TagWayFrc ;
output cha_llctag_TagWrEn ;
output [23:0] cha_llctag_TwoLMMask ;
output cha_llctag_TwoLMWriteEn ;
output [11:0] cha_llctag_Way ;
output [21:0] cha_llctag_WriteCV ;
output [23:0] cha_llctag_WriteLRU ;
output [2:0] cha_llctag_WriteState ;
output [11:0] cha_llctag_WriteTwoLM ;
input  [2:0] cha_rsftag_CV ;
input  [3:0] cha_rsftag_Hit ;
input  cha_rsftag_HitState ;
input  [3:0] cha_rsftag_MaskHit ;
input  [3:0] cha_rsftag_OccupiedWays ;
input  [3:0] cha_rsftag_TwoLMHit ;
input  [33:0] cha_rsftag_VicTag ;
output [45:0] cha_rsftag_Address ;
output cha_rsftag_EarlyGrnt ;
output cha_rsftag_FuncClkEn ;
output cha_rsftag_Grnt ;
output [10:0] cha_rsftag_HitMask ;
output cha_rsftag_StateCVWriteEn ;
output cha_rsftag_TagRead ;
output cha_rsftag_TagWayFrc ;
output cha_rsftag_TagWrEn ;
output [23:0] cha_rsftag_TwoLMMask ;
output [3:0] cha_rsftag_Way ;
output [2:0] cha_rsftag_WriteCV ;
output cha_rsftag_WriteState ;
input  [20:0] cha_sftag_CV ;
input  [27:0] cha_sftag_Hit ;
input  [1:0] cha_sftag_HitState ;
input  [55:0] cha_sftag_LRU ;
input  [27:0] cha_sftag_MaskHit ;
input  [27:0] cha_sftag_OccupiedWays ;
input  [27:0] cha_sftag_TwoLMBits ;
input  [27:0] cha_sftag_TwoLMHit ;
input  [33:0] cha_sftag_VicTag ;
output [45:0] cha_sftag_Address ;
output cha_sftag_EarlyGrnt ;
output cha_sftag_FuncClkEn ;
output cha_sftag_Grnt ;
output [10:0] cha_sftag_HitMask ;
output cha_sftag_LRUWriteEn ;
output cha_sftag_StateCVWriteEn ;
output cha_sftag_TagRead ;
output cha_sftag_TagWayFrc ;
output cha_sftag_TagWrEn ;
output [23:0] cha_sftag_TwoLMMask ;
output cha_sftag_TwoLMWriteEn ;
output [27:0] cha_sftag_Way ;
output [20:0] cha_sftag_WriteCV ;
output [55:0] cha_sftag_WriteLRU ;
output [1:0] cha_sftag_WriteState ;
output [27:0] cha_sftag_WriteTwoLM ;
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
input  vring_down_in_data_bl_data_beparity ;
input  [31:0] vring_down_in_data_bl_data_byte_en ;
input  [255:0] vring_down_in_data_bl_data_data ;
input  [3:0] vring_down_in_data_bl_data_parity ;
input  vring_down_in_data_bl_data_poison ;
input  vring_down_in_pyld_QoS_rsvd_1 ;
input  vring_down_in_pyld_QoS_rsvd_2 ;
input  [45:0] vring_down_in_pyld_ad_addr ;
input  [1:0] vring_down_in_pyld_ad_dest_QoS ;
input  vring_down_in_pyld_ad_dest_always_sink ;
input  vring_down_in_pyld_ad_dest_cdt_rtn_port ;
input  [3:0] vring_down_in_pyld_ad_dest_cdt_rtn_row_id ;
input  vring_down_in_pyld_ad_dest_destport ;
input  vring_down_in_pyld_ad_dest_dst_bounce ;
input  [3:0] vring_down_in_pyld_ad_dest_dst_col_id ;
input  [3:0] vring_down_in_pyld_ad_dest_dst_row_id ;
input  vring_down_in_pyld_ad_dest_for_me ;
input  vring_down_in_pyld_ad_dest_hdir ;
input  vring_down_in_pyld_ad_dest_hpol ;
input  [7:0] vring_down_in_pyld_ad_dest_log_dst_id ;
input  vring_down_in_pyld_ad_dest_mesh_shared_vs_ded ;
input  [3:0] vring_down_in_pyld_ad_dest_msg_class ;
input  vring_down_in_pyld_ad_dest_reserve ;
input  vring_down_in_pyld_ad_dest_tgr_bounce ;
input  vring_down_in_pyld_ad_dest_valid ;
input  vring_down_in_pyld_ad_fairness_throttle ;
input  [77:0] vring_down_in_pyld_ad_hdr ;
input  vring_down_in_pyld_ads_anti_dead_s ;
input  vring_down_in_pyld_ak_dest_always_sink ;
input  vring_down_in_pyld_ak_dest_cdt_rtn_port ;
input  [3:0] vring_down_in_pyld_ak_dest_cdt_rtn_row_id ;
input  vring_down_in_pyld_ak_dest_destport ;
input  vring_down_in_pyld_ak_dest_dst_bounce ;
input  [3:0] vring_down_in_pyld_ak_dest_dst_col_id ;
input  [3:0] vring_down_in_pyld_ak_dest_dst_row_id ;
input  vring_down_in_pyld_ak_dest_for_me ;
input  vring_down_in_pyld_ak_dest_hdir ;
input  vring_down_in_pyld_ak_dest_hpol ;
input  vring_down_in_pyld_ak_dest_is_go_msg ;
input  [7:0] vring_down_in_pyld_ak_dest_log_dst_id ;
input  vring_down_in_pyld_ak_dest_mesh_shared_vs_ded ;
input  [2:0] vring_down_in_pyld_ak_dest_msg_class ;
input  vring_down_in_pyld_ak_dest_reserve ;
input  vring_down_in_pyld_ak_dest_valid ;
input  [53:0] vring_down_in_pyld_ak_hdr ;
input  [3:0] vring_down_in_pyld_akc_dest_dst_row_id ;
input  vring_down_in_pyld_akc_dest_for_me ;
input  vring_down_in_pyld_akc_dest_reserve ;
input  [3:0] vring_down_in_pyld_akc_dest_src_row_id ;
input  vring_down_in_pyld_akc_dest_srcport_ad ;
input  vring_down_in_pyld_akc_dest_srcport_ak ;
input  vring_down_in_pyld_akc_dest_srcport_bl ;
input  vring_down_in_pyld_akc_dest_valid ;
input  [18:0] vring_down_in_pyld_akc_hdr ;
input  [22:0] vring_down_in_pyld_bl_addr ;
input  [1:0] vring_down_in_pyld_bl_dest_QoS ;
input  vring_down_in_pyld_bl_dest_always_sink ;
input  vring_down_in_pyld_bl_dest_cdt_rtn_port ;
input  [3:0] vring_down_in_pyld_bl_dest_cdt_rtn_row_id ;
input  vring_down_in_pyld_bl_dest_destport ;
input  vring_down_in_pyld_bl_dest_dst_bounce ;
input  [3:0] vring_down_in_pyld_bl_dest_dst_col_id ;
input  [3:0] vring_down_in_pyld_bl_dest_dst_row_id ;
input  vring_down_in_pyld_bl_dest_eop ;
input  vring_down_in_pyld_bl_dest_for_me ;
input  vring_down_in_pyld_bl_dest_hdir ;
input  vring_down_in_pyld_bl_dest_hpol ;
input  [7:0] vring_down_in_pyld_bl_dest_log_dst_id ;
input  vring_down_in_pyld_bl_dest_mesh_shared_vs_ded ;
input  [3:0] vring_down_in_pyld_bl_dest_msg_class ;
input  vring_down_in_pyld_bl_dest_reserve ;
input  vring_down_in_pyld_bl_dest_single_pump ;
input  vring_down_in_pyld_bl_dest_tgr_bounce ;
input  vring_down_in_pyld_bl_dest_valid ;
input  vring_down_in_pyld_bl_fairness_throttle ;
input  [56:0] vring_down_in_pyld_bl_hdr ;
input  vring_down_in_pyld_cr_distress ;
input  vring_down_in_pyld_cxl_distress ;
input  vring_down_in_pyld_ddr_distress ;
input  [2:0] vring_down_in_pyld_ded_cr_dest_non_ta_local ;
input  [2:0] vring_down_in_pyld_ded_cr_dest_non_ta_sbo_bot ;
input  [2:0] vring_down_in_pyld_ded_cr_dest_non_ta_sbo_top ;
input  vring_down_in_pyld_dpt_throttle ;
input  vring_down_in_pyld_global_fatal ;
input  vring_down_in_pyld_global_scf_active ;
input  vring_down_in_pyld_global_viral ;
input  [22:0] vring_down_in_pyld_iv_addr ;
input  [37:0] vring_down_in_pyld_iv_dest ;
input  vring_down_in_pyld_sbo_fatal ;
input  vring_down_in_pyld_sbo_scf_active ;
input  vring_down_in_pyld_thr_distress ;
input  vring_down_in_pyld_upi_distress ;
output vring_down_out_data_bl_data_beparity ;
output [31:0] vring_down_out_data_bl_data_byte_en ;
output [255:0] vring_down_out_data_bl_data_data ;
output [3:0] vring_down_out_data_bl_data_parity ;
output vring_down_out_data_bl_data_poison ;
output vring_down_out_pyld_QoS_rsvd_1 ;
output vring_down_out_pyld_QoS_rsvd_2 ;
output [45:0] vring_down_out_pyld_ad_addr ;
output [1:0] vring_down_out_pyld_ad_dest_QoS ;
output vring_down_out_pyld_ad_dest_always_sink ;
output vring_down_out_pyld_ad_dest_cdt_rtn_port ;
output [3:0] vring_down_out_pyld_ad_dest_cdt_rtn_row_id ;
output vring_down_out_pyld_ad_dest_destport ;
output vring_down_out_pyld_ad_dest_dst_bounce ;
output [3:0] vring_down_out_pyld_ad_dest_dst_col_id ;
output [3:0] vring_down_out_pyld_ad_dest_dst_row_id ;
output vring_down_out_pyld_ad_dest_for_me ;
output vring_down_out_pyld_ad_dest_hdir ;
output vring_down_out_pyld_ad_dest_hpol ;
output [7:0] vring_down_out_pyld_ad_dest_log_dst_id ;
output vring_down_out_pyld_ad_dest_mesh_shared_vs_ded ;
output [3:0] vring_down_out_pyld_ad_dest_msg_class ;
output vring_down_out_pyld_ad_dest_reserve ;
output vring_down_out_pyld_ad_dest_tgr_bounce ;
output vring_down_out_pyld_ad_dest_valid ;
output vring_down_out_pyld_ad_fairness_throttle ;
output [77:0] vring_down_out_pyld_ad_hdr ;
output vring_down_out_pyld_ads_anti_dead_s ;
output vring_down_out_pyld_ak_dest_always_sink ;
output vring_down_out_pyld_ak_dest_cdt_rtn_port ;
output [3:0] vring_down_out_pyld_ak_dest_cdt_rtn_row_id ;
output vring_down_out_pyld_ak_dest_destport ;
output vring_down_out_pyld_ak_dest_dst_bounce ;
output [3:0] vring_down_out_pyld_ak_dest_dst_col_id ;
output [3:0] vring_down_out_pyld_ak_dest_dst_row_id ;
output vring_down_out_pyld_ak_dest_for_me ;
output vring_down_out_pyld_ak_dest_hdir ;
output vring_down_out_pyld_ak_dest_hpol ;
output vring_down_out_pyld_ak_dest_is_go_msg ;
output [7:0] vring_down_out_pyld_ak_dest_log_dst_id ;
output vring_down_out_pyld_ak_dest_mesh_shared_vs_ded ;
output [2:0] vring_down_out_pyld_ak_dest_msg_class ;
output vring_down_out_pyld_ak_dest_reserve ;
output vring_down_out_pyld_ak_dest_valid ;
output [53:0] vring_down_out_pyld_ak_hdr ;
output [3:0] vring_down_out_pyld_akc_dest_dst_row_id ;
output vring_down_out_pyld_akc_dest_for_me ;
output vring_down_out_pyld_akc_dest_reserve ;
output [3:0] vring_down_out_pyld_akc_dest_src_row_id ;
output vring_down_out_pyld_akc_dest_srcport_ad ;
output vring_down_out_pyld_akc_dest_srcport_ak ;
output vring_down_out_pyld_akc_dest_srcport_bl ;
output vring_down_out_pyld_akc_dest_valid ;
output [18:0] vring_down_out_pyld_akc_hdr ;
output [22:0] vring_down_out_pyld_bl_addr ;
output [1:0] vring_down_out_pyld_bl_dest_QoS ;
output vring_down_out_pyld_bl_dest_always_sink ;
output vring_down_out_pyld_bl_dest_cdt_rtn_port ;
output [3:0] vring_down_out_pyld_bl_dest_cdt_rtn_row_id ;
output vring_down_out_pyld_bl_dest_destport ;
output vring_down_out_pyld_bl_dest_dst_bounce ;
output [3:0] vring_down_out_pyld_bl_dest_dst_col_id ;
output [3:0] vring_down_out_pyld_bl_dest_dst_row_id ;
output vring_down_out_pyld_bl_dest_eop ;
output vring_down_out_pyld_bl_dest_for_me ;
output vring_down_out_pyld_bl_dest_hdir ;
output vring_down_out_pyld_bl_dest_hpol ;
output [7:0] vring_down_out_pyld_bl_dest_log_dst_id ;
output vring_down_out_pyld_bl_dest_mesh_shared_vs_ded ;
output [3:0] vring_down_out_pyld_bl_dest_msg_class ;
output vring_down_out_pyld_bl_dest_reserve ;
output vring_down_out_pyld_bl_dest_single_pump ;
output vring_down_out_pyld_bl_dest_tgr_bounce ;
output vring_down_out_pyld_bl_dest_valid ;
output vring_down_out_pyld_bl_fairness_throttle ;
output [56:0] vring_down_out_pyld_bl_hdr ;
output vring_down_out_pyld_cr_distress ;
output vring_down_out_pyld_cxl_distress ;
output vring_down_out_pyld_ddr_distress ;
output [2:0] vring_down_out_pyld_ded_cr_dest_non_ta_local ;
output [2:0] vring_down_out_pyld_ded_cr_dest_non_ta_sbo_bot ;
output [2:0] vring_down_out_pyld_ded_cr_dest_non_ta_sbo_top ;
output vring_down_out_pyld_dpt_throttle ;
output vring_down_out_pyld_global_fatal ;
output vring_down_out_pyld_global_scf_active ;
output vring_down_out_pyld_global_viral ;
output [22:0] vring_down_out_pyld_iv_addr ;
output [37:0] vring_down_out_pyld_iv_dest ;
output vring_down_out_pyld_sbo_fatal ;
output vring_down_out_pyld_sbo_scf_active ;
output vring_down_out_pyld_thr_distress ;
output vring_down_out_pyld_upi_distress ;
input  vring_up_in_data_bl_data_beparity ;
input  [31:0] vring_up_in_data_bl_data_byte_en ;
input  [255:0] vring_up_in_data_bl_data_data ;
input  [3:0] vring_up_in_data_bl_data_parity ;
input  vring_up_in_data_bl_data_poison ;
input  vring_up_in_pyld_QoS_rsvd_1 ;
input  vring_up_in_pyld_QoS_rsvd_2 ;
input  [45:0] vring_up_in_pyld_ad_addr ;
input  [1:0] vring_up_in_pyld_ad_dest_QoS ;
input  vring_up_in_pyld_ad_dest_always_sink ;
input  vring_up_in_pyld_ad_dest_cdt_rtn_port ;
input  [3:0] vring_up_in_pyld_ad_dest_cdt_rtn_row_id ;
input  vring_up_in_pyld_ad_dest_destport ;
input  vring_up_in_pyld_ad_dest_dst_bounce ;
input  [3:0] vring_up_in_pyld_ad_dest_dst_col_id ;
input  [3:0] vring_up_in_pyld_ad_dest_dst_row_id ;
input  vring_up_in_pyld_ad_dest_for_me ;
input  vring_up_in_pyld_ad_dest_hdir ;
input  vring_up_in_pyld_ad_dest_hpol ;
input  [7:0] vring_up_in_pyld_ad_dest_log_dst_id ;
input  vring_up_in_pyld_ad_dest_mesh_shared_vs_ded ;
input  [3:0] vring_up_in_pyld_ad_dest_msg_class ;
input  vring_up_in_pyld_ad_dest_reserve ;
input  vring_up_in_pyld_ad_dest_tgr_bounce ;
input  vring_up_in_pyld_ad_dest_valid ;
input  vring_up_in_pyld_ad_fairness_throttle ;
input  [77:0] vring_up_in_pyld_ad_hdr ;
input  vring_up_in_pyld_ads_anti_dead_s ;
input  vring_up_in_pyld_ak_dest_always_sink ;
input  vring_up_in_pyld_ak_dest_cdt_rtn_port ;
input  [3:0] vring_up_in_pyld_ak_dest_cdt_rtn_row_id ;
input  vring_up_in_pyld_ak_dest_destport ;
input  vring_up_in_pyld_ak_dest_dst_bounce ;
input  [3:0] vring_up_in_pyld_ak_dest_dst_col_id ;
input  [3:0] vring_up_in_pyld_ak_dest_dst_row_id ;
input  vring_up_in_pyld_ak_dest_for_me ;
input  vring_up_in_pyld_ak_dest_hdir ;
input  vring_up_in_pyld_ak_dest_hpol ;
input  vring_up_in_pyld_ak_dest_is_go_msg ;
input  [7:0] vring_up_in_pyld_ak_dest_log_dst_id ;
input  vring_up_in_pyld_ak_dest_mesh_shared_vs_ded ;
input  [2:0] vring_up_in_pyld_ak_dest_msg_class ;
input  vring_up_in_pyld_ak_dest_reserve ;
input  vring_up_in_pyld_ak_dest_valid ;
input  [53:0] vring_up_in_pyld_ak_hdr ;
input  [3:0] vring_up_in_pyld_akc_dest_dst_row_id ;
input  vring_up_in_pyld_akc_dest_for_me ;
input  vring_up_in_pyld_akc_dest_reserve ;
input  [3:0] vring_up_in_pyld_akc_dest_src_row_id ;
input  vring_up_in_pyld_akc_dest_srcport_ad ;
input  vring_up_in_pyld_akc_dest_srcport_ak ;
input  vring_up_in_pyld_akc_dest_srcport_bl ;
input  vring_up_in_pyld_akc_dest_valid ;
input  [18:0] vring_up_in_pyld_akc_hdr ;
input  [22:0] vring_up_in_pyld_bl_addr ;
input  [1:0] vring_up_in_pyld_bl_dest_QoS ;
input  vring_up_in_pyld_bl_dest_always_sink ;
input  vring_up_in_pyld_bl_dest_cdt_rtn_port ;
input  [3:0] vring_up_in_pyld_bl_dest_cdt_rtn_row_id ;
input  vring_up_in_pyld_bl_dest_destport ;
input  vring_up_in_pyld_bl_dest_dst_bounce ;
input  [3:0] vring_up_in_pyld_bl_dest_dst_col_id ;
input  [3:0] vring_up_in_pyld_bl_dest_dst_row_id ;
input  vring_up_in_pyld_bl_dest_eop ;
input  vring_up_in_pyld_bl_dest_for_me ;
input  vring_up_in_pyld_bl_dest_hdir ;
input  vring_up_in_pyld_bl_dest_hpol ;
input  [7:0] vring_up_in_pyld_bl_dest_log_dst_id ;
input  vring_up_in_pyld_bl_dest_mesh_shared_vs_ded ;
input  [3:0] vring_up_in_pyld_bl_dest_msg_class ;
input  vring_up_in_pyld_bl_dest_reserve ;
input  vring_up_in_pyld_bl_dest_single_pump ;
input  vring_up_in_pyld_bl_dest_tgr_bounce ;
input  vring_up_in_pyld_bl_dest_valid ;
input  vring_up_in_pyld_bl_fairness_throttle ;
input  [56:0] vring_up_in_pyld_bl_hdr ;
input  vring_up_in_pyld_cr_distress ;
input  vring_up_in_pyld_cxl_distress ;
input  vring_up_in_pyld_ddr_distress ;
input  [2:0] vring_up_in_pyld_ded_cr_dest_non_ta_local ;
input  [2:0] vring_up_in_pyld_ded_cr_dest_non_ta_sbo_bot ;
input  [2:0] vring_up_in_pyld_ded_cr_dest_non_ta_sbo_top ;
input  vring_up_in_pyld_dpt_throttle ;
input  vring_up_in_pyld_global_fatal ;
input  vring_up_in_pyld_global_scf_active ;
input  vring_up_in_pyld_global_viral ;
input  [22:0] vring_up_in_pyld_iv_addr ;
input  [37:0] vring_up_in_pyld_iv_dest ;
input  vring_up_in_pyld_sbo_fatal ;
input  vring_up_in_pyld_sbo_scf_active ;
input  vring_up_in_pyld_thr_distress ;
input  vring_up_in_pyld_upi_distress ;
output vring_up_out_data_bl_data_beparity ;
output [31:0] vring_up_out_data_bl_data_byte_en ;
output [255:0] vring_up_out_data_bl_data_data ;
output [3:0] vring_up_out_data_bl_data_parity ;
output vring_up_out_data_bl_data_poison ;
output vring_up_out_pyld_QoS_rsvd_1 ;
output vring_up_out_pyld_QoS_rsvd_2 ;
output [45:0] vring_up_out_pyld_ad_addr ;
output [1:0] vring_up_out_pyld_ad_dest_QoS ;
output vring_up_out_pyld_ad_dest_always_sink ;
output vring_up_out_pyld_ad_dest_cdt_rtn_port ;
output [3:0] vring_up_out_pyld_ad_dest_cdt_rtn_row_id ;
output vring_up_out_pyld_ad_dest_destport ;
output vring_up_out_pyld_ad_dest_dst_bounce ;
output [3:0] vring_up_out_pyld_ad_dest_dst_col_id ;
output [3:0] vring_up_out_pyld_ad_dest_dst_row_id ;
output vring_up_out_pyld_ad_dest_for_me ;
output vring_up_out_pyld_ad_dest_hdir ;
output vring_up_out_pyld_ad_dest_hpol ;
output [7:0] vring_up_out_pyld_ad_dest_log_dst_id ;
output vring_up_out_pyld_ad_dest_mesh_shared_vs_ded ;
output [3:0] vring_up_out_pyld_ad_dest_msg_class ;
output vring_up_out_pyld_ad_dest_reserve ;
output vring_up_out_pyld_ad_dest_tgr_bounce ;
output vring_up_out_pyld_ad_dest_valid ;
output vring_up_out_pyld_ad_fairness_throttle ;
output [77:0] vring_up_out_pyld_ad_hdr ;
output vring_up_out_pyld_ads_anti_dead_s ;
output vring_up_out_pyld_ak_dest_always_sink ;
output vring_up_out_pyld_ak_dest_cdt_rtn_port ;
output [3:0] vring_up_out_pyld_ak_dest_cdt_rtn_row_id ;
output vring_up_out_pyld_ak_dest_destport ;
output vring_up_out_pyld_ak_dest_dst_bounce ;
output [3:0] vring_up_out_pyld_ak_dest_dst_col_id ;
output [3:0] vring_up_out_pyld_ak_dest_dst_row_id ;
output vring_up_out_pyld_ak_dest_for_me ;
output vring_up_out_pyld_ak_dest_hdir ;
output vring_up_out_pyld_ak_dest_hpol ;
output vring_up_out_pyld_ak_dest_is_go_msg ;
output [7:0] vring_up_out_pyld_ak_dest_log_dst_id ;
output vring_up_out_pyld_ak_dest_mesh_shared_vs_ded ;
output [2:0] vring_up_out_pyld_ak_dest_msg_class ;
output vring_up_out_pyld_ak_dest_reserve ;
output vring_up_out_pyld_ak_dest_valid ;
output [53:0] vring_up_out_pyld_ak_hdr ;
output [3:0] vring_up_out_pyld_akc_dest_dst_row_id ;
output vring_up_out_pyld_akc_dest_for_me ;
output vring_up_out_pyld_akc_dest_reserve ;
output [3:0] vring_up_out_pyld_akc_dest_src_row_id ;
output vring_up_out_pyld_akc_dest_srcport_ad ;
output vring_up_out_pyld_akc_dest_srcport_ak ;
output vring_up_out_pyld_akc_dest_srcport_bl ;
output vring_up_out_pyld_akc_dest_valid ;
output [18:0] vring_up_out_pyld_akc_hdr ;
output [22:0] vring_up_out_pyld_bl_addr ;
output [1:0] vring_up_out_pyld_bl_dest_QoS ;
output vring_up_out_pyld_bl_dest_always_sink ;
output vring_up_out_pyld_bl_dest_cdt_rtn_port ;
output [3:0] vring_up_out_pyld_bl_dest_cdt_rtn_row_id ;
output vring_up_out_pyld_bl_dest_destport ;
output vring_up_out_pyld_bl_dest_dst_bounce ;
output [3:0] vring_up_out_pyld_bl_dest_dst_col_id ;
output [3:0] vring_up_out_pyld_bl_dest_dst_row_id ;
output vring_up_out_pyld_bl_dest_eop ;
output vring_up_out_pyld_bl_dest_for_me ;
output vring_up_out_pyld_bl_dest_hdir ;
output vring_up_out_pyld_bl_dest_hpol ;
output [7:0] vring_up_out_pyld_bl_dest_log_dst_id ;
output vring_up_out_pyld_bl_dest_mesh_shared_vs_ded ;
output [3:0] vring_up_out_pyld_bl_dest_msg_class ;
output vring_up_out_pyld_bl_dest_reserve ;
output vring_up_out_pyld_bl_dest_single_pump ;
output vring_up_out_pyld_bl_dest_tgr_bounce ;
output vring_up_out_pyld_bl_dest_valid ;
output vring_up_out_pyld_bl_fairness_throttle ;
output [56:0] vring_up_out_pyld_bl_hdr ;
output vring_up_out_pyld_cr_distress ;
output vring_up_out_pyld_cxl_distress ;
output vring_up_out_pyld_ddr_distress ;
output [2:0] vring_up_out_pyld_ded_cr_dest_non_ta_local ;
output [2:0] vring_up_out_pyld_ded_cr_dest_non_ta_sbo_bot ;
output [2:0] vring_up_out_pyld_ded_cr_dest_non_ta_sbo_top ;
output vring_up_out_pyld_dpt_throttle ;
output vring_up_out_pyld_global_fatal ;
output vring_up_out_pyld_global_scf_active ;
output vring_up_out_pyld_global_viral ;
output [22:0] vring_up_out_pyld_iv_addr ;
output [37:0] vring_up_out_pyld_iv_dest ;
output vring_up_out_pyld_sbo_fatal ;
output vring_up_out_pyld_sbo_scf_active ;
output vring_up_out_pyld_thr_distress ;
output vring_up_out_pyld_upi_distress ;
input  [4:0] Strap_mca_bank_id_cbutils ;
input  [7:0] Strap_mca_bank_index_cbutils ;
input  b2idi_IDIC2UStrap_DataHdrSep ;
input  b2idi_sbr_rpt_mnpcup_rtr ;
input  b2idi_sbr_rpt_mpccup_rtr ;
input  [2:0] b2idi_sbr_rpt_side_ism_fabric_rtr ;
input  b2idi_sbr_rpt_teom_rtr ;
input  b2idi_sbr_rpt_tnpput_rtr ;
input  [15:0] b2idi_sbr_rpt_tpayload_rtr ;
input  b2idi_sbr_rpt_tpcput_rtr ;
input  capture_dr_en ;
input  capture_out ;
input  cbox0_iov_odi_ubp_repeaters_ubp_in ;
input  cbox_dft_usc_sib_sel ;
input  cbox_dft_usc_sib_si ;
input  cbox_dft_usc_sib_update ;
input  [26:0] cbox_dft_usc_uscan_si ;
input  [15:0] cha_cms_strap_dest_port_id ;
input  [15:0] cha_iosf_portid_strap ;
input  cha_lcp_buf_in_LcpDatIn ;
input  cha_sbr_rpt_mnpcup_rtr ;
input  cha_sbr_rpt_mpccup_rtr ;
input  [2:0] cha_sbr_rpt_side_ism_fabric_rtr ;
input  cha_sbr_rpt_teom_rtr ;
input  cha_sbr_rpt_tnpput_rtr ;
input  cha_sbr_rpt_tparity_rtr ;
input  [7:0] cha_sbr_rpt_tpayload_rtr ;
input  cha_sbr_rpt_tpcput_rtr ;
input  [7:0] cha_strap_rev_id ;
input  clk_uclk_gnr_or_cbox_in1 ;
input  clk_uqclk_gnr_pdop_divrst_cbox_init ;
input  [15:0] cms_iosf_portid_strap ;
input  cms_sbr_rpt_mnpcup_rtr ;
input  cms_sbr_rpt_mpccup_rtr ;
input  [2:0] cms_sbr_rpt_side_ism_fabric_rtr ;
input  cms_sbr_rpt_teom_rtr ;
input  cms_sbr_rpt_tnpput_rtr ;
input  [7:0] cms_sbr_rpt_tpayload_rtr ;
input  cms_sbr_rpt_tpcput_rtr ;
input  [4:0] core_c2u_strap_version ;
input  [15:0] gpsb_sbep_strap_mca_destid ;
input  [15:0] gpsb_sbep_strap_pmon_destid ;
input  [255:0] llcdata_Data ;
input  [3:0] llcdata_Parity ;
input  llcdata_Poison ;
input  [4:0] mca_bank_id_coretile_cms_pld ;
input  [7:0] mca_bank_index_coretile_cms_pld ;
input  pmu_freeze_in ;
input  scf_coretile_core_Strap_idi_ena_go_err_on_wb_cbpipes ;
input  scf_coretile_core_Strap_idi_ena_spec_snoop_cbpipes ;
input  scf_coretile_core_b2idi_config_done ;
input  scf_coretile_core_b2idi_fpgpok ;
input  scf_coretile_core_bisr_clk_pd_vinf ;
input  scf_coretile_core_bisr_reset_pd_vinf ;
input  scf_coretile_core_bisr_shift_en_pd_vinf ;
input  scf_coretile_core_cbox_pipep_repeater_wrap_clock_gater_en ;
input  scf_coretile_core_cha_cms_data_bisr_si_pd ;
input  scf_coretile_core_cha_cms_data_fary_ijtag_select ;
input  scf_coretile_core_cha_cms_pld_fary_ijtag_select ;
input  scf_coretile_core_cha_config_done ;
input  scf_coretile_core_cha_datap_fary_ijtag_select ;
input  scf_coretile_core_cha_fpgpok ;
input  scf_coretile_core_cha_ip_prim_rst_b ;
input  scf_coretile_core_cha_ip_pwrgood_rst_b ;
input  scf_coretile_core_cha_ism_iosf_jtag_JTA_CLKGATE_OVRD ;
input  scf_coretile_core_cha_ism_iosf_jtag_JTA_FORCE_CLKREQ ;
input  scf_coretile_core_cha_ism_iosf_jtag_JTA_FORCE_CREDITREQ ;
input  scf_coretile_core_cha_ism_iosf_jtag_JTA_FORCE_IDLE ;
input  scf_coretile_core_cha_ism_iosf_jtag_JTA_FORCE_NOTIDLE ;
input  scf_coretile_core_cha_pipep_fary_ijtag_select ;
input  scf_coretile_core_cha_pldp_fary_ijtag_select ;
input  scf_coretile_core_cha_strap_hotplugen_cbadhocs ;
input  scf_coretile_core_cha_strap_scalability_cbadhocs ;
input  scf_coretile_core_cha_strap_txt_plt_enabled_cbadhocs ;
input  [1:0] scf_coretile_core_cha_strap_wayness_cbadhocs ;
input  scf_coretile_core_cms_config_done ;
input  scf_coretile_core_cms_fpgpok ;
input  scf_coretile_core_cmsidi_ip_prim_rst_b ;
input  scf_coretile_core_cmsidi_ip_pwrgood_rst_b ;
input  [31:0] scf_coretile_core_idi_data_if_C2U_DATA_BYTE_ENABLE ;
input  scf_coretile_core_idi_data_if_C2U_DATA_BYTE_ENABLE_PARITY ;
input  [255:0] scf_coretile_core_idi_data_if_C2U_DATA_DATA ;
input  [3:0] scf_coretile_core_idi_data_if_C2U_DATA_PARITY ;
input  scf_coretile_core_idi_data_if_C2U_DATA_POISON ;
input  scf_coretile_core_idi_if_C2U_DATA_VALID ;
input  scf_coretile_core_idi_pld_if_C2U_DATA_BOGUS ;
input  [3:0] scf_coretile_core_idi_pld_if_C2U_DATA_CHUNKVALID ;
input  scf_coretile_core_idi_pld_if_C2U_DATA_FULL_LINE ;
input  [1:0] scf_coretile_core_idi_pld_if_C2U_DATA_SPARE ;
input  [12:0] scf_coretile_core_idi_pld_if_C2U_DATA_UQID ;
input  [51:0] scf_coretile_core_idi_pld_if_C2U_REQ_ADDRESS ;
input  scf_coretile_core_idi_pld_if_C2U_REQ_ADDRPARITY ;
input  scf_coretile_core_idi_pld_if_C2U_REQ_CACHELOCALLY ;
input  [4:0] scf_coretile_core_idi_pld_if_C2U_REQ_CLOS ;
input  [11:0] scf_coretile_core_idi_pld_if_C2U_REQ_CQID_11_0 ;
input  [6:0] scf_coretile_core_idi_pld_if_C2U_REQ_HASH ;
input  [5:0] scf_coretile_core_idi_pld_if_C2U_REQ_LENGTH ;
input  [1:0] scf_coretile_core_idi_pld_if_C2U_REQ_LPID_1_0 ;
input  [1:0] scf_coretile_core_idi_pld_if_C2U_REQ_NONTEMPORAL ;
input  [5:0] scf_coretile_core_idi_pld_if_C2U_REQ_OPCODE ;
input  [1:0] scf_coretile_core_idi_pld_if_C2U_REQ_OPGROUP ;
input  [9:0] scf_coretile_core_idi_pld_if_C2U_REQ_RMID ;
input  [7:0] scf_coretile_core_idi_pld_if_C2U_REQ_SAI ;
input  scf_coretile_core_idi_pld_if_C2U_REQ_SLFSNP ;
input  [7:0] scf_coretile_core_idi_pld_if_C2U_REQ_SPARE ;
input  [3:0] scf_coretile_core_idi_pld_if_C2U_REQ_TOPOLOGY ;
input  scf_coretile_core_idi_pld_if_C2U_REQ_VALID ;
input  scf_coretile_core_idi_pld_if_C2U_RSP_MONEXIST ;
input  [4:0] scf_coretile_core_idi_pld_if_C2U_RSP_OPCODE ;
input  [1:0] scf_coretile_core_idi_pld_if_C2U_RSP_SPARE ;
input  [12:0] scf_coretile_core_idi_pld_if_C2U_RSP_UQID ;
input  scf_coretile_core_idi_pld_if_C2U_RSP_VALID ;
input  scf_coretile_core_idi_pld_if_U2C_DATA_CREDIT_RETURN ;
input  scf_coretile_core_idi_pld_if_U2C_REQ_CREDIT_RETURN ;
input  scf_coretile_core_idi_pld_if_U2C_RSP_CREDIT_RETURN ;
input  scf_coretile_core_idi_ras_if_C2U_StickyFatalErr ;
input  scf_coretile_core_misc_isig_1 ;
input  shift_dr_en ;
input  shift_out ;
input  [3:0] strap_bot_sbo_row_id_cms_cha_cms_pld ;
input  strap_bot_sbo_row_id_valid_cms_cha_cms_pld ;
input  [3:0] strap_col_neighbor_lt_id_cms_cha_cms_pld ;
input  [3:0] strap_col_neighbor_rt_id_cms_cha_cms_pld ;
input  strap_flipped_die_cms_cha_cms_pld ;
input  strap_flipped_sector_cms_cha_cms_pld ;
input  strap_flipped_tile_cms_cha_cms_pld ;
input  [11:0] strap_iv_ia_col_vec_cms_cha_cms_pld ;
input  [11:0] strap_iv_io_col_vec_cms_cha_cms_pld ;
input  [3:0] strap_left_sbo_col_id_cms_cha_cms_pld ;
input  strap_left_sbo_col_id_valid_cms_cha_cms_pld ;
input  strap_mirrored_die_cms_cha_cms_pld ;
input  strap_mirrored_sector_cms_cha_cms_pld ;
input  strap_mirrored_tile_cms_cha_cms_pld ;
input  [3:0] strap_my_col_id_cms_cha_cms_pld ;
input  [3:0] strap_my_row_id_cms_cha_cms_pld ;
input  [2:0] strap_my_sector_col_id_cms_cha_cms_pld ;
input  [2:0] strap_my_sector_row_id_cms_cha_cms_pld ;
input  [3:0] strap_num_cols_cms_cha_cms_pld ;
input  [3:0] strap_num_rows_cms_cha_cms_pld ;
input  [3:0] strap_right_sbo_col_id_cms_cha_cms_pld ;
input  strap_right_sbo_col_id_valid_cms_cha_cms_pld ;
input  strap_ring_turn_dn_cms_cha_cms_pld ;
input  strap_ring_turn_lt_cms_cha_cms_pld ;
input  strap_ring_turn_rt_cms_cha_cms_pld ;
input  strap_ring_turn_up_cms_cha_cms_pld ;
input  [3:0] strap_row_neighbor_dn_id_cms_cha_cms_pld ;
input  [3:0] strap_row_neighbor_up_id_cms_cha_cms_pld ;
input  [11:0] strap_swizzled_cols_cms_cha_cms_pld ;
input  [11:0] strap_swizzled_rows_cms_cha_cms_pld ;
input  [3:0] strap_top_sbo_row_id_cms_cha_cms_pld ;
input  strap_top_sbo_row_id_valid_cms_cha_cms_pld ;
input  tck_out ;
input  tck_out_1 ;
input  tdi_out ;
input  test_logic_reset ;
input  trstb_out ;
input  update_dr_en ;
input  uscan_edt_update ;
input  uscan_mode ;
input  uscan_scanclk ;
input  uscan_state ;
output b2idi_iosf_sb_port_MEOM_toft ;
output b2idi_iosf_sb_port_MNPPUT_toft ;
output [15:0] b2idi_iosf_sb_port_MPAYLOAD_toft ;
output b2idi_iosf_sb_port_MPCPUT_toft ;
output [2:0] b2idi_iosf_sb_port_SIDE_ISM_AGENT_toft ;
output b2idi_iosf_sb_port_TNPCUP_toft ;
output b2idi_iosf_sb_port_TPCCUP_toft ;
output b2idi_sbr_rpt_pok_rtr ;
output cbox0_odi_fub_ot_rtdo ;
output cbox_dft_usc_sib_so ;
output [26:0] cbox_dft_usc_uscan_so ;
output cbox_fublet0_LcpDatOut ;
output cbox_llcsf_CmsMeshRepPwrDnOvrdUnnnH ;
output cha_iosf_sb_port_MEOM_toft ;
output cha_iosf_sb_port_MNPPUT_toft ;
output cha_iosf_sb_port_MPARITY_toft ;
output [7:0] cha_iosf_sb_port_MPAYLOAD_toft ;
output cha_iosf_sb_port_MPCPUT_toft ;
output [2:0] cha_iosf_sb_port_SIDE_ISM_AGENT_toft ;
output cha_iosf_sb_port_TNPCUP_toft ;
output cha_iosf_sb_port_TPCCUP_toft ;
output cha_sbr_rpt_pok_rtr ;
output cms_iosf_sb_port_MEOM_toft ;
output cms_iosf_sb_port_MNPPUT_toft ;
output [7:0] cms_iosf_sb_port_MPAYLOAD_toft ;
output cms_iosf_sb_port_MPCPUT_toft ;
output [2:0] cms_iosf_sb_port_SIDE_ISM_AGENT_toft ;
output cms_iosf_sb_port_TNPCUP_toft ;
output cms_iosf_sb_port_TPCCUP_toft ;
output cms_sbr_rpt_pok_rtr ;
output [4:0] core_u2c_strap_version ;
output [255:0] llcdata_WriteData ;
output [3:0] llcdata_WriteParity ;
output llcdata_WritePoison ;
output llcdatctrl_CritChunk ;
output llcdatctrl_DataGrnt ;
output llcdatctrl_DataRd ;
output [11:0] llcdatctrl_DataWay ;
output llcdatctrl_DataWayFrc ;
output llcdatctrl_DataWrEn ;
output llcdatctrl_EarlyDataGrnt ;
output scf_coretile_core_b2idi_qactive ;
output [63:0] scf_coretile_core_cbox_visa_lane_out ;
output scf_coretile_core_cbox_visa_serial_rd_data_out ;
output scf_coretile_core_cha_cms_data_aary_ijtag_so ;
output scf_coretile_core_cha_cms_data_aary_mbist_diag_done ;
output scf_coretile_core_cha_cms_pld_aary_ijtag_so ;
output scf_coretile_core_cha_cms_pld_aary_mbist_diag_done ;
output scf_coretile_core_cha_datap_aary_ijtag_so ;
output scf_coretile_core_cha_datap_aary_mbist_diag_done ;
output scf_coretile_core_cha_pipep_aary_ijtag_so ;
output scf_coretile_core_cha_pipep_aary_mbist_diag_done ;
output scf_coretile_core_cha_pipep_bisr_so_pd ;
output scf_coretile_core_cha_pldp_aary_ijtag_so ;
output scf_coretile_core_cha_pldp_aary_mbist_diag_done ;
output scf_coretile_core_cha_qactive ;
output scf_coretile_core_cms_cha_cms_pld_CmsMeshRepClkGateUnnnH ;
output scf_coretile_core_cms_qactive ;
output [255:0] scf_coretile_core_idi_data_if_U2C_DATA_DATA ;
output [3:0] scf_coretile_core_idi_data_if_U2C_DATA_PARITY ;
output scf_coretile_core_idi_data_if_U2C_DATA_POISON ;
output scf_coretile_core_idi_pld_if_C2U_DATA_CREDIT_RETURN ;
output scf_coretile_core_idi_pld_if_C2U_REQ_CREDIT_RETURN ;
output scf_coretile_core_idi_pld_if_C2U_RSP_CREDIT_RETURN ;
output [3:0] scf_coretile_core_idi_pld_if_U2C_DATA_CHUNKVALID ;
output [11:0] scf_coretile_core_idi_pld_if_U2C_DATA_CQID_11_0 ;
output scf_coretile_core_idi_pld_if_U2C_DATA_GO_ERR ;
output [6:0] scf_coretile_core_idi_pld_if_U2C_DATA_PRE ;
output scf_coretile_core_idi_pld_if_U2C_DATA_SPARE ;
output scf_coretile_core_idi_pld_if_U2C_DATA_VALID ;
output [48:0] scf_coretile_core_idi_pld_if_U2C_REQ_ADDRESS ;
output scf_coretile_core_idi_pld_if_U2C_REQ_ADDRPARITY ;
output [4:0] scf_coretile_core_idi_pld_if_U2C_REQ_OPCODE ;
output [15:0] scf_coretile_core_idi_pld_if_U2C_REQ_REQDATA ;
output [1:0] scf_coretile_core_idi_pld_if_U2C_REQ_SPARE ;
output scf_coretile_core_idi_pld_if_U2C_REQ_VALID ;
output [11:0] scf_coretile_core_idi_pld_if_U2C_RSP_CQID_11_0 ;
output [3:0] scf_coretile_core_idi_pld_if_U2C_RSP_OPCODE ;
output [2:0] scf_coretile_core_idi_pld_if_U2C_RSP_PRE_2_0 ;
output [12:0] scf_coretile_core_idi_pld_if_U2C_RSP_RSPDATA ;
output [1:0] scf_coretile_core_idi_pld_if_U2C_RSP_SPARE ;
output scf_coretile_core_idi_pld_if_U2C_RSP_VALID ;

wire cbox_pca_dft_clk_uclk_pdop_cbox_clkfree ;
wire clk_uclk_ldop_cbox_clkout ;
wire cbox_pca_dft_clk_uclk_pdop_div_by_4_cbox_clkout ;
wire clk_uclk_gnr_or_cbox_out ;
wire uclk_stage8_0 ;

cbox_pca_dft cbox_pca_dft ( 
    .clk_uclk_pdop_cbox_clkfree ( cbox_pca_dft_clk_uclk_pdop_cbox_clkfree ) , 
    .clk_uclk_pdop_div_by_4_cbox_clkout ( cbox_pca_dft_clk_uclk_pdop_div_by_4_cbox_clkout ) , 
    .clk_uclk_adop_clkout_cbox_in ( clk_uclk_adop_clkout_cbox_in ) , 
    .clk_uclk_adop_miscp_sc_clkout ( clk_uclk_adop_miscp_sc_clkout ) , 
    .uclk_stage8_0 ( uclk_stage8_0 ) ) ;
gnr_ldop_0 clk_uclk_ldop_cbox ( .clkout ( clk_uclk_ldop_cbox_clkout ) , 
    .en ( clk_uclk_gnr_or_cbox_out ) , .uclk_stage8_0 ( uclk_stage8_0 ) ) ;
endmodule
