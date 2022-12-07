//-------------------------------------------------------------------
// FILENAME          : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww34.1/runs/cpu_tile/1276.4/rtlfp/collateral/td/miscp_core/miscp_core_td.v
// USER              : cbheitho
// TIMESTAMP         : Fri Aug 26 11:04:00 2022
// BLOCK             : miscp_core.design
// NLIB              : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww34.1/runs/cpu_tile/1276.4/rtlfp/outputs/rtlfp_write_collateral/nlib/cpu_tile/cpu_tile.nlib
// BUILD_DIR              : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww34.1/runs/cpu_tile/1276.4
// CTH_SETUP_CMD       : /nfs/site/proj/hdk/pu_tu/prd/liteinfra/1.8.SP1.p02/commonFlow/bin/cth_psetup -proj gnr/22.03.016 -cfg_ov /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww34.1/.cth_setup_files/infraConfig_cbheitho_15006_096524285.cth -ward /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww34.1 -x 'source /p/hdk/cad/eou_utils/22.01.005/bin/setup_r2g' -cfg gnr.cth
// FUSIONCOMPILER_DIR  : /p/hdk/cad/fusioncompiler/S-2021.06-SP5-T-20220702
// ivar(tech,ndm_tech_file)       : /p/hdk/cad/pdk/pdk764_r0.4HP3_22ww20.1/apr/synopsys/tech/m17_6x_2ya_2yb_2yc_2yd_1ye_1ga_mim3x_1gb__bumpp/g1m_8dg_50pp_tp4/p1276_icc2.tf
// HOST              : sccj020229.sc.intel.com
// PROCEDURE         : ::collgen::fc::write_shell_netlist non_pg_shell miscp_core /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww34.1/runs/cpu_tile/1276.4/rtlfp/collateral/td/miscp_core ./scratch
// PROC_SOURCE       : /nfs/site/disks/dcsg_0149/cbheitho/cpu_tile_ww34.1/src/cpu_tile/1276.4/rtlfp/scripts/rtlfp_block_overrides/collgen_overrides.tcl
//                   :
// COMMENT           : Shell only Non PG netlist
// WRITE_RUNTIME     : 00:00:00
//-------------------------------------------------------------------


