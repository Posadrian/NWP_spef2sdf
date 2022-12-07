//-------------------------------------------------------------------
// FILENAME          : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/runs/cpu_tile/1276.4/rtlfp/collateral/td/cv_top/cv_top_td.v
// USER              : cbheitho
// TIMESTAMP         : Mon Aug 29 15:06:52 2022
// BLOCK             : cv_top.design
// NLIB              : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/runs/cpu_tile/1276.4/rtlfp/outputs/rtlfp_write_collateral/nlib/cpu_tile/cpu_tile.nlib
// BUILD_DIR              : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/runs/cpu_tile/1276.4
// CTH_SETUP_CMD       : /nfs/site/proj/hdk/pu_tu/prd/liteinfra/1.8.SP1.p02/commonFlow/bin/cth_psetup -proj gnr/22.03.020 -cfg_ov /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/.cth_setup_files/infraConfig_cbheitho_22098_426529184.cth -ward /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1 -x 'source /p/hdk/cad/eou_utils/22.01.005/bin/setup_r2g' -cfg gnr.cth
// FUSIONCOMPILER_DIR  : /p/hdk/cad/fusioncompiler/S-2021.06-SP5-T-20220702
// ivar(tech,ndm_tech_file)       : /p/hdk/cad/pdk/pdk764_r0.4HP3_22ww20.1/apr/synopsys/tech/m17_6x_2ya_2yb_2yc_2yd_1ye_1ga_mim3x_1gb__bumpp/g1m_8dg_50pp_tp4/p1276_icc2.tf
// HOST              : scec014305.sc.intel.com
// PROCEDURE         : ::collgen::fc::write_shell_netlist non_pg_shell cv_top /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/runs/cpu_tile/1276.4/rtlfp/collateral/td/cv_top ./scratch
// PROC_SOURCE       : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww36.1/src/cpu_tile/1276.4/rtlfp/scripts/rtlfp_block_overrides/collgen_overrides.tcl
//                   :
// COMMENT           : Shell only Non PG netlist
// WRITE_RUNTIME     : 00:00:00
//-------------------------------------------------------------------


