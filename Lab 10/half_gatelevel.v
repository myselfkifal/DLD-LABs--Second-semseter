module Half_Data_Flow(a,b,s,c);
input a,b;
output s,c;
xor a1(s,a,b);
and b1(c,a,b);
endmodule

module stim_Half_Data_Level;
reg a,b;
wire s,c;
Half_Data_Flow r1(a,b,s,c);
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