module miscp_core ( core_c2u_dfx_view_digital , 
    cv_visa_x8clk_visaSpRt_serial_cfg_in_001_to_core , 
    cv_visa_x8clk_visaSpRt_serial_cfg_in_001_to_fivr , uscan_edt_update , 
    uscan_mode , uscan_scanclk , uscan_state , 
    core_dtfr_intf_port_DTFA_ACTIVE , core_dtfr_intf_port_DTFA_CREDIT , 
    core_dtfr_intf_port_DTFA_SYNC , core_dtfr_intf_port_DTFA_DATA , 
    core_dtfr_intf_port_DTFA_HEADER , core_dtfr_intf_port_DTFA_VALID , 
    clk_ref400_adop_clkout_miscp_core , 
    clk_ref400_gnr_pdop_divrst_miscp_core_init , 
    clk_rscclk_cv_adop_miscp_core_clkin , clk_x8clk_adop_miscp_sc_clkout , 
    core_c2u_dfx_dtf_dnstream_data , core_c2u_dfx_dtf_dnstream_header , 
    core_c2u_dfx_dtf_dnstream_valid , core_c2u_dfx_spare_out , 
    core_flop_cri_addr , core_flop_cri_addvalid , core_flop_cri_rw , 
    core_flop_cri_writedata , core_gpsb_clkreqack_lpbk_clkreq , 
    core_pmsb_clkreqack_lpbk_clkreq , 
    cpu_bot_secure_buffer_fdfx_earlyboot_exit , 
    cpu_bot_secure_buffer_fdfx_policy_update , 
    cpu_bot_secure_buffer_fdfx_secure_policy_3_0 , 
    cpu_bot_stf_buf_stf2_clk_in , cpu_bot_stf_buf_stf2_rst_in , 
    cpu_bot_tca_shub_fstf_pid_strap_2_0 , 
    cpu_bot_tca_tap_ADDRESS_EXTENDER_DYNAMIC_ADDRESS_core_address_driver_in_6_0 , 
    cpu_bot_tca_tap_TCK , cpu_bot_tca_tap_TDI , cpu_bot_tca_tap_TMS , 
    cpu_bot_tca_tap_TRST_B , cpu_bot_tca_tap_XI_CORE_SGL_CORE_IP_TAP_tdo_out , 
    cpu_bot_tca_tap_XI_CORE_SGL_CORE_IP_TAP_tdoen_out , 
    cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_tdo_out , 
    cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_tdoen_out , 
    cpu_bot_tca_tap_address_driver_in_15_0 , 
    cpu_bot_tca_ult_XI_FIVR_FIVRHIP_USC_uscan_so_4_0 , 
    cv_visa_x8clk_visaRt_lane_out_to_miscp_core_dfd_cv_wrap_cv_visa_x8clk , 
    cv_visa_x8clk_visaRt_serial_cfg_in_to_miscp_core_dfd_cv_wrap_cv_visa_x8clk_rptr_cv_x8clk , 
    cv_visa_x8clk_visaRt_serial_rd_data_out_to_miscp_core_dfd_cv_wrap_cv_visa_x8clk , 
    cv_visa_x8clk_visaRt_serial_rd_data_out_to_miscp_core_dfd_cv_wrap_cv_visa_x8clk_1 , 
    cv_visa_x8clk_visaRt_ss_clk_out_to_miscp_core_dfd_cv_wrap_cv_visa_x8clk , 
    cv_visa_x8clk_visaRt_ss_clk_out_to_miscp_core_dfd_cv_wrap_cv_visa_x8clk_1 , 
    cv_visa_x8clk_visaSpRt_lane_out_001 , 
    cv_visa_x8clk_visaSpRt_lane_out_002 , dfd_glue_logic_cv_dtfb_clkreq , 
    dfd_tfb1_cv_tfb_next_trig_in , dfd_tfg_cv_reset_b , 
    dfd_tfg_cv_tfb_upstream_in , dtfa_rst_b , fivr_flop_cri_readdata , 
    fivr_flop_cri_trdy , rstw_atom_isa_rv_cfc_clk_lock , 
    rstw_atom_isa_rv_didt_delay_strap , rstw_atom_isa_rv_pma_config_ack , 
    rstw_atom_isa_rv_reset_bus , rstw_atom_isa_rv_rst_b , 
    rstw_atom_isa_rv_rstbus_parity , rstw_atom_isa_rv_rstbus_valid , 
    rstw_atom_isa_rv_soc_wake_ack , stf_bot_child_rpt2_pstf_ring_pkt_41_0 , 
    stf_bot_rpt0_pstf_ring_pkt_41_0 , strap_cpu_tile_portid_inst_num , 
    vcfc_pwrgood_iso_b_cv , vinf_pwrgood_rst_b_cv , xi_ft_mimic_clk_bclk0 , 
    xi_ft_mimic_clk_bclk1 , xi_ft_mimic_clk_fivrclk , 
    xi_ft_mimic_clk_xtalclk_adop_out , core_gpsb_clkreqack_lpbk_clkack , 
    core_pmsb_clkreqack_lpbk_clkack , core_u2c_dfx_config_restart , 
    core_u2c_dfx_dtf_upstream_active , core_u2c_dfx_dtf_upstream_credit , 
    core_u2c_dfx_dtf_upstream_sync , core_u2c_dfx_earlyboot_exit , 
    core_u2c_dfx_fstf_pid_strap , core_u2c_dfx_policy_update , 
    core_u2c_dfx_pstf_clk , core_u2c_dfx_pstf_reset_b , 
    core_u2c_dfx_secure_policy , core_u2c_dfx_tap_slvid_strap , 
    cpu_bot_tca_tap_TDO , cpu_bot_tca_tap_TDOEN , 
    cpu_bot_tca_tap_XI_CORE_SGL_CORE_IP_TAP_tclk_out , 
    cpu_bot_tca_tap_XI_CORE_SGL_CORE_IP_TAP_tdi_out , 
    cpu_bot_tca_tap_XI_CORE_SGL_CORE_IP_TAP_tms_out , 
    cpu_bot_tca_tap_XI_CORE_SGL_CORE_IP_TAP_trstb_out , 
    cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_idcode_driver_out , 
    cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_tclk_out , 
    cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_tdi_out , 
    cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_tms_out , 
    cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_trstb_out , 
    cpu_bot_tca_tap_visa_all_dis , cpu_bot_tca_tap_visa_customer_dis , 
    cpu_bot_tca_ult_XI_FIVR_FIVRHIP_USC_uscan_si_4_0 , 
    cv_visa_x8clk_visaRt_lane_out_from_miscp_core_dfd_cv_wrap_cv_visa_x8clk_rptr_cv_x8clk , 
    cv_visa_x8clk_visaRt_lane_valid_out_from_miscp_core_dfd_cv_wrap_cv_visa_x8clk_rptr_cv_x8clk , 
    cv_visa_x8clk_visaRt_serial_rd_data_out_from_miscp_core_dfd_cv_wrap_cv_visa_x8clk_rptr_cv_x8clk , 
    cv_visa_x8clk_visaSpRt_serial_cfg_in_002 , 
    cv_visa_x8clk_visaSpRt_serial_cfg_in_003 , dfd_tfb1_cv_tfb_next_trig_out , 
    dfd_tfg_cv_tfb_dnstream_out , dfd_vpm0_cv_outmux , dfd_vpm1_cv_outmux , 
    fivr_i_aon_x1_clk , fivr_i_dfxsecure_feature_en , fivr_i_fci_x4_clk , 
    fivr_i_pwm_clk , flop_core_cri_readdata , flop_core_cri_trdy , 
    flop_fivr_cri_addr , flop_fivr_cri_addvalid , flop_fivr_cri_rw , 
    flop_fivr_cri_writedata , rstw_atom_isa_dr_gp_side_rst_b , 
    rstw_atom_isa_dr_pm_side_rst_b , rstw_atom_isa_dr_pma_config_req , 
    rstw_atom_isa_dr_prim_rst_b , rstw_atom_isa_dr_reset_err_out , 
    rstw_atom_isa_dr_rstcmd_ack , rstw_atom_isa_dr_soc_wake_req , 
    rstw_atom_isa_dr_stall_idi_credit_exchg , 
    rstw_atom_isa_dr_stall_ucode_first_fetch , 
    rstw_atom_isa_dr_vcfc_pwrgood_rst_b , sgl_clk_bypassclk , 
    stf_bot_child_rpt1_nstf_ring_pkt_41_0 , stf_bot_rpt1_nstf_ring_pkt_41_0 , 
    u2c_dfx_spare_untimed_zyxfxh , 
    xi_cv_straps_shim_core_fuse_controller_portid_strap , 
    xi_cv_straps_shim_core_gpsb_event_portid_strap , 
    xi_cv_straps_shim_core_gpsb_pma_portid_strap , 
    xi_cv_straps_shim_core_gpsb_punit_portid_strap , 
    xi_cv_straps_shim_core_pmsb_pma_portid_strap , 
    xi_cv_straps_shim_core_pmsb_punit_portid_strap , 
    xi_ft_mimic_core_i_clk_bclk0 , xi_ft_mimic_core_i_clk_dtf , 
    xi_ft_mimic_core_i_clk_sbclk , xi_ft_mimic_core_i_clk_xtalclk , 
    xi_ft_mimic_sgl_i_clk_pllrefclk , xi_x4clk_usync_gen_usync , 
    llcsf_wrap_sgl_clk_uclk__FEEDTHRU_0 , 
    llcsf_wrap_sgl_clk_uclk__FEEDTHRU_1 , 
    llcsf_wrap_u2c_dfx_gasket_si_fsxfxh__FEEDTHRU_0 , 
    llcsf_wrap_u2c_dfx_gasket_si_fsxfxh__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_SPARE__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_SPARE__FEEDTHRU_1 , 
    llcsf_wrap_llcsf_s_tiehi_u2c_cck_uclkusync_fuxfxh__FEEDTHRU_0 , 
    llcsf_wrap_llcsf_s_tiehi_u2c_cck_uclkusync_fuxfxh__FEEDTHRU_1 , 
    llcsf_wrap_llcsf_s_tiehi_u2c_fil_clkack_fuxfxh__FEEDTHRU_0 , 
    llcsf_wrap_llcsf_s_tiehi_u2c_fil_clkack_fuxfxh__FEEDTHRU_1 , 
    llcsf_wrap_llc_s_dft_stub_arrayfrz_out__FEEDTHRU_0 , 
    llcsf_wrap_llc_s_dft_stub_arrayfrz_out__FEEDTHRU_1 , 
    llcsf_wrap_llc_s_usc_fscan_core_shiften_rtl__FEEDTHRU_0 , 
    llcsf_wrap_llc_s_usc_fscan_core_shiften_rtl__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRPARITY__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRPARITY__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_PRE_1_0__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_PRE_1_0__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_OPCODE__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_OPCODE__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_SPARE__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_SPARE__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_SPARE__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_SPARE__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_GO_ERR__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_GO_ERR__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_C2U_REQ_CREDIT_RETURN__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_C2U_REQ_CREDIT_RETURN__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_PARITY__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_PARITY__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_POISON__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_POISON__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_C2U_DATA_CREDIT_RETURN__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_C2U_DATA_CREDIT_RETURN__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_C2U_RSP_CREDIT_RETURN__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_C2U_RSP_CREDIT_RETURN__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CHUNKVALID__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CHUNKVALID__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_data_poison_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_data_poison_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_data_dataparity_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_data_dataparity_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_data_fullline_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_data_fullline_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_data_irdy_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_data_irdy_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_data_spare_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_data_spare_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_opgrp_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_opgrp_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_nontemporal_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_nontemporal_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_irdy_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_irdy_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_topology_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_topology_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_rsp_irdy_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_rsp_irdy_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_rsp_monitorexist_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_rsp_monitorexist_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_rsp_spare_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_rsp_spare_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_selfsnp_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_selfsnp_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_addrparity_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_addrparity_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_req_cachenear_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_req_cachenear_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_credit_ret_req_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_credit_ret_req_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_credit_ret_rsp_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_credit_ret_rsp_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_data_bogus_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_data_bogus_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_credit_ret_data_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_credit_ret_data_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_data_byteenparity_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_data_byteenparity_funfwh__FEEDTHRU_1 , 
    cv_top_xi_core_c2u_data_chunkvalid_funfwh__FEEDTHRU_0 , 
    cv_top_xi_core_c2u_data_chunkvalid_funfwh__FEEDTHRU_1 , 
    cv_top_c2u_req_lpid__FEEDTHRU_0 , cv_top_c2u_req_lpid__FEEDTHRU_1 , 
    cv_top_c2u_dfx_gasket_so_zsnfwh__FEEDTHRU_0 , 
    cv_top_c2u_dfx_gasket_so_zsnfwh__FEEDTHRU_1 , 
    cv_top_c2u_req_cqid__FEEDTHRU_0 , cv_top_c2u_req_cqid__FEEDTHRU_1 , 
    cv_top_core_c2u_sticky_fatalerr__FEEDTHRU_0 , 
    cv_top_core_c2u_sticky_fatalerr__FEEDTHRU_1 , 
    cv_top_core_c2u_strap_datahdrsep__FEEDTHRU_0 , 
    cv_top_core_c2u_strap_datahdrsep__FEEDTHRU_1 , 
    cv_top_core_c2u_dfx_prb_req_out__FEEDTHRU_0 , 
    cv_top_core_c2u_dfx_prb_req_out__FEEDTHRU_1 , 
    rstw_atom_isa_dr_pm_side_rst_b__FEEDTHRU_1 , 
    cv_visa_x8clk_visaSpRt_serial_cfg_in_003__FEEDTHRU_1 , 
    cv_visa_x8clk_visaSpRt_serial_cfg_in_002__FEEDTHRU_1 , 
    cv_top_core_c2u_strap_version__FEEDTHRU_0 , 
    cv_top_core_c2u_strap_version__FEEDTHRU_1 , 
    cv_top_core_c2u_strap_parity__FEEDTHRU_0 , 
    cv_top_core_c2u_strap_parity__FEEDTHRU_1 , 
    cv_top_fivr_o_vrci_vr_settle__FEEDTHRU_0 , 
    cv_top_fivr_o_vrci_vr_settle__FEEDTHRU_1 , 
    cv_top_fivr_o_vrci_event__FEEDTHRU_0 , 
    cv_top_fivr_o_vrci_event__FEEDTHRU_1 , 
    cv_top_fivr_o_vrci_alert__FEEDTHRU_0 , 
    cv_top_fivr_o_vrci_alert__FEEDTHRU_1 , 
    cv_top_fivr_o_fivr_vout_pwrgood_rst_b__FEEDTHRU_0 , 
    cv_top_fivr_o_fivr_vout_pwrgood_rst_b__FEEDTHRU_1 , 
    cv_top_fivr_o_fivr_fuse_pull_req__FEEDTHRU_0 , 
    cv_top_fivr_o_fivr_fuse_pull_req__FEEDTHRU_1 , 
    c2u_dfx_prdy_zxnfwl__FEEDTHRU_0 , c2u_dfx_prdy_zxnfwl__FEEDTHRU_1 , 
    u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_0 , 
    u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_1 , 
    cbox_core_u2c_strap_version__FEEDTHRU_0 , 
    cbox_core_u2c_strap_version__FEEDTHRU_1 , vhdc_pd_pwrgood__FEEDTHRU_0 , 
    vhdc_pd_pwrgood__FEEDTHRU_1 , vcfc_pwrgood_iso_b_cv__FEEDTHRU_1 , 
    cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_0 , 
    cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_1 , 
    core_gpsb_intf_agent_tnpcup__FEEDTHRU_0 , 
    core_gpsb_intf_agent_tnpcup__FEEDTHRU_1 , 
    core_gpsb_intf_agent_tnpput__FEEDTHRU_0 , 
    core_gpsb_intf_agent_tnpput__FEEDTHRU_1 , 
    core_pmsb_intf_agent_side_ism_fabric__FEEDTHRU_0 , 
    core_pmsb_intf_agent_side_ism_fabric__FEEDTHRU_1 , 
    core_pmsb_intf_agent_side_ism_agent__FEEDTHRU_0 , 
    core_pmsb_intf_agent_side_ism_agent__FEEDTHRU_1 , 
    core_gpsb_intf_agent_tparity__FEEDTHRU_0 , 
    core_gpsb_intf_agent_tparity__FEEDTHRU_1 , 
    core_gpsb_intf_agent_tpayload__FEEDTHRU_0 , 
    core_gpsb_intf_agent_tpayload__FEEDTHRU_1 , 
    core_pmsb_intf_agent_teom__FEEDTHRU_0 , 
    core_pmsb_intf_agent_teom__FEEDTHRU_1 , 
    core_pmsb_intf_agent_tnpcup__FEEDTHRU_0 , 
    core_pmsb_intf_agent_tnpcup__FEEDTHRU_1 , 
    core_pmsb_intf_agent_tnpput__FEEDTHRU_0 , 
    core_pmsb_intf_agent_tnpput__FEEDTHRU_1 , 
    core_pmsb_intf_agent_tparity__FEEDTHRU_0 , 
    core_pmsb_intf_agent_tparity__FEEDTHRU_1 , 
    core_pmsb_intf_agent_tpayload__FEEDTHRU_0 , 
    core_pmsb_intf_agent_tpayload__FEEDTHRU_1 , 
    core_pmsb_intf_agent_mpayload__FEEDTHRU_0 , 
    core_pmsb_intf_agent_mpayload__FEEDTHRU_1 , 
    core_pmsb_intf_agent_mpccup__FEEDTHRU_0 , 
    core_pmsb_intf_agent_mpccup__FEEDTHRU_1 , 
    core_pmsb_intf_agent_mpcput__FEEDTHRU_0 , 
    core_pmsb_intf_agent_mpcput__FEEDTHRU_1 , 
    core_pmsb_intf_agent_mnpcup__FEEDTHRU_0 , 
    core_pmsb_intf_agent_mnpcup__FEEDTHRU_1 , 
    core_gpsb_intf_agent_mpayload__FEEDTHRU_0 , 
    core_gpsb_intf_agent_mpayload__FEEDTHRU_1 , 
    core_gpsb_intf_agent_side_ism_agent__FEEDTHRU_0 , 
    core_gpsb_intf_agent_side_ism_agent__FEEDTHRU_1 , 
    core_gpsb_intf_agent_side_ism_fabric__FEEDTHRU_0 , 
    core_gpsb_intf_agent_side_ism_fabric__FEEDTHRU_1 , 
    core_pmsb_intf_agent_meom__FEEDTHRU_0 , 
    core_pmsb_intf_agent_meom__FEEDTHRU_1 , 
    core_pll_catastheat_b__FEEDTHRU_0 , core_pll_catastheat_b__FEEDTHRU_1 , 
    core_gpsb_intf_agent_teom__FEEDTHRU_0 , 
    core_gpsb_intf_agent_teom__FEEDTHRU_1 , 
    core_pmsb_intf_agent_mnpput__FEEDTHRU_0 , 
    core_pmsb_intf_agent_mnpput__FEEDTHRU_1 , 
    core_pmsb_intf_agent_mparity__FEEDTHRU_0 , 
    core_pmsb_intf_agent_mparity__FEEDTHRU_1 , 
    core_gpsb_intf_agent_mpcput__FEEDTHRU_0 , 
    core_gpsb_intf_agent_mpcput__FEEDTHRU_1 , 
    core_gpsb_intf_agent_mpccup__FEEDTHRU_0 , 
    core_gpsb_intf_agent_mpccup__FEEDTHRU_1 , 
    core_gpsb_intf_agent_mnpput__FEEDTHRU_0 , 
    core_gpsb_intf_agent_mnpput__FEEDTHRU_1 , 
    core_gpsb_intf_agent_mnpcup__FEEDTHRU_0 , 
    core_gpsb_intf_agent_mnpcup__FEEDTHRU_1 , 
    core_gpsb_intf_agent_meom__FEEDTHRU_0 , 
    core_gpsb_intf_agent_meom__FEEDTHRU_1 , 
    core_gpsb_intf_agent_tpcput__FEEDTHRU_0 , 
    core_gpsb_intf_agent_tpcput__FEEDTHRU_1 , core_gpsb_side_pok__FEEDTHRU_0 , 
    core_gpsb_side_pok__FEEDTHRU_1 , core_gpsb_intf_agent_tpccup__FEEDTHRU_0 , 
    core_gpsb_intf_agent_tpccup__FEEDTHRU_1 , 
    core_gpsb_intf_agent_mparity__FEEDTHRU_0 , 
    core_gpsb_intf_agent_mparity__FEEDTHRU_1 , core_ckcfc_gate__FEEDTHRU_0 , 
    core_ckcfc_gate__FEEDTHRU_1 , 
    core_droop_throttle_trigger_tocore__FEEDTHRU_0 , 
    core_droop_throttle_trigger_tocore__FEEDTHRU_1 , 
    core_u2c_dfx_prb_req_in__FEEDTHRU_0 , 
    core_u2c_dfx_prb_req_in__FEEDTHRU_1 , 
    core_fast_throttle_trigger__FEEDTHRU_0 , 
    core_fast_throttle_trigger__FEEDTHRU_1 , 
    core_pmsb_intf_agent_tpccup__FEEDTHRU_0 , 
    core_pmsb_intf_agent_tpccup__FEEDTHRU_1 , 
    core_pmsb_intf_agent_tpcput__FEEDTHRU_0 , 
    core_pmsb_intf_agent_tpcput__FEEDTHRU_1 , core_pmsb_side_pok__FEEDTHRU_0 , 
    core_pmsb_side_pok__FEEDTHRU_1 , core_therm_cattrip_in__FEEDTHRU_0 , 
    core_therm_cattrip_in__FEEDTHRU_1 , core_therm_cattrip_out__FEEDTHRU_0 , 
    core_therm_cattrip_out__FEEDTHRU_1 , core_time_sync_serial__FEEDTHRU_0 , 
    core_time_sync_serial__FEEDTHRU_1 , 
    core_u2c_dfx_prb_mode_exit__FEEDTHRU_0 , 
    core_u2c_dfx_prb_mode_exit__FEEDTHRU_1 , fivr_dig_prb_in__FEEDTHRU_0 , 
    fivr_dig_prb_in__FEEDTHRU_1 , fivr_dig_prb_out__FEEDTHRU_0 , 
    fivr_dig_prb_out__FEEDTHRU_1 , fivr_dig_prb_byp_in__FEEDTHRU_0 , 
    fivr_dig_prb_byp_in__FEEDTHRU_1 , dtfa_rst_b__FEEDTHRU_1 , 
    miscp_sc_cpu_top_tca_tap_array_frz_en__FEEDTHRU_0 , 
    miscp_sc_cpu_top_tca_tap_array_frz_en__FEEDTHRU_1 , 
    fivr_fsta_trigev__FEEDTHRU_0 , fivr_fsta_trigev__FEEDTHRU_1 , 
    i_fivr_pwrdwn_b__FEEDTHRU_0 , i_fivr_pwrdwn_b__FEEDTHRU_1 , 
    i_fivr_pwm_clk_valid__FEEDTHRU_0 , i_fivr_pwm_clk_valid__FEEDTHRU_1 , 
    vin_pwrgood_rst_b__FEEDTHRU_0 , vin_pwrgood_rst_b__FEEDTHRU_1 , 
    vin_pwrgood_iso_b__FEEDTHRU_0 , vin_pwrgood_iso_b__FEEDTHRU_1 , 
    ras_cpu_tile_fivr_o_vrci_event__FEEDTHRU_0 , 
    ras_cpu_tile_fivr_o_vrci_event__FEEDTHRU_1 , 
    fivr_i_bgr_good_rst_b__FEEDTHRU_0 , fivr_i_bgr_good_rst_b__FEEDTHRU_1 , 
    vinf_pwrgood_iso_b__FEEDTHRU_0 , vinf_pwrgood_iso_b__FEEDTHRU_1 , 
    vinf_pwrgood_iso_b__FEEDTHRU_2 , vinf_pwrgood_rst_b_cv__FEEDTHRU_1 , 
    vinf_pwrgood_rst_b_cv__FEEDTHRU_2 , vinf_pwrgood_rst_b_cv__FEEDTHRU_3 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_VALID__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_VALID__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_VALID__FEEDTHRU_2 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_VALID__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_VALID__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_VALID__FEEDTHRU_2 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_VALID__FEEDTHRU_0 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_VALID__FEEDTHRU_1 , 
    llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_VALID__FEEDTHRU_2 , 
    \core_physical_group_id_strap[6] ) ;
