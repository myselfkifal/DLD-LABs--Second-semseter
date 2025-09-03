module Full_addder(x,y,z,c,s);
input x,y,z;
output c,s;
wire w1,w2,w3;
assign w1=x^y;
assign w2=x&y;
assign s=w1^z;
assign w3=w1&z;
assign c=w3|w2;

endmodule

module stim_full_adder;
reg x,y,z;
wire s,c;
Full_adder FA(x,y,z,c,s);
initial 
begin
x=0;
y=0;
z=0;
#20;
x=1;
y=0;
z=0;
#20;
x=0;
y=1;
z=1;
#20;
x=1;
y=1;
z=0;
#20;
x=1;
y=1;
z=1;
#20;
x=0;
y=0;
z=1;
#20;
x=0;
y=1;
z=0;
#20;
x=1;
y=0;
z=1;
#20;
end
endmodule
