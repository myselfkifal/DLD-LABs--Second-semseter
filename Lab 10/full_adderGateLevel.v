module Full_Adder_Data_Level(x, y, z, a, b);
input x, y, z;
output a, b;
wire w1, w2, w3;
assign w1 = (x ^ y);
assign a = (w1 ^ z);
assign w2 = (w1 & z);
assign w3 = (x & y);
assign b = (w2 | w3);
endmodule
module stim_Full_Adder_Data_Level;
    reg x, y, z;
    wire a, b;
Full_Adder_Data_Level r1(x, y, z, a, b);

initial
begin 
x = 0; y = 0; z = 0;
#20;
x = 0; y = 0; z = 1;
#20;
x = 0; y = 1; z = 0;
#20;
x = 0; y = 1; z = 1;
#20;
x = 1; y = 0; z = 0;
#20;
x = 1; y = 0; z = 1;
#20;
x = 1; y = 1; z = 0;
#20;
x = 1; y = 1; z = 1;
#20;
end
endmodule

