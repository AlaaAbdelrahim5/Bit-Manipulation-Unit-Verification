#!/bin/bash

cd "$(dirname "${BASH_SOURCE[0]}")/.."

UVM_INCLUDE="/usr/cadence/installs/XCELIUM2503/tools.lnx86/methodology/UVM/CDNS-1.1d/sv/src"

# Ensure SIM_OUT is set and directory exists; run simulator from inside the sim folder
PROJ_ROOT=$(pwd)
SIM_OUT=${SIM_OUT:-sim}
SIM_OUT_ABS="$PROJ_ROOT/$SIM_OUT"
mkdir -p "$SIM_OUT_ABS"
export SIM_OUT_ABS

cd "$SIM_OUT_ABS"

# create a temporary filelist with paths adjusted for running from sim/
awk '{ if ($0 ~ /^\+/ || $0 ~ /^\s*$/ || $0 ~ /^#/) print $0; else print "..\/" $0 }' ../filelist.f > filelist.sim.f

# Run xrun from sim/ and point filelist and incdirs to parent dir; pass absolute SIM_OUT
xrun -64 -sv -timescale 1ns/1ps -f filelist.sim.f -top testbench -access +rwc -uvm +incdir+$UVM_INCLUDE +incdir+../tb/pkg +incdir+../tb/interfaces +incdir+../rtl -coverage all -covoverwrite -l xrun.log +SIM_OUT=$SIM_OUT_ABS "$@"