module cv_top ( atom_vccram_powergood_iso_b , 
    atom_vccvinfaon_powergood_rst_b , atom_vinf_powergood_rst_b , 
    core_cfc_gate_clk , core_clk_bclk0 , core_clk_sbclk , core_clk_xtalclk , 
    core_droop_throttle_trigger , core_fast_throttle_trigger , 
    core_fuse_controller_portid_strap , core_gp_side_rst_b , 
    core_gpsb_event_portid_strap , core_gpsb_pma_portid_strap , 
    core_gpsb_punit_portid_strap , core_gpsb_tside_clkack , 
    core_physical_group_id_strap , core_pll_therm_trip_b , 
    core_pm_side_rst_b , core_pmsb_pma_portid_strap , 
    core_pmsb_punit_portid_strap , core_pmsb_tside_clkack , core_prim_rst_b , 
    core_therm_cattrip_in , core_tsc_sync , core_u2c_cri_readdata_zxxfxh , 
    core_u2c_cri_slave_alert_h_zxxfxh , core_u2c_cri_trdy_l_zxxfxh , 
    core_u2c_dfx_dtf_rst_b , core_u2c_dfx_fvisa_frame , 
    core_u2c_dfx_fvisa_serdata , core_u2c_mod_ivr_fuse_pull_req_zxxfxh , 
    core_u2c_mod_ivr_limc_event_zxxfxh , core_u2c_mod_ivr_vr_settled_zxxfxh , 
    core_u2c_vccmodule_powergood_iso_b_untimed_xyfweh , core_vccvrefcore_nom , 
    core_vcfc_powergood_rst_b , core_vinf_powergood_iso_b , core_xxthrmda , 
    fivr_i_bgref_a , fivr_i_cri_address , fivr_i_cri_addvalid_h , 
    fivr_i_cri_rw , fivr_i_cri_writedata , fivr_i_fsta_trigev , 
    fivr_i_fvisa_frame , fivr_i_fvisa_serdata , fivr_i_side_rst_b , 
    fivr_i_usync , fivr_i_vinf_pwrgood_iso_rst_b , fivr_i_vinf_pwrgood_rst_b , 
    sgl_clk_pllrefclk , sgl_config_req , sgl_soc_wake_req , 
    sgl_stall_idi_credit_init , sgl_stall_ucode_at_reset , 
    sgl_vcfc_powergood_iso_b , u2c_data_cqid , u2c_data_valid , 
    u2c_data_validmirror , u2c_req_valid , u2c_req_validmirror , 
    u2c_rsp_cqid , u2c_rsp_valid , u2c_rsp_validmirror , fivr_ana_prb_out , 
    c2u_req_cqid , c2u_req_lpid , core_c2u_cri_addr_zxnfwh , 
    core_c2u_cri_addvalid_h_zxnfwh , core_c2u_cri_rw_zxnfwh , 
    core_c2u_cri_writedata_zxnfwh , core_c2u_sticky_fatalerr , 
    core_c2u_strap_datahdrsep , core_c2u_strap_parity , 
    core_gpsb_mside_clkreq , core_pmsb_mside_clkreq , core_therm_cattrip_out , 
    fivr_o_avisa_clk , fivr_o_avisa_dbgbus_0 , fivr_o_avisa_dbgbus_1 , 
    fivr_o_avisa_ser_rdata , fivr_o_cri_readdata , fivr_o_cri_trdy_l , 
    fivr_o_fivr_fuse_pull_req , fivr_o_fivr_vout_pwrgood_rst_b , 
    fivr_o_vrci_alert , fivr_o_vrci_event , fivr_o_vrci_event_b2 , 
    fivr_o_vrci_vr_settle , sgl_config_req_ack , sgl_soc_wake_ack , 
    core_c2u_dfx_prb_mode_exit , core_gpsb_ism_fabric , core_gpsb_mnpcup , 
    core_gpsb_mpccup , core_gpsb_teom , core_gpsb_tnpput , core_gpsb_tparity , 
    core_gpsb_tpayload , core_gpsb_tpcput , core_pmsb_ism_fabric , 
    core_pmsb_mnpcup , core_pmsb_mpccup , core_pmsb_teom , core_pmsb_tnpput , 
    core_pmsb_tparity , core_pmsb_tpayload , core_pmsb_tpcput , 
    core_u2c_dfx_config_restart , core_u2c_dfx_dtf_upstream_active , 
    core_u2c_dfx_dtf_upstream_credit , core_u2c_dfx_dtf_upstream_sync , 
    core_u2c_dfx_earlyboot_exit , core_u2c_dfx_fstf_pid_strap , 
    core_u2c_dfx_policy_update , core_u2c_dfx_pstf_clk , 
    core_u2c_dfx_pstf_reset_b , core_u2c_dfx_secure_policy , 
    core_u2c_dfx_tap_slvid_strap , core_u2c_strap_version , 
    fivr_i_aon_x1_clk , fivr_i_bggnd_a , fivr_i_bgr_good_rst_b , 
    fivr_i_dfxsecure_feature_en , fivr_i_dig_prb1 , fivr_i_dig_prb2 , 
    fivr_i_fci_x4_clk , fivr_i_gndtarget_a , fivr_i_pwm_clk , 
    fivr_i_pwrdwn_b , fivr_i_vin_pwrgood_iso_rst_b , 
    fivr_i_vin_pwrgood_rst_b , fivr_i_voltagetarget_a , i_fivr_pwm_clk_valid , 
    sgl_c2u_dfx_prb_req_in , sgl_clk_bypassclk , sgl_clk_uclk , 
    u2c_dfx_gasket_si_fsxfxh , u2c_dfx_spare_untimed_zyxfxh , 
    uscan_edt_update , uscan_mode , uscan_scanclk , uscan_state , 
    xi_core_ckdfa_zd1nxx , xi_core_cktapclk_zt1nxx , 
    xi_core_u2c_cck_uclkusync_fuxfxh , xi_core_u2c_credit_ret_data_fuxfxh , 
    xi_core_u2c_credit_ret_req_fuxfxh , xi_core_u2c_credit_ret_rsp_fuxfxh , 
    xi_core_u2c_data_chunkvalid_fuxfxh , xi_core_u2c_data_data_fuxfxh , 
    xi_core_u2c_data_dataerr_fuxfxh , xi_core_u2c_data_dataparity_fuxfxh , 
    xi_core_u2c_data_poison_fuxfxh , xi_core_u2c_data_pre_fuxfxh , 
    xi_core_u2c_data_spare_fuxfxh , xi_core_u2c_dfx_aryfrz_fuxfxh , 
    xi_core_u2c_dfx_fvisa_serstrb_ztxfxh , xi_core_u2c_dfx_gasket_se_fuxfxh , 
    xi_core_u2c_dfx_non_usync_aryfrz_mode_untimed_1dxfxh , 
    xi_core_u2c_dfx_sync_trigger_zxxfxh , xi_core_u2c_dfx_tdi_ztxfxl , 
    xi_core_u2c_dfx_tms_ztxfxl , xi_core_u2c_dfx_trst_b_untimed_ztxfxl , 
    xi_core_u2c_fil_clkack_fuxfxh , xi_core_u2c_req_addrparity_fuxfxh , 
    xi_core_u2c_req_opcode_fuxfxh , xi_core_u2c_req_phyaddr_fuxfxh , 
    xi_core_u2c_req_reqdata_fuxfxh , xi_core_u2c_req_spare_fuxfxh , 
    xi_core_u2c_rsp_opcode_fuxfxh , xi_core_u2c_rsp_pre_fuxfxh , 
    xi_core_u2c_rsp_rspdata_fuxfxh , xi_core_u2c_rsp_spare_fuxfxh , 
    xi_core_u2c_stf_pstf_ring_pkt_zsxfxh_41_0 , 
    xi_core_u2c_strap_cleanevict_untimed_fuxfxh , 
    xi_core_u2c_strap_enable_fullline_untimed_fuxfxh , 
    xi_core_u2c_strap_enhancedparity_untimed_fuxfxh , 
    xi_core_u2c_strap_parity_untimed_fuxfxh , 
    xi_core_u2c_strap_supportstall_untimed_fuxfxh , 
    xi_fivr_ftap_slvidcode_28_13 , xi_fivr_ftap_tck , xi_fivr_ftap_tdi , 
    xi_fivr_ftap_tms , xi_fivr_ftap_trst_b , xi_fivr_fvisa_serstrb , 
    xi_fivr_uscan_si_4_0 , xi_fivr_visa_all_dis , xi_fivr_visa_customer_dis , 
    core_dfx_bbl2lyabl_ana , core_dfx_bbl2lyabl_b_ana , 
    c2u_dfx_gasket_so_zsnfwh , core_c2u_dfx_dtf_dnstream_data , 
    core_c2u_dfx_dtf_dnstream_header , core_c2u_dfx_dtf_dnstream_valid , 
    core_c2u_dfx_prb_ready , core_c2u_dfx_prb_req_out , 
    core_c2u_dfx_spare_out , core_c2u_dfx_view_digital , 
    core_c2u_strap_version , core_gpsb_ism_agent , core_gpsb_meom , 
    core_gpsb_mnpput , core_gpsb_mparity , core_gpsb_mpayload , 
    core_gpsb_mpcput , core_gpsb_pok , core_gpsb_tnpcup , core_gpsb_tpccup , 
    core_pmsb_ism_agent , core_pmsb_meom , core_pmsb_mnpput , 
    core_pmsb_mparity , core_pmsb_mpayload , core_pmsb_mpcput , 
    core_pmsb_pok , core_pmsb_tnpcup , core_pmsb_tpccup , 
    core_v_sense_gnd_hdc , core_v_sense_pwr_hdc , fivr_o_dig_prb , 
    fivr_o_vxfivrptr_a , xi_core_c2u_adfx_sync_trigger_zxxfxh , 
    xi_core_c2u_credit_ret_data_funfwh , xi_core_c2u_credit_ret_req_funfwh , 
    xi_core_c2u_credit_ret_rsp_funfwh , xi_core_c2u_data_bogus_funfwh , 
    xi_core_c2u_data_byteenable_funfwh , 
    xi_core_c2u_data_byteenparity_funfwh , 
    xi_core_c2u_data_chunkvalid_funfwh , xi_core_c2u_data_data_funfwh , 
    xi_core_c2u_data_dataparity_funfwh , xi_core_c2u_data_fullline_funfwh , 
    xi_core_c2u_data_irdy_funfwh , xi_core_c2u_data_poison_funfwh , 
    xi_core_c2u_data_spare_funfwh , xi_core_c2u_data_uqid_funfwh , 
    xi_core_c2u_dfx_avisa_clk_ztxnfwh , xi_core_c2u_dfx_avisa_dbgbus_ztxnfwh , 
    xi_core_c2u_dfx_avisa_serial_rd_data_out_ztxnfwh , 
    xi_core_c2u_dfx_tdo_ztnfwl , xi_core_c2u_dfx_tdoen_ztnfwl , 
    xi_core_c2u_req_address_funfwh , xi_core_c2u_req_addrparity_funfwh , 
    xi_core_c2u_req_cachenear_funfwh , xi_core_c2u_req_clos_funfwh , 
    xi_core_c2u_req_hash_funfwh , xi_core_c2u_req_irdy_funfwh , 
    xi_core_c2u_req_length_funfwh , xi_core_c2u_req_nontemporal_funfwh , 
    xi_core_c2u_req_opcode_funfwh , xi_core_c2u_req_opgrp_funfwh , 
    xi_core_c2u_req_rmid_funfwh , xi_core_c2u_req_sai_funfwh , 
    xi_core_c2u_req_selfsnp_funfwh , xi_core_c2u_req_spare_funfwh , 
    xi_core_c2u_req_topology_funfwh , xi_core_c2u_rsp_irdy_funfwh , 
    xi_core_c2u_rsp_monitorexist_funfwh , xi_core_c2u_rsp_opcode_funfwh , 
    xi_core_c2u_rsp_spare_funfwh , xi_core_c2u_rsp_uqid_funfwh , 
    xi_core_c2u_stf_nstf_ring_pkt_zsnfwh_41_0 , xi_fivr_atap_tdo , 
    xi_fivr_atap_tdoen , xi_fivr_uscan_so_4_0 ) ;
