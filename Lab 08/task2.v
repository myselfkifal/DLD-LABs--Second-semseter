module my_circuit1(A, B, C, Q);
input A, B, C;
output Q;
    
wire w1, w2;
    
and a1(w1, A, B);
not n1(w2, A);
and a2(w3, w2, C);
or o1(Q, w1, w3);
endmodule

module stim_circuit1;
reg A, B, C;
wire Q;
    my_circuit1 cc(A, B, C, Q);
    
initial
begin
A=1; B=0; C=1;
#20 A=0; B=0; C=1;
#20 A=1; B=1; C=1;
#20 $finish;
    end
endmodule
