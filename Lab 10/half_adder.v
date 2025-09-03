module Half_Gate(a,b,s,c);
input a,b;
output s,c;
assign s = a ^ b;
assign c = a & c;
endmodule

module stim_Half_Gate;
reg a,b;
wire s,c;
Half_Gate r1(a,b,s,c);
initial
begin
a=0;
b=0;
#20
a=0;
b=1;
#20
a=1;
b=0;
#20
a=1;
b=1;
end
endmodule

