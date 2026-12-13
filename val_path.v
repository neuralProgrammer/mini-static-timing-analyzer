module val_path (clk, in_d, out_q);
  input clk;
  input in_d;
  output out_q;
  wire n1, n2, n3, n4;

  DFF   FF_L0 (.CLK(clk), .D(in_d), .Q(n1));
  NAND2 G1    (.A(n1), .B(n1), .Y(n2));
  INV   G2    (.A(n2), .Y(n3));
  NOR2  G3    (.A(n3), .B(n3), .Y(n4));
  DFF   FF_C0 (.CLK(clk), .D(n4), .Q(out_q));
endmodule
