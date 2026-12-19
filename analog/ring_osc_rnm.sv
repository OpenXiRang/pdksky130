`timescale 1ps/1fs
module pdksky130_ring_osc_rnm (en, trim_0, trim_1, osc_out);
  input en;
  input trim_0;
  input trim_1;
  output reg osc_out;
  real vdd_v = 1.8;
  always @(*) begin
    osc_out = en;
  end
endmodule