input  [1:0] core_c2u_dfx_view_digital ;
output cv_visa_x8clk_visaSpRt_serial_cfg_in_001_to_core ;
output cv_visa_x8clk_visaSpRt_serial_cfg_in_001_to_fivr ;
output uscan_edt_update ;
output uscan_mode ;
output uscan_scanclk ;
output uscan_state ;
input  core_dtfr_intf_port_DTFA_ACTIVE ;
input  core_dtfr_intf_port_DTFA_CREDIT ;
input  core_dtfr_intf_port_DTFA_SYNC ;
output [63:0] core_dtfr_intf_port_DTFA_DATA ;
output [24:0] core_dtfr_intf_port_DTFA_HEADER ;
output core_dtfr_intf_port_DTFA_VALID ;
input  clk_ref400_adop_clkout_miscp_core ;
input  clk_ref400_gnr_pdop_divrst_miscp_core_init ;
input  clk_rscclk_cv_adop_miscp_core_clkin ;
input  clk_x8clk_adop_miscp_sc_clkout ;
input  [15:0] core_c2u_dfx_dtf_dnstream_data ;
input  [6:0] core_c2u_dfx_dtf_dnstream_header ;
input  core_c2u_dfx_dtf_dnstream_valid ;
input  [1:0] core_c2u_dfx_spare_out ;
input  [15:0] core_flop_cri_addr ;
input  core_flop_cri_addvalid ;
input  core_flop_cri_rw ;
input  [7:0] core_flop_cri_writedata ;
input  core_gpsb_clkreqack_lpbk_clkreq ;
input  core_pmsb_clkreqack_lpbk_clkreq ;
input  cpu_bot_secure_buffer_fdfx_earlyboot_exit ;
input  cpu_bot_secure_buffer_fdfx_policy_update ;
input  [3:0] cpu_bot_secure_buffer_fdfx_secure_policy_3_0 ;
input  cpu_bot_stf_buf_stf2_clk_in ;
input  cpu_bot_stf_buf_stf2_rst_in ;
input  [2:0] cpu_bot_tca_shub_fstf_pid_strap_2_0 ;
input  [6:0] cpu_bot_tca_tap_ADDRESS_EXTENDER_DYNAMIC_ADDRESS_core_address_driver_in_6_0 ;
input  cpu_bot_tca_tap_TCK ;
input  cpu_bot_tca_tap_TDI ;
input  cpu_bot_tca_tap_TMS ;
input  cpu_bot_tca_tap_TRST_B ;
input  cpu_bot_tca_tap_XI_CORE_SGL_CORE_IP_TAP_tdo_out ;
input  cpu_bot_tca_tap_XI_CORE_SGL_CORE_IP_TAP_tdoen_out ;
input  cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_tdo_out ;
input  cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_tdoen_out ;
input  [15:0] cpu_bot_tca_tap_address_driver_in_15_0 ;
input  [4:0] cpu_bot_tca_ult_XI_FIVR_FIVRHIP_USC_uscan_so_4_0 ;
input  [15:0] cv_visa_x8clk_visaRt_lane_out_to_miscp_core_dfd_cv_wrap_cv_visa_x8clk ;
input  [2:0] cv_visa_x8clk_visaRt_serial_cfg_in_to_miscp_core_dfd_cv_wrap_cv_visa_x8clk_rptr_cv_x8clk ;
input  cv_visa_x8clk_visaRt_serial_rd_data_out_to_miscp_core_dfd_cv_wrap_cv_visa_x8clk ;
input  cv_visa_x8clk_visaRt_serial_rd_data_out_to_miscp_core_dfd_cv_wrap_cv_visa_x8clk_1 ;
input  [1:0] cv_visa_x8clk_visaRt_ss_clk_out_to_miscp_core_dfd_cv_wrap_cv_visa_x8clk ;
input  [1:0] cv_visa_x8clk_visaRt_ss_clk_out_to_miscp_core_dfd_cv_wrap_cv_visa_x8clk_1 ;
input  [7:0] cv_visa_x8clk_visaSpRt_lane_out_001 ;
input  [7:0] cv_visa_x8clk_visaSpRt_lane_out_002 ;
input  dfd_glue_logic_cv_dtfb_clkreq ;
input  [3:0] dfd_tfb1_cv_tfb_next_trig_in ;
input  dfd_tfg_cv_reset_b ;
input  [3:0] dfd_tfg_cv_tfb_upstream_in ;
input  dtfa_rst_b ;
input  [7:0] fivr_flop_cri_readdata ;
input  fivr_flop_cri_trdy ;
input  rstw_atom_isa_rv_cfc_clk_lock ;
input  [7:0] rstw_atom_isa_rv_didt_delay_strap ;
input  rstw_atom_isa_rv_pma_config_ack ;
input  [31:0] rstw_atom_isa_rv_reset_bus ;
input  rstw_atom_isa_rv_rst_b ;
input  rstw_atom_isa_rv_rstbus_parity ;
input  rstw_atom_isa_rv_rstbus_valid ;
input  rstw_atom_isa_rv_soc_wake_ack ;
input  [41:0] stf_bot_child_rpt2_pstf_ring_pkt_41_0 ;
input  [41:0] stf_bot_rpt0_pstf_ring_pkt_41_0 ;
input  [7:0] strap_cpu_tile_portid_inst_num ;
input  vcfc_pwrgood_iso_b_cv ;
input  vinf_pwrgood_rst_b_cv ;
input  xi_ft_mimic_clk_bclk0 ;
input  xi_ft_mimic_clk_bclk1 ;
input  xi_ft_mimic_clk_fivrclk ;
input  xi_ft_mimic_clk_xtalclk_adop_out ;
output core_gpsb_clkreqack_lpbk_clkack ;
output core_pmsb_clkreqack_lpbk_clkack ;
output core_u2c_dfx_config_restart ;
output core_u2c_dfx_dtf_upstream_active ;
output core_u2c_dfx_dtf_upstream_credit ;
output core_u2c_dfx_dtf_upstream_sync ;
output core_u2c_dfx_earlyboot_exit ;
output [9:0] core_u2c_dfx_fstf_pid_strap ;
output core_u2c_dfx_policy_update ;
output core_u2c_dfx_pstf_clk ;
output core_u2c_dfx_pstf_reset_b ;
output [3:0] core_u2c_dfx_secure_policy ;
output [31:0] core_u2c_dfx_tap_slvid_strap ;
output cpu_bot_tca_tap_TDO ;
output cpu_bot_tca_tap_TDOEN ;
output cpu_bot_tca_tap_XI_CORE_SGL_CORE_IP_TAP_tclk_out ;
output cpu_bot_tca_tap_XI_CORE_SGL_CORE_IP_TAP_tdi_out ;
output cpu_bot_tca_tap_XI_CORE_SGL_CORE_IP_TAP_tms_out ;
output cpu_bot_tca_tap_XI_CORE_SGL_CORE_IP_TAP_trstb_out ;
output [15:0] cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_idcode_driver_out ;
output cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_tclk_out ;
output cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_tdi_out ;
output cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_tms_out ;
output cpu_bot_tca_tap_XI_FIVR_FIVRHIP_STAP_VCCINF_trstb_out ;
output cpu_bot_tca_tap_visa_all_dis ;
output cpu_bot_tca_tap_visa_customer_dis ;
output [4:0] cpu_bot_tca_ult_XI_FIVR_FIVRHIP_USC_uscan_si_4_0 ;
output [15:0] cv_visa_x8clk_visaRt_lane_out_from_miscp_core_dfd_cv_wrap_cv_visa_x8clk_rptr_cv_x8clk ;
output [1:0] cv_visa_x8clk_visaRt_lane_valid_out_from_miscp_core_dfd_cv_wrap_cv_visa_x8clk_rptr_cv_x8clk ;
output cv_visa_x8clk_visaRt_serial_rd_data_out_from_miscp_core_dfd_cv_wrap_cv_visa_x8clk_rptr_cv_x8clk ;
output cv_visa_x8clk_visaSpRt_serial_cfg_in_002 ;
output cv_visa_x8clk_visaSpRt_serial_cfg_in_003 ;
output [3:0] dfd_tfb1_cv_tfb_next_trig_out ;
output [3:0] dfd_tfg_cv_tfb_dnstream_out ;
output dfd_vpm0_cv_outmux ;
output dfd_vpm1_cv_outmux ;
output fivr_i_aon_x1_clk ;
output fivr_i_dfxsecure_feature_en ;
output fivr_i_fci_x4_clk ;
output fivr_i_pwm_clk ;
output [7:0] flop_core_cri_readdata ;
output flop_core_cri_trdy ;
output [15:0] flop_fivr_cri_addr ;
output flop_fivr_cri_addvalid ;
output flop_fivr_cri_rw ;
output [7:0] flop_fivr_cri_writedata ;
output rstw_atom_isa_dr_gp_side_rst_b ;
output rstw_atom_isa_dr_pm_side_rst_b ;
output rstw_atom_isa_dr_pma_config_req ;
output rstw_atom_isa_dr_prim_rst_b ;
output rstw_atom_isa_dr_reset_err_out ;
output rstw_atom_isa_dr_rstcmd_ack ;
output rstw_atom_isa_dr_soc_wake_req ;
output rstw_atom_isa_dr_stall_idi_credit_exchg ;
output rstw_atom_isa_dr_stall_ucode_first_fetch ;
output rstw_atom_isa_dr_vcfc_pwrgood_rst_b ;
output sgl_clk_bypassclk ;
output [41:0] stf_bot_child_rpt1_nstf_ring_pkt_41_0 ;
output [41:0] stf_bot_rpt1_nstf_ring_pkt_41_0 ;
output [1:0] u2c_dfx_spare_untimed_zyxfxh ;
output [7:0] xi_cv_straps_shim_core_fuse_controller_portid_strap ;
output [7:0] xi_cv_straps_shim_core_gpsb_event_portid_strap ;
output [7:0] xi_cv_straps_shim_core_gpsb_pma_portid_strap ;
output [7:0] xi_cv_straps_shim_core_gpsb_punit_portid_strap ;
output [7:0] xi_cv_straps_shim_core_pmsb_pma_portid_strap ;
output [7:0] xi_cv_straps_shim_core_pmsb_punit_portid_strap ;
output xi_ft_mimic_core_i_clk_bclk0 ;
output xi_ft_mimic_core_i_clk_dtf ;
output xi_ft_mimic_core_i_clk_sbclk ;
output xi_ft_mimic_core_i_clk_xtalclk ;
output xi_ft_mimic_sgl_i_clk_pllrefclk ;
output xi_x4clk_usync_gen_usync ;
input  llcsf_wrap_sgl_clk_uclk__FEEDTHRU_0 ;
output llcsf_wrap_sgl_clk_uclk__FEEDTHRU_1 ;
input  llcsf_wrap_u2c_dfx_gasket_si_fsxfxh__FEEDTHRU_0 ;
output llcsf_wrap_u2c_dfx_gasket_si_fsxfxh__FEEDTHRU_1 ;
input  [12:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0 ;
output [12:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1 ;
input  [1:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_SPARE__FEEDTHRU_0 ;
output [1:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_SPARE__FEEDTHRU_1 ;
input  llcsf_wrap_llcsf_s_tiehi_u2c_cck_uclkusync_fuxfxh__FEEDTHRU_0 ;
output llcsf_wrap_llcsf_s_tiehi_u2c_cck_uclkusync_fuxfxh__FEEDTHRU_1 ;
input  llcsf_wrap_llcsf_s_tiehi_u2c_fil_clkack_fuxfxh__FEEDTHRU_0 ;
output llcsf_wrap_llcsf_s_tiehi_u2c_fil_clkack_fuxfxh__FEEDTHRU_1 ;
input  llcsf_wrap_llc_s_dft_stub_arrayfrz_out__FEEDTHRU_0 ;
output llcsf_wrap_llc_s_dft_stub_arrayfrz_out__FEEDTHRU_1 ;
input  llcsf_wrap_llc_s_usc_fscan_core_shiften_rtl__FEEDTHRU_0 ;
output llcsf_wrap_llc_s_usc_fscan_core_shiften_rtl__FEEDTHRU_1 ;
input  [255:0] llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0 ;
output [255:0] llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1 ;
input  [48:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0 ;
output [48:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1 ;
input  llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRPARITY__FEEDTHRU_0 ;
output llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRPARITY__FEEDTHRU_1 ;
input  [4:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_0 ;
output [4:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_1 ;
input  [1:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_PRE_1_0__FEEDTHRU_0 ;
output [1:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_PRE_1_0__FEEDTHRU_1 ;
input  [6:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_0 ;
output [6:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_1 ;
input  [3:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_OPCODE__FEEDTHRU_0 ;
output [3:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_OPCODE__FEEDTHRU_1 ;
input  [15:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0 ;
output [15:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1 ;
input  [1:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_SPARE__FEEDTHRU_0 ;
output [1:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_SPARE__FEEDTHRU_1 ;
input  llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_SPARE__FEEDTHRU_0 ;
output llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_SPARE__FEEDTHRU_1 ;
input  [6:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_0 ;
output [6:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_1 ;
input  llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_GO_ERR__FEEDTHRU_0 ;
output llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_GO_ERR__FEEDTHRU_1 ;
input  [6:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_0 ;
output [6:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_1 ;
input  llcsf_wrap_llsip_s_idiflop_core_pld_C2U_REQ_CREDIT_RETURN__FEEDTHRU_0 ;
output llcsf_wrap_llsip_s_idiflop_core_pld_C2U_REQ_CREDIT_RETURN__FEEDTHRU_1 ;
input  [3:0] llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_PARITY__FEEDTHRU_0 ;
output [3:0] llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_PARITY__FEEDTHRU_1 ;
input  llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_POISON__FEEDTHRU_0 ;
output llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_POISON__FEEDTHRU_1 ;
input  llcsf_wrap_llsip_s_idiflop_core_pld_C2U_DATA_CREDIT_RETURN__FEEDTHRU_0 ;
output llcsf_wrap_llsip_s_idiflop_core_pld_C2U_DATA_CREDIT_RETURN__FEEDTHRU_1 ;
input  llcsf_wrap_llsip_s_idiflop_core_pld_C2U_RSP_CREDIT_RETURN__FEEDTHRU_0 ;
output llcsf_wrap_llsip_s_idiflop_core_pld_C2U_RSP_CREDIT_RETURN__FEEDTHRU_1 ;
input  [3:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CHUNKVALID__FEEDTHRU_0 ;
output [3:0] llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CHUNKVALID__FEEDTHRU_1 ;
input  [255:0] cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0 ;
output [255:0] cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1 ;
input  [12:0] cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0 ;
output [12:0] cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_data_poison_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_data_poison_funfwh__FEEDTHRU_1 ;
input  [3:0] cv_top_xi_core_c2u_data_dataparity_funfwh__FEEDTHRU_0 ;
output [3:0] cv_top_xi_core_c2u_data_dataparity_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_data_fullline_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_data_fullline_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_data_irdy_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_data_irdy_funfwh__FEEDTHRU_1 ;
input  [1:0] cv_top_xi_core_c2u_data_spare_funfwh__FEEDTHRU_0 ;
output [1:0] cv_top_xi_core_c2u_data_spare_funfwh__FEEDTHRU_1 ;
input  [9:0] cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_0 ;
output [9:0] cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_1 ;
input  [5:0] cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_0 ;
output [5:0] cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_1 ;
input  [1:0] cv_top_xi_core_c2u_req_opgrp_funfwh__FEEDTHRU_0 ;
output [1:0] cv_top_xi_core_c2u_req_opgrp_funfwh__FEEDTHRU_1 ;
input  [1:0] cv_top_xi_core_c2u_req_nontemporal_funfwh__FEEDTHRU_0 ;
output [1:0] cv_top_xi_core_c2u_req_nontemporal_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_req_irdy_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_req_irdy_funfwh__FEEDTHRU_1 ;
input  [4:0] cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_0 ;
output [4:0] cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_1 ;
input  [6:0] cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_0 ;
output [6:0] cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_1 ;
input  [5:0] cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_0 ;
output [5:0] cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_1 ;
input  [4:0] cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_0 ;
output [4:0] cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_1 ;
input  [3:0] cv_top_xi_core_c2u_req_topology_funfwh__FEEDTHRU_0 ;
output [3:0] cv_top_xi_core_c2u_req_topology_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_rsp_irdy_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_rsp_irdy_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_rsp_monitorexist_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_rsp_monitorexist_funfwh__FEEDTHRU_1 ;
input  [7:0] cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_0 ;
output [7:0] cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_1 ;
input  [1:0] cv_top_xi_core_c2u_rsp_spare_funfwh__FEEDTHRU_0 ;
output [1:0] cv_top_xi_core_c2u_rsp_spare_funfwh__FEEDTHRU_1 ;
input  [12:0] cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0 ;
output [12:0] cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_req_selfsnp_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_req_selfsnp_funfwh__FEEDTHRU_1 ;
input  [7:0] cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_0 ;
output [7:0] cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_1 ;
input  [51:0] cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0 ;
output [51:0] cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_req_addrparity_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_req_addrparity_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_req_cachenear_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_req_cachenear_funfwh__FEEDTHRU_1 ;
input  [31:0] cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0 ;
output [31:0] cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_credit_ret_req_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_credit_ret_req_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_credit_ret_rsp_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_credit_ret_rsp_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_data_bogus_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_data_bogus_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_credit_ret_data_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_credit_ret_data_funfwh__FEEDTHRU_1 ;
input  cv_top_xi_core_c2u_data_byteenparity_funfwh__FEEDTHRU_0 ;
output cv_top_xi_core_c2u_data_byteenparity_funfwh__FEEDTHRU_1 ;
input  [3:0] cv_top_xi_core_c2u_data_chunkvalid_funfwh__FEEDTHRU_0 ;
output [3:0] cv_top_xi_core_c2u_data_chunkvalid_funfwh__FEEDTHRU_1 ;
input  [1:0] cv_top_c2u_req_lpid__FEEDTHRU_0 ;
output [1:0] cv_top_c2u_req_lpid__FEEDTHRU_1 ;
input  cv_top_c2u_dfx_gasket_so_zsnfwh__FEEDTHRU_0 ;
output cv_top_c2u_dfx_gasket_so_zsnfwh__FEEDTHRU_1 ;
input  [6:0] cv_top_c2u_req_cqid__FEEDTHRU_0 ;
output [6:0] cv_top_c2u_req_cqid__FEEDTHRU_1 ;
input  cv_top_core_c2u_sticky_fatalerr__FEEDTHRU_0 ;
output cv_top_core_c2u_sticky_fatalerr__FEEDTHRU_1 ;
input  cv_top_core_c2u_strap_datahdrsep__FEEDTHRU_0 ;
output cv_top_core_c2u_strap_datahdrsep__FEEDTHRU_1 ;
input  cv_top_core_c2u_dfx_prb_req_out__FEEDTHRU_0 ;
output cv_top_core_c2u_dfx_prb_req_out__FEEDTHRU_1 ;
output rstw_atom_isa_dr_pm_side_rst_b__FEEDTHRU_1 ;
output cv_visa_x8clk_visaSpRt_serial_cfg_in_003__FEEDTHRU_1 ;
output cv_visa_x8clk_visaSpRt_serial_cfg_in_002__FEEDTHRU_1 ;
input  [4:0] cv_top_core_c2u_strap_version__FEEDTHRU_0 ;
output [4:0] cv_top_core_c2u_strap_version__FEEDTHRU_1 ;
input  cv_top_core_c2u_strap_parity__FEEDTHRU_0 ;
output cv_top_core_c2u_strap_parity__FEEDTHRU_1 ;
input  cv_top_fivr_o_vrci_vr_settle__FEEDTHRU_0 ;
output cv_top_fivr_o_vrci_vr_settle__FEEDTHRU_1 ;
input  [1:0] cv_top_fivr_o_vrci_event__FEEDTHRU_0 ;
output [1:0] cv_top_fivr_o_vrci_event__FEEDTHRU_1 ;
input  cv_top_fivr_o_vrci_alert__FEEDTHRU_0 ;
output cv_top_fivr_o_vrci_alert__FEEDTHRU_1 ;
input  cv_top_fivr_o_fivr_vout_pwrgood_rst_b__FEEDTHRU_0 ;
output cv_top_fivr_o_fivr_vout_pwrgood_rst_b__FEEDTHRU_1 ;
input  cv_top_fivr_o_fivr_fuse_pull_req__FEEDTHRU_0 ;
output cv_top_fivr_o_fivr_fuse_pull_req__FEEDTHRU_1 ;
input  c2u_dfx_prdy_zxnfwl__FEEDTHRU_0 ;
output c2u_dfx_prdy_zxnfwl__FEEDTHRU_1 ;
input  [5:0] u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_0 ;
output [5:0] u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_1 ;
input  [4:0] cbox_core_u2c_strap_version__FEEDTHRU_0 ;
output [4:0] cbox_core_u2c_strap_version__FEEDTHRU_1 ;
input  vhdc_pd_pwrgood__FEEDTHRU_0 ;
output vhdc_pd_pwrgood__FEEDTHRU_1 ;
output vcfc_pwrgood_iso_b_cv__FEEDTHRU_1 ;
input  [4:0] cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_0 ;
output [4:0] cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_1 ;
input  core_gpsb_intf_agent_tnpcup__FEEDTHRU_0 ;
output core_gpsb_intf_agent_tnpcup__FEEDTHRU_1 ;
input  core_gpsb_intf_agent_tnpput__FEEDTHRU_0 ;
output core_gpsb_intf_agent_tnpput__FEEDTHRU_1 ;
input  [2:0] core_pmsb_intf_agent_side_ism_fabric__FEEDTHRU_0 ;
output [2:0] core_pmsb_intf_agent_side_ism_fabric__FEEDTHRU_1 ;
input  [2:0] core_pmsb_intf_agent_side_ism_agent__FEEDTHRU_0 ;
output [2:0] core_pmsb_intf_agent_side_ism_agent__FEEDTHRU_1 ;
input  core_gpsb_intf_agent_tparity__FEEDTHRU_0 ;
output core_gpsb_intf_agent_tparity__FEEDTHRU_1 ;
input  [15:0] core_gpsb_intf_agent_tpayload__FEEDTHRU_0 ;
output [15:0] core_gpsb_intf_agent_tpayload__FEEDTHRU_1 ;
input  core_pmsb_intf_agent_teom__FEEDTHRU_0 ;
output core_pmsb_intf_agent_teom__FEEDTHRU_1 ;
input  core_pmsb_intf_agent_tnpcup__FEEDTHRU_0 ;
output core_pmsb_intf_agent_tnpcup__FEEDTHRU_1 ;
input  core_pmsb_intf_agent_tnpput__FEEDTHRU_0 ;
output core_pmsb_intf_agent_tnpput__FEEDTHRU_1 ;
input  core_pmsb_intf_agent_tparity__FEEDTHRU_0 ;
output core_pmsb_intf_agent_tparity__FEEDTHRU_1 ;
input  [15:0] core_pmsb_intf_agent_tpayload__FEEDTHRU_0 ;
output [15:0] core_pmsb_intf_agent_tpayload__FEEDTHRU_1 ;
input  [15:0] core_pmsb_intf_agent_mpayload__FEEDTHRU_0 ;
output [15:0] core_pmsb_intf_agent_mpayload__FEEDTHRU_1 ;
input  core_pmsb_intf_agent_mpccup__FEEDTHRU_0 ;
output core_pmsb_intf_agent_mpccup__FEEDTHRU_1 ;
input  core_pmsb_intf_agent_mpcput__FEEDTHRU_0 ;
output core_pmsb_intf_agent_mpcput__FEEDTHRU_1 ;
input  core_pmsb_intf_agent_mnpcup__FEEDTHRU_0 ;
output core_pmsb_intf_agent_mnpcup__FEEDTHRU_1 ;
input  [15:0] core_gpsb_intf_agent_mpayload__FEEDTHRU_0 ;
output [15:0] core_gpsb_intf_agent_mpayload__FEEDTHRU_1 ;
input  [2:0] core_gpsb_intf_agent_side_ism_agent__FEEDTHRU_0 ;
output [2:0] core_gpsb_intf_agent_side_ism_agent__FEEDTHRU_1 ;
input  [2:0] core_gpsb_intf_agent_side_ism_fabric__FEEDTHRU_0 ;
output [2:0] core_gpsb_intf_agent_side_ism_fabric__FEEDTHRU_1 ;
input  core_pmsb_intf_agent_meom__FEEDTHRU_0 ;
output core_pmsb_intf_agent_meom__FEEDTHRU_1 ;
input  core_pll_catastheat_b__FEEDTHRU_0 ;
output core_pll_catastheat_b__FEEDTHRU_1 ;
input  core_gpsb_intf_agent_teom__FEEDTHRU_0 ;
output core_gpsb_intf_agent_teom__FEEDTHRU_1 ;
input  core_pmsb_intf_agent_mnpput__FEEDTHRU_0 ;
output core_pmsb_intf_agent_mnpput__FEEDTHRU_1 ;
input  core_pmsb_intf_agent_mparity__FEEDTHRU_0 ;
output core_pmsb_intf_agent_mparity__FEEDTHRU_1 ;
input  core_gpsb_intf_agent_mpcput__FEEDTHRU_0 ;
output core_gpsb_intf_agent_mpcput__FEEDTHRU_1 ;
input  core_gpsb_intf_agent_mpccup__FEEDTHRU_0 ;
output core_gpsb_intf_agent_mpccup__FEEDTHRU_1 ;
input  core_gpsb_intf_agent_mnpput__FEEDTHRU_0 ;
output core_gpsb_intf_agent_mnpput__FEEDTHRU_1 ;
input  core_gpsb_intf_agent_mnpcup__FEEDTHRU_0 ;
output core_gpsb_intf_agent_mnpcup__FEEDTHRU_1 ;
input  core_gpsb_intf_agent_meom__FEEDTHRU_0 ;
output core_gpsb_intf_agent_meom__FEEDTHRU_1 ;
input  core_gpsb_intf_agent_tpcput__FEEDTHRU_0 ;
output core_gpsb_intf_agent_tpcput__FEEDTHRU_1 ;
input  core_gpsb_side_pok__FEEDTHRU_0 ;
output core_gpsb_side_pok__FEEDTHRU_1 ;
input  core_gpsb_intf_agent_tpccup__FEEDTHRU_0 ;
output core_gpsb_intf_agent_tpccup__FEEDTHRU_1 ;
input  core_gpsb_intf_agent_mparity__FEEDTHRU_0 ;
output core_gpsb_intf_agent_mparity__FEEDTHRU_1 ;
input  core_ckcfc_gate__FEEDTHRU_0 ;
output core_ckcfc_gate__FEEDTHRU_1 ;
input  core_droop_throttle_trigger_tocore__FEEDTHRU_0 ;
output core_droop_throttle_trigger_tocore__FEEDTHRU_1 ;
input  core_u2c_dfx_prb_req_in__FEEDTHRU_0 ;
output core_u2c_dfx_prb_req_in__FEEDTHRU_1 ;
input  core_fast_throttle_trigger__FEEDTHRU_0 ;
output core_fast_throttle_trigger__FEEDTHRU_1 ;
input  core_pmsb_intf_agent_tpccup__FEEDTHRU_0 ;
output core_pmsb_intf_agent_tpccup__FEEDTHRU_1 ;
input  core_pmsb_intf_agent_tpcput__FEEDTHRU_0 ;
output core_pmsb_intf_agent_tpcput__FEEDTHRU_1 ;
input  core_pmsb_side_pok__FEEDTHRU_0 ;
output core_pmsb_side_pok__FEEDTHRU_1 ;
input  core_therm_cattrip_in__FEEDTHRU_0 ;
output core_therm_cattrip_in__FEEDTHRU_1 ;
input  core_therm_cattrip_out__FEEDTHRU_0 ;
output core_therm_cattrip_out__FEEDTHRU_1 ;
input  core_time_sync_serial__FEEDTHRU_0 ;
output core_time_sync_serial__FEEDTHRU_1 ;
input  core_u2c_dfx_prb_mode_exit__FEEDTHRU_0 ;
output core_u2c_dfx_prb_mode_exit__FEEDTHRU_1 ;
input  [1:0] fivr_dig_prb_in__FEEDTHRU_0 ;
output [1:0] fivr_dig_prb_in__FEEDTHRU_1 ;
input  [1:0] fivr_dig_prb_out__FEEDTHRU_0 ;
output [1:0] fivr_dig_prb_out__FEEDTHRU_1 ;
input  [1:0] fivr_dig_prb_byp_in__FEEDTHRU_0 ;
output [1:0] fivr_dig_prb_byp_in__FEEDTHRU_1 ;
output dtfa_rst_b__FEEDTHRU_1 ;
input  miscp_sc_cpu_top_tca_tap_array_frz_en__FEEDTHRU_0 ;
output miscp_sc_cpu_top_tca_tap_array_frz_en__FEEDTHRU_1 ;
input  [3:0] fivr_fsta_trigev__FEEDTHRU_0 ;
output [3:0] fivr_fsta_trigev__FEEDTHRU_1 ;
input  i_fivr_pwrdwn_b__FEEDTHRU_0 ;
output i_fivr_pwrdwn_b__FEEDTHRU_1 ;
input  i_fivr_pwm_clk_valid__FEEDTHRU_0 ;
output i_fivr_pwm_clk_valid__FEEDTHRU_1 ;
input  vin_pwrgood_rst_b__FEEDTHRU_0 ;
output vin_pwrgood_rst_b__FEEDTHRU_1 ;
input  vin_pwrgood_iso_b__FEEDTHRU_0 ;
output vin_pwrgood_iso_b__FEEDTHRU_1 ;
input  ras_cpu_tile_fivr_o_vrci_event__FEEDTHRU_0 ;
output ras_cpu_tile_fivr_o_vrci_event__FEEDTHRU_1 ;
input  fivr_i_bgr_good_rst_b__FEEDTHRU_0 ;
output fivr_i_bgr_good_rst_b__FEEDTHRU_1 ;
input  vinf_pwrgood_iso_b__FEEDTHRU_0 ;
output vinf_pwrgood_iso_b__FEEDTHRU_1 ;
output vinf_pwrgood_iso_b__FEEDTHRU_2 ;
output vinf_pwrgood_rst_b_cv__FEEDTHRU_1 ;
output vinf_pwrgood_rst_b_cv__FEEDTHRU_2 ;
output vinf_pwrgood_rst_b_cv__FEEDTHRU_3 ;
input  llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_VALID__FEEDTHRU_0 ;
output llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_VALID__FEEDTHRU_1 ;
output llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_VALID__FEEDTHRU_2 ;
input  llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_VALID__FEEDTHRU_0 ;
output llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_VALID__FEEDTHRU_1 ;
output llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_VALID__FEEDTHRU_2 ;
input  llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_VALID__FEEDTHRU_0 ;
output llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_VALID__FEEDTHRU_1 ;
output llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_VALID__FEEDTHRU_2 ;
output \core_physical_group_id_strap[6] ;

wire miscp_core_pca_dft_clk_ref400_pdop_miscp_core_clkout ;
wire miscp_core_pca_dft_clk_x8clk_pdop_miscp_core_clkout ;
wire miscp_core_pca_dft_miscp_core_usc_clk_ref400_fdop_scanclk ;
wire miscp_core_pca_dft_miscp_core_usc_clk_x8clk_fdop_scanclk ;
wire miscp_core_pca_dft_clk_ref400_pdop_div_by_4_miscp_core_clkfree ;
wire miscp_core_pca_dft_clk_ref400_pdop_div_by_4_miscp_core_clkout ;
wire miscp_core_pca_dft_clk_ref400_pdop_miscp_core_clkfree ;
wire miscp_core_pca_dft_miscp_core_usc_clk_ref100_fdop_scanclk ;
wire clk_ref400_stagep6_0__FEEDTHRU ;
wire clk_ref400_stagep72_0__FEEDTHRU ;
wire clk_ref400_stagep7_0__FEEDTHRU ;
wire clk_ref400_stagep81_0__FEEDTHRU ;
wire x8clk_stagep6_0__FEEDTHRU ;
wire x8clk_stagep7_0__FEEDTHRU ;
wire x8clk_stagep8_0__FEEDTHRU ;
wire xtalclk_stagep6_0__FEEDTHRU ;
wire xtalclk_stagep7_0__FEEDTHRU ;
wire xtalclk_stagep8_0__FEEDTHRU ;

assign llcsf_wrap_sgl_clk_uclk__FEEDTHRU_1 = llcsf_wrap_sgl_clk_uclk__FEEDTHRU_0 ;
assign llcsf_wrap_u2c_dfx_gasket_si_fsxfxh__FEEDTHRU_1 = llcsf_wrap_u2c_dfx_gasket_si_fsxfxh__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[12] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[12] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[11] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[11] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[10] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[10] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[9] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[9] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[8] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[8] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[7] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[7] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[6] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[6] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[5] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[5] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[4] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[4] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[3] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[3] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[2] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[2] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_RSPDATA__FEEDTHRU_0[0] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_SPARE__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_SPARE__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_SPARE__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_SPARE__FEEDTHRU_0[0] ;
assign llcsf_wrap_llcsf_s_tiehi_u2c_cck_uclkusync_fuxfxh__FEEDTHRU_1 = llcsf_wrap_llcsf_s_tiehi_u2c_cck_uclkusync_fuxfxh__FEEDTHRU_0 ;
assign llcsf_wrap_llcsf_s_tiehi_u2c_fil_clkack_fuxfxh__FEEDTHRU_1 = llcsf_wrap_llcsf_s_tiehi_u2c_fil_clkack_fuxfxh__FEEDTHRU_0 ;
assign llcsf_wrap_llc_s_dft_stub_arrayfrz_out__FEEDTHRU_1 = llcsf_wrap_llc_s_dft_stub_arrayfrz_out__FEEDTHRU_0 ;
assign llcsf_wrap_llc_s_usc_fscan_core_shiften_rtl__FEEDTHRU_1 = llcsf_wrap_llc_s_usc_fscan_core_shiften_rtl__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[255] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[255] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[254] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[254] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[253] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[253] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[252] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[252] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[251] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[251] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[250] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[250] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[249] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[249] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[248] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[248] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[247] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[247] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[246] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[246] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[245] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[245] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[244] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[244] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[243] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[243] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[242] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[242] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[241] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[241] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[240] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[240] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[239] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[239] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[238] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[238] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[237] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[237] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[236] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[236] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[235] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[235] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[234] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[234] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[233] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[233] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[232] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[232] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[231] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[231] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[230] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[230] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[229] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[229] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[228] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[228] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[227] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[227] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[226] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[226] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[225] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[225] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[224] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[224] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[223] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[223] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[222] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[222] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[221] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[221] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[220] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[220] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[219] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[219] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[218] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[218] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[217] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[217] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[216] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[216] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[215] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[215] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[214] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[214] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[213] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[213] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[212] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[212] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[211] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[211] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[210] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[210] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[209] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[209] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[208] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[208] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[207] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[207] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[206] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[206] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[205] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[205] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[204] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[204] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[203] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[203] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[202] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[202] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[201] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[201] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[200] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[200] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[199] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[199] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[198] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[198] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[197] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[197] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[196] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[196] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[195] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[195] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[194] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[194] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[193] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[193] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[192] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[192] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[191] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[191] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[190] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[190] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[189] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[189] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[188] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[188] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[187] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[187] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[186] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[186] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[185] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[185] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[184] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[184] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[183] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[183] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[182] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[182] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[181] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[181] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[180] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[180] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[179] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[179] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[178] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[178] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[177] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[177] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[176] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[176] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[175] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[175] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[174] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[174] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[173] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[173] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[172] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[172] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[171] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[171] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[170] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[170] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[169] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[169] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[168] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[168] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[167] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[167] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[166] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[166] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[165] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[165] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[164] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[164] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[163] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[163] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[162] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[162] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[161] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[161] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[160] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[160] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[159] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[159] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[158] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[158] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[157] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[157] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[156] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[156] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[155] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[155] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[154] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[154] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[153] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[153] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[152] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[152] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[151] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[151] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[150] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[150] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[149] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[149] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[148] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[148] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[147] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[147] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[146] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[146] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[145] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[145] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[144] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[144] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[143] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[143] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[142] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[142] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[141] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[141] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[140] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[140] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[139] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[139] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[138] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[138] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[137] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[137] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[136] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[136] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[135] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[135] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[134] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[134] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[133] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[133] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[132] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[132] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[131] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[131] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[130] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[130] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[129] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[129] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[128] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[128] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[127] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[127] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[126] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[126] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[125] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[125] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[124] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[124] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[123] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[123] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[122] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[122] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[121] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[121] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[120] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[120] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[119] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[119] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[118] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[118] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[117] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[117] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[116] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[116] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[115] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[115] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[114] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[114] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[113] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[113] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[112] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[112] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[111] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[111] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[110] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[110] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[109] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[109] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[108] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[108] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[107] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[107] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[106] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[106] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[105] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[105] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[104] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[104] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[103] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[103] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[102] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[102] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[101] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[101] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[100] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[100] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[99] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[99] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[98] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[98] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[97] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[97] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[96] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[96] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[95] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[95] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[94] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[94] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[93] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[93] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[92] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[92] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[91] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[91] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[90] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[90] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[89] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[89] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[88] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[88] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[87] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[87] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[86] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[86] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[85] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[85] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[84] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[84] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[83] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[83] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[82] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[82] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[81] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[81] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[80] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[80] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[79] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[79] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[78] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[78] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[77] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[77] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[76] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[76] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[75] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[75] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[74] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[74] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[73] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[73] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[72] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[72] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[71] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[71] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[70] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[70] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[69] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[69] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[68] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[68] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[67] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[67] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[66] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[66] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[65] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[65] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[64] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[64] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[63] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[63] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[62] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[62] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[61] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[61] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[60] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[60] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[59] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[59] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[58] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[58] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[57] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[57] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[56] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[56] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[55] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[55] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[54] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[54] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[53] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[53] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[52] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[52] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[51] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[51] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[50] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[50] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[49] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[49] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[48] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[48] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[47] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[47] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[46] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[46] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[45] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[45] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[44] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[44] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[43] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[43] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[42] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[42] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[41] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[41] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[40] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[40] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[39] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[39] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[38] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[38] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[37] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[37] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[36] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[36] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[35] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[35] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[34] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[34] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[33] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[33] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[32] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[32] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[31] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[31] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[30] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[30] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[29] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[29] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[28] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[28] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[27] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[27] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[26] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[26] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[25] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[25] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[24] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[24] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[23] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[23] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[22] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[22] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[21] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[21] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[20] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[20] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[19] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[19] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[18] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[18] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[17] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[17] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[16] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[16] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[15] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[15] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[14] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[14] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[13] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[13] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[12] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[12] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[11] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[11] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[10] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[10] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[9] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[9] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[8] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[8] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[7] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[7] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[6] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[6] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[5] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[5] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[4] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[4] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[3] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[3] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[2] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[2] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_DATA__FEEDTHRU_0[0] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[48] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[48] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[47] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[47] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[46] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[46] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[45] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[45] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[44] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[44] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[43] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[43] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[42] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[42] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[41] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[41] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[40] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[40] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[39] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[39] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[38] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[38] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[37] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[37] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[36] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[36] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[35] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[35] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[34] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[34] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[33] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[33] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[32] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[32] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[31] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[31] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[30] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[30] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[29] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[29] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[28] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[28] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[27] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[27] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[26] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[26] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[25] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[25] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[24] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[24] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[23] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[23] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[22] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[22] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[21] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[21] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[20] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[20] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[19] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[19] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[18] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[18] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[17] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[17] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[16] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[16] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[15] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[15] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[14] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[14] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[13] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[13] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[12] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[12] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[11] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[11] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[10] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[10] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[9] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[9] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[8] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[8] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[7] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[7] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[6] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[6] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[5] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[5] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[4] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[4] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[3] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[3] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[2] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[2] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRESS__FEEDTHRU_0[0] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRPARITY__FEEDTHRU_1 = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_ADDRPARITY__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_1[4] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_0[4] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_1[3] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_0[3] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_1[2] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_0[2] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_OPCODE__FEEDTHRU_0[0] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_PRE_1_0__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_PRE_1_0__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_PRE_1_0__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_PRE_1_0__FEEDTHRU_0[0] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_1[6] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_0[6] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_1[5] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_0[5] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_1[4] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_0[4] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_1[3] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_0[3] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_1[2] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_0[2] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_CQID_6_0__FEEDTHRU_0[0] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_OPCODE__FEEDTHRU_1[3] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_OPCODE__FEEDTHRU_0[3] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_OPCODE__FEEDTHRU_1[2] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_OPCODE__FEEDTHRU_0[2] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_OPCODE__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_OPCODE__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_OPCODE__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_OPCODE__FEEDTHRU_0[0] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[15] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[15] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[14] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[14] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[13] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[13] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[12] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[12] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[11] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[11] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[10] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[10] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[9] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[9] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[8] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[8] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[7] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[7] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[6] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[6] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[5] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[5] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[4] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[4] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[3] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[3] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[2] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[2] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_REQDATA__FEEDTHRU_0[0] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_SPARE__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_SPARE__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_SPARE__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_SPARE__FEEDTHRU_0[0] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_SPARE__FEEDTHRU_1 = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_SPARE__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_1[6] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_0[6] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_1[5] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_0[5] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_1[4] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_0[4] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_1[3] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_0[3] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_1[2] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_0[2] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CQID_6_0__FEEDTHRU_0[0] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_GO_ERR__FEEDTHRU_1 = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_GO_ERR__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_1[6] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_0[6] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_1[5] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_0[5] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_1[4] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_0[4] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_1[3] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_0[3] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_1[2] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_0[2] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_PRE__FEEDTHRU_0[0] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_C2U_REQ_CREDIT_RETURN__FEEDTHRU_1 = llcsf_wrap_llsip_s_idiflop_core_pld_C2U_REQ_CREDIT_RETURN__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_PARITY__FEEDTHRU_1[3] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_PARITY__FEEDTHRU_0[3] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_PARITY__FEEDTHRU_1[2] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_PARITY__FEEDTHRU_0[2] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_PARITY__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_PARITY__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_PARITY__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_PARITY__FEEDTHRU_0[0] ;
assign llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_POISON__FEEDTHRU_1 = llcsf_wrap_llsip_s_idiflop_core_data_U2C_DATA_POISON__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_C2U_DATA_CREDIT_RETURN__FEEDTHRU_1 = llcsf_wrap_llsip_s_idiflop_core_pld_C2U_DATA_CREDIT_RETURN__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_C2U_RSP_CREDIT_RETURN__FEEDTHRU_1 = llcsf_wrap_llsip_s_idiflop_core_pld_C2U_RSP_CREDIT_RETURN__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CHUNKVALID__FEEDTHRU_1[3] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CHUNKVALID__FEEDTHRU_0[3] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CHUNKVALID__FEEDTHRU_1[2] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CHUNKVALID__FEEDTHRU_0[2] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CHUNKVALID__FEEDTHRU_1[1] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CHUNKVALID__FEEDTHRU_0[1] ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CHUNKVALID__FEEDTHRU_1[0] = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_CHUNKVALID__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[255] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[255] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[254] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[254] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[253] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[253] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[252] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[252] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[251] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[251] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[250] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[250] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[249] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[249] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[248] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[248] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[247] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[247] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[246] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[246] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[245] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[245] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[244] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[244] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[243] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[243] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[242] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[242] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[241] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[241] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[240] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[240] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[239] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[239] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[238] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[238] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[237] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[237] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[236] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[236] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[235] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[235] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[234] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[234] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[233] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[233] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[232] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[232] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[231] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[231] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[230] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[230] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[229] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[229] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[228] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[228] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[227] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[227] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[226] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[226] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[225] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[225] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[224] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[224] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[223] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[223] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[222] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[222] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[221] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[221] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[220] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[220] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[219] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[219] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[218] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[218] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[217] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[217] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[216] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[216] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[215] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[215] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[214] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[214] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[213] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[213] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[212] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[212] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[211] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[211] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[210] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[210] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[209] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[209] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[208] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[208] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[207] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[207] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[206] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[206] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[205] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[205] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[204] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[204] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[203] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[203] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[202] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[202] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[201] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[201] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[200] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[200] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[199] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[199] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[198] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[198] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[197] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[197] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[196] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[196] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[195] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[195] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[194] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[194] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[193] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[193] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[192] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[192] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[191] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[191] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[190] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[190] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[189] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[189] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[188] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[188] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[187] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[187] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[186] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[186] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[185] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[185] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[184] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[184] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[183] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[183] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[182] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[182] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[181] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[181] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[180] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[180] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[179] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[179] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[178] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[178] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[177] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[177] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[176] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[176] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[175] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[175] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[174] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[174] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[173] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[173] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[172] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[172] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[171] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[171] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[170] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[170] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[169] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[169] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[168] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[168] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[167] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[167] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[166] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[166] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[165] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[165] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[164] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[164] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[163] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[163] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[162] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[162] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[161] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[161] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[160] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[160] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[159] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[159] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[158] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[158] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[157] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[157] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[156] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[156] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[155] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[155] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[154] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[154] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[153] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[153] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[152] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[152] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[151] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[151] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[150] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[150] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[149] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[149] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[148] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[148] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[147] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[147] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[146] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[146] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[145] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[145] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[144] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[144] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[143] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[143] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[142] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[142] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[141] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[141] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[140] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[140] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[139] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[139] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[138] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[138] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[137] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[137] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[136] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[136] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[135] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[135] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[134] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[134] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[133] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[133] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[132] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[132] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[131] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[131] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[130] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[130] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[129] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[129] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[128] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[128] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[127] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[127] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[126] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[126] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[125] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[125] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[124] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[124] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[123] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[123] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[122] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[122] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[121] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[121] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[120] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[120] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[119] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[119] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[118] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[118] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[117] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[117] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[116] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[116] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[115] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[115] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[114] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[114] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[113] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[113] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[112] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[112] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[111] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[111] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[110] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[110] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[109] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[109] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[108] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[108] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[107] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[107] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[106] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[106] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[105] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[105] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[104] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[104] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[103] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[103] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[102] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[102] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[101] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[101] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[100] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[100] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[99] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[99] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[98] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[98] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[97] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[97] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[96] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[96] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[95] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[95] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[94] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[94] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[93] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[93] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[92] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[92] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[91] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[91] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[90] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[90] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[89] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[89] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[88] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[88] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[87] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[87] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[86] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[86] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[85] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[85] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[84] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[84] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[83] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[83] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[82] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[82] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[81] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[81] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[80] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[80] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[79] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[79] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[78] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[78] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[77] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[77] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[76] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[76] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[75] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[75] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[74] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[74] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[73] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[73] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[72] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[72] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[71] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[71] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[70] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[70] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[69] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[69] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[68] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[68] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[67] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[67] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[66] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[66] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[65] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[65] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[64] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[64] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[63] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[63] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[62] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[62] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[61] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[61] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[60] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[60] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[59] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[59] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[58] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[58] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[57] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[57] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[56] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[56] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[55] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[55] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[54] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[54] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[53] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[53] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[52] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[52] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[51] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[51] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[50] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[50] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[49] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[49] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[48] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[48] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[47] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[47] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[46] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[46] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[45] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[45] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[44] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[44] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[43] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[43] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[42] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[42] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[41] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[41] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[40] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[40] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[39] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[39] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[38] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[38] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[37] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[37] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[36] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[36] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[35] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[35] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[34] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[34] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[33] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[33] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[32] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[32] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[31] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[31] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[30] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[30] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[29] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[29] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[28] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[28] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[27] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[27] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[26] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[26] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[25] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[25] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[24] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[24] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[23] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[23] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[22] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[22] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[21] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[21] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[20] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[20] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[19] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[19] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[18] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[18] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[17] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[17] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[16] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[16] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[15] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[15] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[14] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[14] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[13] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[13] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[12] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[12] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[11] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[11] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[10] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[10] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[9] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[9] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[8] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[8] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[7] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[7] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[6] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[6] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[5] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[5] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_data_data_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[12] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[12] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[11] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[11] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[10] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[10] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[9] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[9] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[8] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[8] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[7] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[7] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[6] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[6] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[5] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[5] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_data_uqid_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_data_poison_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_data_poison_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_data_dataparity_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_data_dataparity_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_data_dataparity_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_data_dataparity_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_data_dataparity_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_data_dataparity_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_data_dataparity_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_data_dataparity_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_data_fullline_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_data_fullline_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_data_irdy_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_data_irdy_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_data_spare_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_data_spare_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_data_spare_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_data_spare_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_1[9] = cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_0[9] ;
assign cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_1[8] = cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_0[8] ;
assign cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_1[7] = cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_0[7] ;
assign cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_1[6] = cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_0[6] ;
assign cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_1[5] = cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_0[5] ;
assign cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_req_rmid_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_1[5] = cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_0[5] ;
assign cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_req_opcode_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_req_opgrp_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_req_opgrp_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_req_opgrp_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_req_opgrp_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_req_nontemporal_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_req_nontemporal_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_req_nontemporal_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_req_nontemporal_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_req_irdy_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_req_irdy_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_req_clos_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_1[6] = cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_0[6] ;
assign cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_1[5] = cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_0[5] ;
assign cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_req_hash_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_1[5] = cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_0[5] ;
assign cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_req_length_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_rsp_opcode_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_req_topology_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_req_topology_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_req_topology_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_req_topology_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_req_topology_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_req_topology_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_req_topology_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_req_topology_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_rsp_irdy_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_rsp_irdy_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_rsp_monitorexist_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_rsp_monitorexist_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_1[7] = cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_0[7] ;
assign cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_1[6] = cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_0[6] ;
assign cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_1[5] = cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_0[5] ;
assign cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_req_spare_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_rsp_spare_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_rsp_spare_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_rsp_spare_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_rsp_spare_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[12] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[12] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[11] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[11] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[10] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[10] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[9] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[9] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[8] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[8] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[7] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[7] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[6] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[6] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[5] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[5] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_rsp_uqid_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_req_selfsnp_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_req_selfsnp_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_1[7] = cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_0[7] ;
assign cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_1[6] = cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_0[6] ;
assign cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_1[5] = cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_0[5] ;
assign cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_req_sai_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[51] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[51] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[50] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[50] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[49] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[49] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[48] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[48] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[47] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[47] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[46] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[46] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[45] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[45] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[44] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[44] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[43] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[43] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[42] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[42] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[41] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[41] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[40] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[40] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[39] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[39] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[38] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[38] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[37] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[37] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[36] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[36] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[35] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[35] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[34] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[34] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[33] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[33] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[32] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[32] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[31] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[31] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[30] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[30] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[29] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[29] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[28] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[28] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[27] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[27] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[26] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[26] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[25] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[25] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[24] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[24] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[23] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[23] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[22] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[22] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[21] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[21] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[20] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[20] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[19] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[19] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[18] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[18] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[17] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[17] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[16] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[16] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[15] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[15] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[14] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[14] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[13] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[13] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[12] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[12] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[11] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[11] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[10] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[10] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[9] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[9] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[8] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[8] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[7] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[7] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[6] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[6] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[5] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[5] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_req_address_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_req_addrparity_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_req_addrparity_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_req_cachenear_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_req_cachenear_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[31] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[31] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[30] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[30] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[29] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[29] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[28] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[28] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[27] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[27] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[26] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[26] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[25] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[25] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[24] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[24] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[23] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[23] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[22] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[22] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[21] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[21] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[20] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[20] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[19] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[19] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[18] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[18] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[17] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[17] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[16] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[16] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[15] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[15] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[14] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[14] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[13] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[13] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[12] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[12] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[11] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[11] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[10] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[10] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[9] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[9] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[8] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[8] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[7] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[7] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[6] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[6] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[5] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[5] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[4] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[4] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_data_byteenable_funfwh__FEEDTHRU_0[0] ;
assign cv_top_xi_core_c2u_credit_ret_req_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_credit_ret_req_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_credit_ret_rsp_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_credit_ret_rsp_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_data_bogus_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_data_bogus_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_credit_ret_data_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_credit_ret_data_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_data_byteenparity_funfwh__FEEDTHRU_1 = cv_top_xi_core_c2u_data_byteenparity_funfwh__FEEDTHRU_0 ;
assign cv_top_xi_core_c2u_data_chunkvalid_funfwh__FEEDTHRU_1[3] = cv_top_xi_core_c2u_data_chunkvalid_funfwh__FEEDTHRU_0[3] ;
assign cv_top_xi_core_c2u_data_chunkvalid_funfwh__FEEDTHRU_1[2] = cv_top_xi_core_c2u_data_chunkvalid_funfwh__FEEDTHRU_0[2] ;
assign cv_top_xi_core_c2u_data_chunkvalid_funfwh__FEEDTHRU_1[1] = cv_top_xi_core_c2u_data_chunkvalid_funfwh__FEEDTHRU_0[1] ;
assign cv_top_xi_core_c2u_data_chunkvalid_funfwh__FEEDTHRU_1[0] = cv_top_xi_core_c2u_data_chunkvalid_funfwh__FEEDTHRU_0[0] ;
assign cv_top_c2u_req_lpid__FEEDTHRU_1[1] = cv_top_c2u_req_lpid__FEEDTHRU_0[1] ;
assign cv_top_c2u_req_lpid__FEEDTHRU_1[0] = cv_top_c2u_req_lpid__FEEDTHRU_0[0] ;
assign cv_top_c2u_dfx_gasket_so_zsnfwh__FEEDTHRU_1 = cv_top_c2u_dfx_gasket_so_zsnfwh__FEEDTHRU_0 ;
assign cv_top_c2u_req_cqid__FEEDTHRU_1[6] = cv_top_c2u_req_cqid__FEEDTHRU_0[6] ;
assign cv_top_c2u_req_cqid__FEEDTHRU_1[5] = cv_top_c2u_req_cqid__FEEDTHRU_0[5] ;
assign cv_top_c2u_req_cqid__FEEDTHRU_1[4] = cv_top_c2u_req_cqid__FEEDTHRU_0[4] ;
assign cv_top_c2u_req_cqid__FEEDTHRU_1[3] = cv_top_c2u_req_cqid__FEEDTHRU_0[3] ;
assign cv_top_c2u_req_cqid__FEEDTHRU_1[2] = cv_top_c2u_req_cqid__FEEDTHRU_0[2] ;
assign cv_top_c2u_req_cqid__FEEDTHRU_1[1] = cv_top_c2u_req_cqid__FEEDTHRU_0[1] ;
assign cv_top_c2u_req_cqid__FEEDTHRU_1[0] = cv_top_c2u_req_cqid__FEEDTHRU_0[0] ;
assign cv_top_core_c2u_sticky_fatalerr__FEEDTHRU_1 = cv_top_core_c2u_sticky_fatalerr__FEEDTHRU_0 ;
assign cv_top_core_c2u_strap_datahdrsep__FEEDTHRU_1 = cv_top_core_c2u_strap_datahdrsep__FEEDTHRU_0 ;
assign cv_top_core_c2u_dfx_prb_req_out__FEEDTHRU_1 = cv_top_core_c2u_dfx_prb_req_out__FEEDTHRU_0 ;
assign rstw_atom_isa_dr_pm_side_rst_b__FEEDTHRU_1 = rstw_atom_isa_dr_pm_side_rst_b ;
assign cv_visa_x8clk_visaSpRt_serial_cfg_in_003__FEEDTHRU_1 = cv_visa_x8clk_visaSpRt_serial_cfg_in_003 ;
assign cv_visa_x8clk_visaSpRt_serial_cfg_in_002__FEEDTHRU_1 = cv_visa_x8clk_visaSpRt_serial_cfg_in_002 ;
assign cv_top_core_c2u_strap_version__FEEDTHRU_1[4] = cv_top_core_c2u_strap_version__FEEDTHRU_0[4] ;
assign cv_top_core_c2u_strap_version__FEEDTHRU_1[3] = cv_top_core_c2u_strap_version__FEEDTHRU_0[3] ;
assign cv_top_core_c2u_strap_version__FEEDTHRU_1[2] = cv_top_core_c2u_strap_version__FEEDTHRU_0[2] ;
assign cv_top_core_c2u_strap_version__FEEDTHRU_1[1] = cv_top_core_c2u_strap_version__FEEDTHRU_0[1] ;
assign cv_top_core_c2u_strap_version__FEEDTHRU_1[0] = cv_top_core_c2u_strap_version__FEEDTHRU_0[0] ;
assign cv_top_core_c2u_strap_parity__FEEDTHRU_1 = cv_top_core_c2u_strap_parity__FEEDTHRU_0 ;
assign cv_top_fivr_o_vrci_vr_settle__FEEDTHRU_1 = cv_top_fivr_o_vrci_vr_settle__FEEDTHRU_0 ;
assign cv_top_fivr_o_vrci_event__FEEDTHRU_1[1] = cv_top_fivr_o_vrci_event__FEEDTHRU_0[1] ;
assign cv_top_fivr_o_vrci_event__FEEDTHRU_1[0] = cv_top_fivr_o_vrci_event__FEEDTHRU_0[0] ;
assign cv_top_fivr_o_vrci_alert__FEEDTHRU_1 = cv_top_fivr_o_vrci_alert__FEEDTHRU_0 ;
assign cv_top_fivr_o_fivr_vout_pwrgood_rst_b__FEEDTHRU_1 = cv_top_fivr_o_fivr_vout_pwrgood_rst_b__FEEDTHRU_0 ;
assign cv_top_fivr_o_fivr_fuse_pull_req__FEEDTHRU_1 = cv_top_fivr_o_fivr_fuse_pull_req__FEEDTHRU_0 ;
assign c2u_dfx_prdy_zxnfwl__FEEDTHRU_1 = c2u_dfx_prdy_zxnfwl__FEEDTHRU_0 ;
assign u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_1[5] = u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_0[5] ;
assign u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_1[4] = u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_0[4] ;
assign u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_1[3] = u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_0[3] ;
assign u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_1[2] = u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_0[2] ;
assign u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_1[1] = u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_0[1] ;
assign u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_1[0] = u2c_ccp_inst_id_straps_untimed_zyxfxh__FEEDTHRU_0[0] ;
assign cbox_core_u2c_strap_version__FEEDTHRU_1[4] = cbox_core_u2c_strap_version__FEEDTHRU_0[4] ;
assign cbox_core_u2c_strap_version__FEEDTHRU_1[3] = cbox_core_u2c_strap_version__FEEDTHRU_0[3] ;
assign cbox_core_u2c_strap_version__FEEDTHRU_1[2] = cbox_core_u2c_strap_version__FEEDTHRU_0[2] ;
assign cbox_core_u2c_strap_version__FEEDTHRU_1[1] = cbox_core_u2c_strap_version__FEEDTHRU_0[1] ;
assign cbox_core_u2c_strap_version__FEEDTHRU_1[0] = cbox_core_u2c_strap_version__FEEDTHRU_0[0] ;
assign vhdc_pd_pwrgood__FEEDTHRU_1 = vhdc_pd_pwrgood__FEEDTHRU_0 ;
assign vcfc_pwrgood_iso_b_cv__FEEDTHRU_1 = vcfc_pwrgood_iso_b_cv ;
assign cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_1[4] = cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_0[4] ;
assign cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_1[3] = cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_0[3] ;
assign cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_1[2] = cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_0[2] ;
assign cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_1[1] = cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_0[1] ;
assign cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_1[0] = cbox_scf_coretile_core_idi_strap_pld_if_U2C_STRAP_STRAP__FEEDTHRU_0[0] ;
assign core_gpsb_intf_agent_tnpcup__FEEDTHRU_1 = core_gpsb_intf_agent_tnpcup__FEEDTHRU_0 ;
assign core_gpsb_intf_agent_tnpput__FEEDTHRU_1 = core_gpsb_intf_agent_tnpput__FEEDTHRU_0 ;
assign core_pmsb_intf_agent_side_ism_fabric__FEEDTHRU_1[2] = core_pmsb_intf_agent_side_ism_fabric__FEEDTHRU_0[2] ;
assign core_pmsb_intf_agent_side_ism_fabric__FEEDTHRU_1[1] = core_pmsb_intf_agent_side_ism_fabric__FEEDTHRU_0[1] ;
assign core_pmsb_intf_agent_side_ism_fabric__FEEDTHRU_1[0] = core_pmsb_intf_agent_side_ism_fabric__FEEDTHRU_0[0] ;
assign core_pmsb_intf_agent_side_ism_agent__FEEDTHRU_1[2] = core_pmsb_intf_agent_side_ism_agent__FEEDTHRU_0[2] ;
assign core_pmsb_intf_agent_side_ism_agent__FEEDTHRU_1[1] = core_pmsb_intf_agent_side_ism_agent__FEEDTHRU_0[1] ;
assign core_pmsb_intf_agent_side_ism_agent__FEEDTHRU_1[0] = core_pmsb_intf_agent_side_ism_agent__FEEDTHRU_0[0] ;
assign core_gpsb_intf_agent_tparity__FEEDTHRU_1 = core_gpsb_intf_agent_tparity__FEEDTHRU_0 ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[15] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[15] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[14] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[14] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[13] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[13] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[12] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[12] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[11] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[11] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[10] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[10] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[9] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[9] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[8] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[8] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[7] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[7] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[6] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[6] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[5] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[5] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[4] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[4] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[3] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[3] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[2] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[2] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[1] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[1] ;
assign core_gpsb_intf_agent_tpayload__FEEDTHRU_1[0] = core_gpsb_intf_agent_tpayload__FEEDTHRU_0[0] ;
assign core_pmsb_intf_agent_teom__FEEDTHRU_1 = core_pmsb_intf_agent_teom__FEEDTHRU_0 ;
assign core_pmsb_intf_agent_tnpcup__FEEDTHRU_1 = core_pmsb_intf_agent_tnpcup__FEEDTHRU_0 ;
assign core_pmsb_intf_agent_tnpput__FEEDTHRU_1 = core_pmsb_intf_agent_tnpput__FEEDTHRU_0 ;
assign core_pmsb_intf_agent_tparity__FEEDTHRU_1 = core_pmsb_intf_agent_tparity__FEEDTHRU_0 ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[15] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[15] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[14] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[14] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[13] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[13] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[12] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[12] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[11] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[11] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[10] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[10] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[9] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[9] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[8] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[8] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[7] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[7] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[6] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[6] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[5] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[5] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[4] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[4] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[3] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[3] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[2] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[2] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[1] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[1] ;
assign core_pmsb_intf_agent_tpayload__FEEDTHRU_1[0] = core_pmsb_intf_agent_tpayload__FEEDTHRU_0[0] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[15] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[15] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[14] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[14] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[13] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[13] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[12] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[12] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[11] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[11] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[10] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[10] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[9] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[9] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[8] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[8] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[7] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[7] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[6] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[6] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[5] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[5] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[4] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[4] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[3] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[3] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[2] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[2] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[1] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[1] ;
assign core_pmsb_intf_agent_mpayload__FEEDTHRU_1[0] = core_pmsb_intf_agent_mpayload__FEEDTHRU_0[0] ;
assign core_pmsb_intf_agent_mpccup__FEEDTHRU_1 = core_pmsb_intf_agent_mpccup__FEEDTHRU_0 ;
assign core_pmsb_intf_agent_mpcput__FEEDTHRU_1 = core_pmsb_intf_agent_mpcput__FEEDTHRU_0 ;
assign core_pmsb_intf_agent_mnpcup__FEEDTHRU_1 = core_pmsb_intf_agent_mnpcup__FEEDTHRU_0 ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[15] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[15] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[14] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[14] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[13] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[13] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[12] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[12] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[11] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[11] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[10] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[10] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[9] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[9] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[8] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[8] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[7] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[7] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[6] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[6] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[5] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[5] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[4] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[4] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[3] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[3] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[2] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[2] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[1] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[1] ;
assign core_gpsb_intf_agent_mpayload__FEEDTHRU_1[0] = core_gpsb_intf_agent_mpayload__FEEDTHRU_0[0] ;
assign core_gpsb_intf_agent_side_ism_agent__FEEDTHRU_1[2] = core_gpsb_intf_agent_side_ism_agent__FEEDTHRU_0[2] ;
assign core_gpsb_intf_agent_side_ism_agent__FEEDTHRU_1[1] = core_gpsb_intf_agent_side_ism_agent__FEEDTHRU_0[1] ;
assign core_gpsb_intf_agent_side_ism_agent__FEEDTHRU_1[0] = core_gpsb_intf_agent_side_ism_agent__FEEDTHRU_0[0] ;
assign core_gpsb_intf_agent_side_ism_fabric__FEEDTHRU_1[2] = core_gpsb_intf_agent_side_ism_fabric__FEEDTHRU_0[2] ;
assign core_gpsb_intf_agent_side_ism_fabric__FEEDTHRU_1[1] = core_gpsb_intf_agent_side_ism_fabric__FEEDTHRU_0[1] ;
assign core_gpsb_intf_agent_side_ism_fabric__FEEDTHRU_1[0] = core_gpsb_intf_agent_side_ism_fabric__FEEDTHRU_0[0] ;
assign core_pmsb_intf_agent_meom__FEEDTHRU_1 = core_pmsb_intf_agent_meom__FEEDTHRU_0 ;
assign core_pll_catastheat_b__FEEDTHRU_1 = core_pll_catastheat_b__FEEDTHRU_0 ;
assign core_gpsb_intf_agent_teom__FEEDTHRU_1 = core_gpsb_intf_agent_teom__FEEDTHRU_0 ;
assign core_pmsb_intf_agent_mnpput__FEEDTHRU_1 = core_pmsb_intf_agent_mnpput__FEEDTHRU_0 ;
assign core_pmsb_intf_agent_mparity__FEEDTHRU_1 = core_pmsb_intf_agent_mparity__FEEDTHRU_0 ;
assign core_gpsb_intf_agent_mpcput__FEEDTHRU_1 = core_gpsb_intf_agent_mpcput__FEEDTHRU_0 ;
assign core_gpsb_intf_agent_mpccup__FEEDTHRU_1 = core_gpsb_intf_agent_mpccup__FEEDTHRU_0 ;
assign core_gpsb_intf_agent_mnpput__FEEDTHRU_1 = core_gpsb_intf_agent_mnpput__FEEDTHRU_0 ;
assign core_gpsb_intf_agent_mnpcup__FEEDTHRU_1 = core_gpsb_intf_agent_mnpcup__FEEDTHRU_0 ;
assign core_gpsb_intf_agent_meom__FEEDTHRU_1 = core_gpsb_intf_agent_meom__FEEDTHRU_0 ;
assign core_gpsb_intf_agent_tpcput__FEEDTHRU_1 = core_gpsb_intf_agent_tpcput__FEEDTHRU_0 ;
assign core_gpsb_side_pok__FEEDTHRU_1 = core_gpsb_side_pok__FEEDTHRU_0 ;
assign core_gpsb_intf_agent_tpccup__FEEDTHRU_1 = core_gpsb_intf_agent_tpccup__FEEDTHRU_0 ;
assign core_gpsb_intf_agent_mparity__FEEDTHRU_1 = core_gpsb_intf_agent_mparity__FEEDTHRU_0 ;
assign core_ckcfc_gate__FEEDTHRU_1 = core_ckcfc_gate__FEEDTHRU_0 ;
assign core_droop_throttle_trigger_tocore__FEEDTHRU_1 = core_droop_throttle_trigger_tocore__FEEDTHRU_0 ;
assign core_u2c_dfx_prb_req_in__FEEDTHRU_1 = core_u2c_dfx_prb_req_in__FEEDTHRU_0 ;
assign core_fast_throttle_trigger__FEEDTHRU_1 = core_fast_throttle_trigger__FEEDTHRU_0 ;
assign core_pmsb_intf_agent_tpccup__FEEDTHRU_1 = core_pmsb_intf_agent_tpccup__FEEDTHRU_0 ;
assign core_pmsb_intf_agent_tpcput__FEEDTHRU_1 = core_pmsb_intf_agent_tpcput__FEEDTHRU_0 ;
assign core_pmsb_side_pok__FEEDTHRU_1 = core_pmsb_side_pok__FEEDTHRU_0 ;
assign core_therm_cattrip_in__FEEDTHRU_1 = core_therm_cattrip_in__FEEDTHRU_0 ;
assign core_therm_cattrip_out__FEEDTHRU_1 = core_therm_cattrip_out__FEEDTHRU_0 ;
assign core_time_sync_serial__FEEDTHRU_1 = core_time_sync_serial__FEEDTHRU_0 ;
assign core_u2c_dfx_prb_mode_exit__FEEDTHRU_1 = core_u2c_dfx_prb_mode_exit__FEEDTHRU_0 ;
assign fivr_dig_prb_in__FEEDTHRU_1[1] = fivr_dig_prb_in__FEEDTHRU_0[1] ;
assign fivr_dig_prb_in__FEEDTHRU_1[0] = fivr_dig_prb_in__FEEDTHRU_0[0] ;
assign fivr_dig_prb_out__FEEDTHRU_1[1] = fivr_dig_prb_out__FEEDTHRU_0[1] ;
assign fivr_dig_prb_out__FEEDTHRU_1[0] = fivr_dig_prb_out__FEEDTHRU_0[0] ;
assign fivr_dig_prb_byp_in__FEEDTHRU_1[1] = fivr_dig_prb_byp_in__FEEDTHRU_0[1] ;
assign fivr_dig_prb_byp_in__FEEDTHRU_1[0] = fivr_dig_prb_byp_in__FEEDTHRU_0[0] ;
assign dtfa_rst_b__FEEDTHRU_1 = dtfa_rst_b ;
assign miscp_sc_cpu_top_tca_tap_array_frz_en__FEEDTHRU_1 = miscp_sc_cpu_top_tca_tap_array_frz_en__FEEDTHRU_0 ;
assign fivr_fsta_trigev__FEEDTHRU_1[3] = fivr_fsta_trigev__FEEDTHRU_0[3] ;
assign fivr_fsta_trigev__FEEDTHRU_1[2] = fivr_fsta_trigev__FEEDTHRU_0[2] ;
assign fivr_fsta_trigev__FEEDTHRU_1[1] = fivr_fsta_trigev__FEEDTHRU_0[1] ;
assign fivr_fsta_trigev__FEEDTHRU_1[0] = fivr_fsta_trigev__FEEDTHRU_0[0] ;
assign i_fivr_pwrdwn_b__FEEDTHRU_1 = i_fivr_pwrdwn_b__FEEDTHRU_0 ;
assign i_fivr_pwm_clk_valid__FEEDTHRU_1 = i_fivr_pwm_clk_valid__FEEDTHRU_0 ;
assign vin_pwrgood_rst_b__FEEDTHRU_1 = vin_pwrgood_rst_b__FEEDTHRU_0 ;
assign vin_pwrgood_iso_b__FEEDTHRU_1 = vin_pwrgood_iso_b__FEEDTHRU_0 ;
assign ras_cpu_tile_fivr_o_vrci_event__FEEDTHRU_1 = ras_cpu_tile_fivr_o_vrci_event__FEEDTHRU_0 ;
assign fivr_i_bgr_good_rst_b__FEEDTHRU_1 = fivr_i_bgr_good_rst_b__FEEDTHRU_0 ;
assign vinf_pwrgood_iso_b__FEEDTHRU_1 = vinf_pwrgood_iso_b__FEEDTHRU_0 ;
assign vinf_pwrgood_iso_b__FEEDTHRU_2 = vinf_pwrgood_iso_b__FEEDTHRU_0 ;
assign vinf_pwrgood_rst_b_cv__FEEDTHRU_1 = vinf_pwrgood_rst_b_cv ;
assign vinf_pwrgood_rst_b_cv__FEEDTHRU_2 = vinf_pwrgood_rst_b_cv ;
assign vinf_pwrgood_rst_b_cv__FEEDTHRU_3 = vinf_pwrgood_rst_b_cv ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_VALID__FEEDTHRU_1 = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_VALID__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_VALID__FEEDTHRU_2 = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_RSP_VALID__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_VALID__FEEDTHRU_1 = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_VALID__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_VALID__FEEDTHRU_2 = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_REQ_VALID__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_VALID__FEEDTHRU_1 = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_VALID__FEEDTHRU_0 ;
assign llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_VALID__FEEDTHRU_2 = llcsf_wrap_llsip_s_idiflop_core_pld_U2C_DATA_VALID__FEEDTHRU_0 ;
assign \core_physical_group_id_strap[6] = 1'b0 ;

miscp_core_pca_dft miscp_core_pca_dft ( 
    .clk_x8clk_adop_miscp_sc_clkout ( clk_x8clk_adop_miscp_sc_clkout ) , 
    .clk_ref400_pdop_div_by_4_miscp_core_clkfree ( miscp_core_pca_dft_clk_ref400_pdop_div_by_4_miscp_core_clkfree ) , 
    .clk_ref400_pdop_div_by_4_miscp_core_clkout ( miscp_core_pca_dft_clk_ref400_pdop_div_by_4_miscp_core_clkout ) , 
    .clk_ref400_pdop_miscp_core_clkfree ( miscp_core_pca_dft_clk_ref400_pdop_miscp_core_clkfree ) , 
    .clk_ref400_pdop_miscp_core_clkout ( miscp_core_pca_dft_clk_ref400_pdop_miscp_core_clkout ) , 
    .clk_x8clk_pdop_miscp_core_clkout ( miscp_core_pca_dft_clk_x8clk_pdop_miscp_core_clkout ) , 
    .miscp_core_usc_clk_ref100_fdop_scanclk ( miscp_core_pca_dft_miscp_core_usc_clk_ref100_fdop_scanclk ) , 
    .miscp_core_usc_clk_ref400_fdop_scanclk ( miscp_core_pca_dft_miscp_core_usc_clk_ref400_fdop_scanclk ) , 
    .miscp_core_usc_clk_x8clk_fdop_scanclk ( miscp_core_pca_dft_miscp_core_usc_clk_x8clk_fdop_scanclk ) , 
    .sgl_clk_bypassclk ( sgl_clk_bypassclk ) , 
    .clk_ref400_stagep72_0__FEEDTHRU ( clk_ref400_stagep72_0__FEEDTHRU ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__clk_ref400_clk_ref400_stagep6_cell0__PUSHDOWN ( 
    .clk ( clk_ref400_adop_clkout_miscp_core ) , 
    .clkout ( clk_ref400_stagep6_0__FEEDTHRU ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__clk_ref400_clk_ref400_stagep72_cell0__PUSHDOWN ( 
    .clk ( clk_ref400_stagep6_0__FEEDTHRU ) , 
    .clkout ( clk_ref400_stagep72_0__FEEDTHRU ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__clk_ref400_clk_ref400_stagep7_cell0__PUSHDOWN ( 
    .clk ( clk_ref400_stagep6_0__FEEDTHRU ) , 
    .clkout ( clk_ref400_stagep7_0__FEEDTHRU ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__clk_ref400_clk_ref400_stagep81_cell0__PUSHDOWN ( 
    .clk ( clk_ref400_stagep7_0__FEEDTHRU ) , 
    .clkout ( clk_ref400_stagep81_0__FEEDTHRU ) ) ;
g1mgdsb00ab1o20x5 cpu_tile__clk_ref400_clk_ref400_stagep82_cell0__PUSHDOWN ( 
    .clk ( clk_ref400_stagep72_0__FEEDTHRU ) , 
    .clkout ( xi_ft_mimic_sgl_i_clk_pllrefclk ) ) ;
g1mgdsb00ab1o20x5 cpu_tile__clk_ref400_clk_ref400_stagep83_cell0__PUSHDOWN ( 
    .clk ( clk_ref400_stagep72_0__FEEDTHRU ) , 
    .clkout ( xi_ft_mimic_core_i_clk_sbclk ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__clk_ref400_clk_ref400_stagep91_cell0__PUSHDOWN ( 
    .clk ( clk_ref400_stagep81_0__FEEDTHRU ) , .clkout ( fivr_i_fci_x4_clk ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__x8clk_x8clk_stagep6_cell0__PUSHDOWN ( 
    .clk ( clk_x8clk_adop_miscp_sc_clkout ) , 
    .clkout ( x8clk_stagep6_0__FEEDTHRU ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__x8clk_x8clk_stagep7_cell0__PUSHDOWN ( 
    .clk ( x8clk_stagep6_0__FEEDTHRU ) , 
    .clkout ( x8clk_stagep7_0__FEEDTHRU ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__x8clk_x8clk_stagep8_cell0__PUSHDOWN ( 
    .clk ( x8clk_stagep7_0__FEEDTHRU ) , 
    .clkout ( x8clk_stagep8_0__FEEDTHRU ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__x8clk_x8clk_stagep9_cell0__PUSHDOWN ( 
    .clk ( x8clk_stagep8_0__FEEDTHRU ) , 
    .clkout ( xi_ft_mimic_core_i_clk_dtf ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__xtalclk_xtalclk_stagep6_cell0__PUSHDOWN ( 
    .clk ( xi_ft_mimic_clk_xtalclk_adop_out ) , 
    .clkout ( xtalclk_stagep6_0__FEEDTHRU ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__xtalclk_xtalclk_stagep7_cell0__PUSHDOWN ( 
    .clk ( xtalclk_stagep6_0__FEEDTHRU ) , 
    .clkout ( xtalclk_stagep7_0__FEEDTHRU ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__xtalclk_xtalclk_stagep8_cell0__PUSHDOWN ( 
    .clk ( xtalclk_stagep7_0__FEEDTHRU ) , 
    .clkout ( xtalclk_stagep8_0__FEEDTHRU ) ) ;
g1mgdsi00ab1o80x5 cpu_tile__xtalclk_xtalclk_stagep9_cell0__PUSHDOWN ( 
    .clk ( xtalclk_stagep8_0__FEEDTHRU ) , 
    .clkout ( xi_ft_mimic_core_i_clk_xtalclk ) ) ;
endmodule
