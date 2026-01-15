#!/bin/bash
cd "$(dirname "$0")/.."

# Ensure SIM_OUT is set and directory exists; run simulator from inside the sim folder
PROJ_ROOT=$(pwd)
SIM_OUT=${SIM_OUT:-sim}
SIM_OUT_ABS="$PROJ_ROOT/$SIM_OUT"
mkdir -p "$SIM_OUT_ABS"
export SIM_OUT_ABS

cd "$SIM_OUT_ABS"

xrun -gui \
     -64 \
     -sv \
     -uvm \
     -timescale 1ns/1ps \
     -f ../filelist.f \
     -top testbench \
     -access +rwc \
     +incdir+../tb/pkg \
     +incdir+../tb/interfaces \
     +incdir+../rtl \
     -debug_opt verisium_interactive \
     -source_debug \
     -lwdgen \
     -classlinedebug \
     -enable_tpe \
     -verisium \
     -ext_src_info \
     -ext_macro_src_info \
     +UVM_USE_COLOR \
     +SIM_OUT=$SIM_OUT_ABS

# create a temporary filelist with paths adjusted for running from sim/
awk '{ if ($0 ~ /^\+/ || $0 ~ /^\s*$/ || $0 ~ /^#/) print $0; else print "..\/" $0 }' ../filelist.f > filelist.sim.f

# run xrun using the temporary filelist
xrun -gui \
     -64 \
     -sv \
     -uvm \
     -timescale 1ns/1ps \
     -f filelist.sim.f \
     -top testbench \
     -access +rwc \
     +incdir+../tb/pkg \
     +incdir+../tb/interfaces \
     +incdir+../rtl \
     -debug_opt verisium_interactive \
     -source_debug \
     -lwdgen \
     -classlinedebug \
     -enable_tpe \
     -verisium \
     -ext_src_info \
     -ext_macro_src_info \
     +UVM_USE_COLOR \
     +SIM_OUT=$SIM_OUT
