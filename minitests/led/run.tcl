import_device eagle_s20.db -package BG256
read_verilog led.v
read_adc led.adc
optimize_rtl
optimize_gate
legalize_phy_inst
place
route
write_pnl led.pnl
bitgen -bit "led.bit" -version 0X00 -g ucode:000000000000000000000000 -info -log_file led.log
