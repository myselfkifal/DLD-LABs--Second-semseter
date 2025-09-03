module my_xor_gate(in1, in2, out);
input in1, in2;
output out;
wire not_in1, not_in2, and1, and2;

not a1(not_in1, in1);
not a2(not_in2, in2);
and a3(and1, in1, not_in2);
and a4(and2, not_in1, in2);
or  a5(out, and1, and2);
endmodule


module stim_xor_gate;
reg in1, in2;
wire out;
my_xor_gate xor1(in1, in2, out);

initial begin
in1 = 0; in2 = 0;
#20 in1 = 0; in2 = 1;
#20 in1 = 1; in2 = 0;
#20 in1 = 1; in2 = 1;
#10 $finish;
end 
endmodule


