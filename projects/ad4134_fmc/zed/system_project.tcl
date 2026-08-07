###############################################################################
## Copyright (C) 2023, 2025 Analog Devices, Inc. All rights reserved.
### SPDX short identifier: ADIBSD
###############################################################################

source ../../../scripts/adi_env.tcl
source $ad_hdl_dir/projects/scripts/adi_project_xilinx.tcl
source $ad_hdl_dir/projects/scripts/adi_board.tcl

set MIN_IO [get_env_param MIN_IO 0]

adi_project ad4134_fmc_zed 0 [list \
  MIN_IO  $MIN_IO ]

adi_project_files ad4134_fmc_zed [list \
    "$ad_hdl_dir/library/common/ad_iobuf.v" \
    "system_top.v" \
    "system_constr.xdc"]

adi_project_run ad4134_fmc_zed
