- Tools: Yosys, nextpnr-himbaechel, Project Apicula (gowin_pack) and openFPGALoader
- Board: Sipeed Tang Nano 9K (GW1NR-LV9QN88PC6/I5)

Binary counter on the 6 LEDs of the board, 4 counts per second. Button S1 (pin 4)
resets the counter.

The project is already configured for the board. In TerosHDL:

1. With **Yosys** as the selected tool, run **Compile All** and then **Synthesis**.
2. Select **nextpnr** in the project configuration and run **Run Place & Route**
   and **Generate Bitstream**. The bitstream is `nextpnr_out.fs`, in the build
   folder of the project.
3. Run the command **TerosHDL: Load OpenFPGALoader Bitstream** and choose the
   board `tangnano9k`.

The bitstream is loaded in the SRAM of the FPGA, so it is lost when the board is
powered off.
