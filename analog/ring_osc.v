(* keep = "true", dont_touch = "true" *)
module pdksky130_ring_osc (en, trim_0, trim_1, osc_out);
  input en;
  input trim_0;
  input trim_1;
  output osc_out;
  // dont_touch sky130_fd_sc_hd standard-cell leaf (sky130_fd_sc_hd__inv_1/sky130_fd_sc_hd__dlygate4sd1_1)
  assign osc_out = en;
endmodule
