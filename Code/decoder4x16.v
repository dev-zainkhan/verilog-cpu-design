
module dec4x1(do,d1,d2,d3,d4,d5,d6,d7,d8,d9,d10,d11,d12,d13,d14,d15,a,b,c,d);
output do,d1,d2,d3,d4,d5,d6,d7,d8,d9,d10,d11,d12,d13,d14,d15;
input a,b,c,d;
wire anot,bnot,cnot,dnot;

not n1(anot,a);
not n2(bnot,b);
not n3(cnot,c);
not n4(dnot,d);

and a1(do,  anot, bnot, cnot, dnot);
and a2(d1,  anot, bnot, cnot, d);
and a3(d2,  anot, bnot, c,    dnot);
and a4(d3,  anot, bnot, c,    d);

and a5(d4,  anot, b,    cnot, dnot);
and a6(d5,  anot, b,    cnot, d);
and a7(d6,  anot, b,    c,    dnot);
and a8(d7,  anot, b,    c,    d);

and a9(d8,  a,    bnot, cnot, dnot);
and a10(d9, a,    bnot, cnot, d);
and a11(d10,a,    bnot, c,    dnot);
and a12(d11,a,    bnot, c,    d);

and a13(d12,a,    b,    cnot, dnot);
and a14(d13,a, b, cnot, d);

and a15(d14,a,    b,    c,    dnot);
and a16(d15,a,    b,    c,    d);

endmodule;