input  atom_vccram_powergood_iso_b ;
input  atom_vccvinfaon_powergood_rst_b ;
input  atom_vinf_powergood_rst_b ;
input  core_cfc_gate_clk ;
input  core_clk_bclk0 ;
input  core_clk_sbclk ;
input  core_clk_xtalclk ;
input  core_droop_throttle_trigger ;
input  core_fast_throttle_trigger ;
input  [7:0] core_fuse_controller_portid_strap ;
input  core_gp_side_rst_b ;
input  [7:0] core_gpsb_event_portid_strap ;
input  [7:0] core_gpsb_pma_portid_strap ;
input  [7:0] core_gpsb_punit_portid_strap ;
input  core_gpsb_tside_clkack ;
input  [6:0] core_physical_group_id_strap ;
input  core_pll_therm_trip_b ;
input  core_pm_side_rst_b ;
input  [7:0] core_pmsb_pma_portid_strap ;
input  [7:0] core_pmsb_punit_portid_strap ;
input  core_pmsb_tside_clkack ;
input  core_prim_rst_b ;
input  core_therm_cattrip_in ;
input  core_tsc_sync ;
input  [7:0] core_u2c_cri_readdata_zxxfxh ;
input  core_u2c_cri_slave_alert_h_zxxfxh ;
input  core_u2c_cri_trdy_l_zxxfxh ;
input  core_u2c_dfx_dtf_rst_b ;
input  core_u2c_dfx_fvisa_frame ;
input  core_u2c_dfx_fvisa_serdata ;
input  core_u2c_mod_ivr_fuse_pull_req_zxxfxh ;
input  [1:0] core_u2c_mod_ivr_limc_event_zxxfxh ;
input  core_u2c_mod_ivr_vr_settled_zxxfxh ;
input  core_u2c_vccmodule_powergood_iso_b_untimed_xyfweh ;
input  core_vccvrefcore_nom ;
input  core_vcfc_powergood_rst_b ;
input  core_vinf_powergood_iso_b ;
input  core_xxthrmda ;
input  fivr_i_bgref_a ;
input  [15:0] fivr_i_cri_address ;
input  [0:0] fivr_i_cri_addvalid_h ;
input  fivr_i_cri_rw ;
input  [7:0] fivr_i_cri_writedata ;
input  [3:0] fivr_i_fsta_trigev ;
input  fivr_i_fvisa_frame ;
input  fivr_i_fvisa_serdata ;
input  fivr_i_side_rst_b ;
input  fivr_i_usync ;
input  fivr_i_vinf_pwrgood_iso_rst_b ;
input  fivr_i_vinf_pwrgood_rst_b ;
input  sgl_clk_pllrefclk ;
input  sgl_config_req ;
input  sgl_soc_wake_req ;
input  sgl_stall_idi_credit_init ;
input  sgl_stall_ucode_at_reset ;
input  sgl_vcfc_powergood_iso_b ;
input  [6:0] u2c_data_cqid ;
input  u2c_data_valid ;
input  u2c_data_validmirror ;
input  u2c_req_valid ;
input  u2c_req_validmirror ;
input  [6:0] u2c_rsp_cqid ;
input  u2c_rsp_valid ;
input  u2c_rsp_validmirror ;
inout  [1:0] fivr_ana_prb_out ;
output [6:0] c2u_req_cqid ;
output [1:0] c2u_req_lpid ;
output [15:0] core_c2u_cri_addr_zxnfwh ;
output core_c2u_cri_addvalid_h_zxnfwh ;
output core_c2u_cri_rw_zxnfwh ;
output [7:0] core_c2u_cri_writedata_zxnfwh ;
output core_c2u_sticky_fatalerr ;
output core_c2u_strap_datahdrsep ;
output core_c2u_strap_parity ;
output core_gpsb_mside_clkreq ;
output core_pmsb_mside_clkreq ;
output core_therm_cattrip_out ;
output [1:0] fivr_o_avisa_clk ;
output [7:0] fivr_o_avisa_dbgbus_0 ;
output [7:0] fivr_o_avisa_dbgbus_1 ;
output fivr_o_avisa_ser_rdata ;
output [7:0] fivr_o_cri_readdata ;
output fivr_o_cri_trdy_l ;
output fivr_o_fivr_fuse_pull_req ;
output fivr_o_fivr_vout_pwrgood_rst_b ;
output fivr_o_vrci_alert ;
output [1:0] fivr_o_vrci_event ;
output fivr_o_vrci_event_b2 ;
output fivr_o_vrci_vr_settle ;
output sgl_config_req_ack ;
output sgl_soc_wake_ack ;
input  core_c2u_dfx_prb_mode_exit ;
input  [2:0] core_gpsb_ism_fabric ;
input  core_gpsb_mnpcup ;
input  core_gpsb_mpccup ;
input  core_gpsb_teom ;
input  core_gpsb_tnpput ;
input  core_gpsb_tparity ;
input  [15:0] core_gpsb_tpayload ;
input  core_gpsb_tpcput ;
input  [2:0] core_pmsb_ism_fabric ;
input  core_pmsb_mnpcup ;
input  core_pmsb_mpccup ;
input  core_pmsb_teom ;
input  core_pmsb_tnpput ;
input  core_pmsb_tparity ;
input  [15:0] core_pmsb_tpayload ;
input  core_pmsb_tpcput ;
input  core_u2c_dfx_config_restart ;
input  core_u2c_dfx_dtf_upstream_active ;
input  core_u2c_dfx_dtf_upstream_credit ;
input  core_u2c_dfx_dtf_upstream_sync ;
input  core_u2c_dfx_earlyboot_exit ;
input  [9:0] core_u2c_dfx_fstf_pid_strap ;
input  core_u2c_dfx_policy_update ;
input  core_u2c_dfx_pstf_clk ;
input  core_u2c_dfx_pstf_reset_b ;
input  [3:0] core_u2c_dfx_secure_policy ;
input  [31:0] core_u2c_dfx_tap_slvid_strap ;
input  [4:0] core_u2c_strap_version ;
input  fivr_i_aon_x1_clk ;
input  fivr_i_bggnd_a ;
input  fivr_i_bgr_good_rst_b ;
input  fivr_i_dfxsecure_feature_en ;
input  [1:0] fivr_i_dig_prb1 ;
input  [1:0] fivr_i_dig_prb2 ;
input  fivr_i_fci_x4_clk ;
input  fivr_i_gndtarget_a ;
input  fivr_i_pwm_clk ;
input  fivr_i_pwrdwn_b ;
input  fivr_i_vin_pwrgood_iso_rst_b ;
input  fivr_i_vin_pwrgood_rst_b ;
input  fivr_i_voltagetarget_a ;
input  i_fivr_pwm_clk_valid ;
input  sgl_c2u_dfx_prb_req_in ;
input  sgl_clk_bypassclk ;
input  sgl_clk_uclk ;
input  u2c_dfx_gasket_si_fsxfxh ;
input  [1:0] u2c_dfx_spare_untimed_zyxfxh ;
input  uscan_edt_update ;
input  uscan_mode ;
input  uscan_scanclk ;
input  uscan_state ;
input  xi_core_ckdfa_zd1nxx ;
input  xi_core_cktapclk_zt1nxx ;
input  xi_core_u2c_cck_uclkusync_fuxfxh ;
input  xi_core_u2c_credit_ret_data_fuxfxh ;
input  xi_core_u2c_credit_ret_req_fuxfxh ;
input  xi_core_u2c_credit_ret_rsp_fuxfxh ;
input  [3:0] xi_core_u2c_data_chunkvalid_fuxfxh ;
input  [255:0] xi_core_u2c_data_data_fuxfxh ;
input  xi_core_u2c_data_dataerr_fuxfxh ;
input  [3:0] xi_core_u2c_data_dataparity_fuxfxh ;
input  xi_core_u2c_data_poison_fuxfxh ;
input  [6:0] xi_core_u2c_data_pre_fuxfxh ;
input  xi_core_u2c_data_spare_fuxfxh ;
input  xi_core_u2c_dfx_aryfrz_fuxfxh ;
input  xi_core_u2c_dfx_fvisa_serstrb_ztxfxh ;
input  xi_core_u2c_dfx_gasket_se_fuxfxh ;
input  xi_core_u2c_dfx_non_usync_aryfrz_mode_untimed_1dxfxh ;
input  [3:0] xi_core_u2c_dfx_sync_trigger_zxxfxh ;
input  xi_core_u2c_dfx_tdi_ztxfxl ;
input  xi_core_u2c_dfx_tms_ztxfxl ;
input  xi_core_u2c_dfx_trst_b_untimed_ztxfxl ;
input  xi_core_u2c_fil_clkack_fuxfxh ;
input  xi_core_u2c_req_addrparity_fuxfxh ;
input  [4:0] xi_core_u2c_req_opcode_fuxfxh ;
input  [51:3] xi_core_u2c_req_phyaddr_fuxfxh ;
input  [15:0] xi_core_u2c_req_reqdata_fuxfxh ;
input  [1:0] xi_core_u2c_req_spare_fuxfxh ;
input  [3:0] xi_core_u2c_rsp_opcode_fuxfxh ;
input  [1:0] xi_core_u2c_rsp_pre_fuxfxh ;
input  [12:0] xi_core_u2c_rsp_rspdata_fuxfxh ;
input  [1:0] xi_core_u2c_rsp_spare_fuxfxh ;
input  [41:0] xi_core_u2c_stf_pstf_ring_pkt_zsxfxh_41_0 ;
input  xi_core_u2c_strap_cleanevict_untimed_fuxfxh ;
input  xi_core_u2c_strap_enable_fullline_untimed_fuxfxh ;
input  xi_core_u2c_strap_enhancedparity_untimed_fuxfxh ;
input  xi_core_u2c_strap_parity_untimed_fuxfxh ;
input  xi_core_u2c_strap_supportstall_untimed_fuxfxh ;
input  [15:0] xi_fivr_ftap_slvidcode_28_13 ;
input  xi_fivr_ftap_tck ;
input  xi_fivr_ftap_tdi ;
input  xi_fivr_ftap_tms ;
input  xi_fivr_ftap_trst_b ;
input  xi_fivr_fvisa_serstrb ;
input  [4:0] xi_fivr_uscan_si_4_0 ;
input  xi_fivr_visa_all_dis ;
input  xi_fivr_visa_customer_dis ;
inout  core_dfx_bbl2lyabl_ana ;
inout  core_dfx_bbl2lyabl_b_ana ;
output c2u_dfx_gasket_so_zsnfwh ;
output [15:0] core_c2u_dfx_dtf_dnstream_data ;
output [6:0] core_c2u_dfx_dtf_dnstream_header ;
output core_c2u_dfx_dtf_dnstream_valid ;
output core_c2u_dfx_prb_ready ;
output core_c2u_dfx_prb_req_out ;
output [1:0] core_c2u_dfx_spare_out ;
output [1:0] core_c2u_dfx_view_digital ;
output [4:0] core_c2u_strap_version ;
output [2:0] core_gpsb_ism_agent ;
output core_gpsb_meom ;
output core_gpsb_mnpput ;
output core_gpsb_mparity ;
output [15:0] core_gpsb_mpayload ;
output core_gpsb_mpcput ;
output core_gpsb_pok ;
output core_gpsb_tnpcup ;
output core_gpsb_tpccup ;
output [2:0] core_pmsb_ism_agent ;
output core_pmsb_meom ;
output core_pmsb_mnpput ;
output core_pmsb_mparity ;
output [15:0] core_pmsb_mpayload ;
output core_pmsb_mpcput ;
output core_pmsb_pok ;
output core_pmsb_tnpcup ;
output core_pmsb_tpccup ;
output core_v_sense_gnd_hdc ;
output core_v_sense_pwr_hdc ;
output [1:0] fivr_o_dig_prb ;
output [31:0] fivr_o_vxfivrptr_a ;
output [3:0] xi_core_c2u_adfx_sync_trigger_zxxfxh ;
output xi_core_c2u_credit_ret_data_funfwh ;
output xi_core_c2u_credit_ret_req_funfwh ;
output xi_core_c2u_credit_ret_rsp_funfwh ;
output xi_core_c2u_data_bogus_funfwh ;
output [31:0] xi_core_c2u_data_byteenable_funfwh ;
output xi_core_c2u_data_byteenparity_funfwh ;
output [3:0] xi_core_c2u_data_chunkvalid_funfwh ;
output [255:0] xi_core_c2u_data_data_funfwh ;
output [3:0] xi_core_c2u_data_dataparity_funfwh ;
output xi_core_c2u_data_fullline_funfwh ;
output xi_core_c2u_data_irdy_funfwh ;
output xi_core_c2u_data_poison_funfwh ;
output [1:0] xi_core_c2u_data_spare_funfwh ;
output [12:0] xi_core_c2u_data_uqid_funfwh ;
output [1:0] xi_core_c2u_dfx_avisa_clk_ztxnfwh ;
output [15:0] xi_core_c2u_dfx_avisa_dbgbus_ztxnfwh ;
output xi_core_c2u_dfx_avisa_serial_rd_data_out_ztxnfwh ;
output xi_core_c2u_dfx_tdo_ztnfwl ;
output xi_core_c2u_dfx_tdoen_ztnfwl ;
output [51:0] xi_core_c2u_req_address_funfwh ;
output xi_core_c2u_req_addrparity_funfwh ;
output xi_core_c2u_req_cachenear_funfwh ;
output [4:0] xi_core_c2u_req_clos_funfwh ;
output [6:0] xi_core_c2u_req_hash_funfwh ;
output xi_core_c2u_req_irdy_funfwh ;
output [5:0] xi_core_c2u_req_length_funfwh ;
output [1:0] xi_core_c2u_req_nontemporal_funfwh ;
output [5:0] xi_core_c2u_req_opcode_funfwh ;
output [1:0] xi_core_c2u_req_opgrp_funfwh ;
output [9:0] xi_core_c2u_req_rmid_funfwh ;
output [7:0] xi_core_c2u_req_sai_funfwh ;
output xi_core_c2u_req_selfsnp_funfwh ;
output [7:0] xi_core_c2u_req_spare_funfwh ;
output [3:0] xi_core_c2u_req_topology_funfwh ;
output xi_core_c2u_rsp_irdy_funfwh ;
output xi_core_c2u_rsp_monitorexist_funfwh ;
output [4:0] xi_core_c2u_rsp_opcode_funfwh ;
output [1:0] xi_core_c2u_rsp_spare_funfwh ;
output [12:0] xi_core_c2u_rsp_uqid_funfwh ;
output [41:0] xi_core_c2u_stf_nstf_ring_pkt_zsnfwh_41_0 ;
output xi_fivr_atap_tdo ;
output xi_fivr_atap_tdoen ;
output [4:0] xi_fivr_uscan_so_4_0 ;
endmodule
