module my_circuit2(A, B, C, D, O);
input A, B, C, D;
output O; 
wire w1, w2, w3, w4;
not n1(w1, A);
not n2(w2, B);
not n3(w3, C);
and a1(w4, w1, w2, w3, D);
assign O = w4;
endmodule

module stim_circuit2;
reg A, B, C, D;
wire O;
    
my_circuit2 c2(A, B, C, D, O);
    
initial
begin
 A=0;
 B=0;
 C=0;
 D=0;
 #20 A=0;
 B=0;
 C=0;
 D=1;
 #20 A=1;
 B=0;
 C=1;
 D=0;
 #20 $finish;
end
endmodule
