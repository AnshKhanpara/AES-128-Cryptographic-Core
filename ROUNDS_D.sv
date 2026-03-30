module ROUNDS_D (
    input  logic [7:0] in  [0:3][0:3],
    input  logic [7:0] key [0:3][0:3],
    output logic [7:0] out [0:3][0:3]
);

reg [7:0] inv_sbox [0:15][0:15];

initial begin
    inv_sbox[0][0]=8'h52; inv_sbox[0][1]=8'h09; inv_sbox[0][2]=8'h6a; inv_sbox[0][3]=8'hd5;
    inv_sbox[0][4]=8'h30; inv_sbox[0][5]=8'h36; inv_sbox[0][6]=8'ha5; inv_sbox[0][7]=8'h38;
    inv_sbox[0][8]=8'hbf; inv_sbox[0][9]=8'h40; inv_sbox[0][10]=8'ha3; inv_sbox[0][11]=8'h9e;
    inv_sbox[0][12]=8'h81; inv_sbox[0][13]=8'hf3; inv_sbox[0][14]=8'hd7; inv_sbox[0][15]=8'hfb;

    inv_sbox[1][0]=8'h7c; inv_sbox[1][1]=8'he3; inv_sbox[1][2]=8'h39; inv_sbox[1][3]=8'h82;
    inv_sbox[1][4]=8'h9b; inv_sbox[1][5]=8'h2f; inv_sbox[1][6]=8'hff; inv_sbox[1][7]=8'h87;
    inv_sbox[1][8]=8'h34; inv_sbox[1][9]=8'h8e; inv_sbox[1][10]=8'h43; inv_sbox[1][11]=8'h44;
    inv_sbox[1][12]=8'hc4; inv_sbox[1][13]=8'hde; inv_sbox[1][14]=8'he9; inv_sbox[1][15]=8'hcb;

    inv_sbox[2][0]=8'h54; inv_sbox[2][1]=8'h7b; inv_sbox[2][2]=8'h94; inv_sbox[2][3]=8'h32;
    inv_sbox[2][4]=8'ha6; inv_sbox[2][5]=8'hc2; inv_sbox[2][6]=8'h23; inv_sbox[2][7]=8'h3d;
    inv_sbox[2][8]=8'hee; inv_sbox[2][9]=8'h4c; inv_sbox[2][10]=8'h95; inv_sbox[2][11]=8'h0b;
    inv_sbox[2][12]=8'h42; inv_sbox[2][13]=8'hfa; inv_sbox[2][14]=8'hc3; inv_sbox[2][15]=8'h4e;

    inv_sbox[3][0]=8'h08; inv_sbox[3][1]=8'h2e; inv_sbox[3][2]=8'ha1; inv_sbox[3][3]=8'h66;
    inv_sbox[3][4]=8'h28; inv_sbox[3][5]=8'hd9; inv_sbox[3][6]=8'h24; inv_sbox[3][7]=8'hb2;
    inv_sbox[3][8]=8'h76; inv_sbox[3][9]=8'h5b; inv_sbox[3][10]=8'ha2; inv_sbox[3][11]=8'h49;
    inv_sbox[3][12]=8'h6d; inv_sbox[3][13]=8'h8b; inv_sbox[3][14]=8'hd1; inv_sbox[3][15]=8'h25;

    inv_sbox[4][0]=8'h72; inv_sbox[4][1]=8'hf8; inv_sbox[4][2]=8'hf6; inv_sbox[4][3]=8'h64;
    inv_sbox[4][4]=8'h86; inv_sbox[4][5]=8'h68; inv_sbox[4][6]=8'h98; inv_sbox[4][7]=8'h16;
    inv_sbox[4][8]=8'hd4; inv_sbox[4][9]=8'ha4; inv_sbox[4][10]=8'h5c; inv_sbox[4][11]=8'hcc;
    inv_sbox[4][12]=8'h5d; inv_sbox[4][13]=8'h65; inv_sbox[4][14]=8'hb6; inv_sbox[4][15]=8'h92;

    inv_sbox[5][0]=8'h6c; inv_sbox[5][1]=8'h70; inv_sbox[5][2]=8'h48; inv_sbox[5][3]=8'h50;
    inv_sbox[5][4]=8'hfd; inv_sbox[5][5]=8'hed; inv_sbox[5][6]=8'hb9; inv_sbox[5][7]=8'hda;
    inv_sbox[5][8]=8'h5e; inv_sbox[5][9]=8'h15; inv_sbox[5][10]=8'h46; inv_sbox[5][11]=8'h57;
    inv_sbox[5][12]=8'ha7; inv_sbox[5][13]=8'h8d; inv_sbox[5][14]=8'h9d; inv_sbox[5][15]=8'h84;

    inv_sbox[6][0]=8'h90; inv_sbox[6][1]=8'hd8; inv_sbox[6][2]=8'hab; inv_sbox[6][3]=8'h00;
    inv_sbox[6][4]=8'h8c; inv_sbox[6][5]=8'hbc; inv_sbox[6][6]=8'hd3; inv_sbox[6][7]=8'h0a;
    inv_sbox[6][8]=8'hf7; inv_sbox[6][9]=8'he4; inv_sbox[6][10]=8'h58; inv_sbox[6][11]=8'h05;
    inv_sbox[6][12]=8'hb8; inv_sbox[6][13]=8'hb3; inv_sbox[6][14]=8'h45; inv_sbox[6][15]=8'h06;

    inv_sbox[7][0]=8'hd0; inv_sbox[7][1]=8'h2c; inv_sbox[7][2]=8'h1e; inv_sbox[7][3]=8'h8f;
    inv_sbox[7][4]=8'hca; inv_sbox[7][5]=8'h3f; inv_sbox[7][6]=8'h0f; inv_sbox[7][7]=8'h02;
    inv_sbox[7][8]=8'hc1; inv_sbox[7][9]=8'haf; inv_sbox[7][10]=8'hbd; inv_sbox[7][11]=8'h03;
    inv_sbox[7][12]=8'h01; inv_sbox[7][13]=8'h13; inv_sbox[7][14]=8'h8a; inv_sbox[7][15]=8'h6b;

    inv_sbox[8][0]=8'h3a; inv_sbox[8][1]=8'h91; inv_sbox[8][2]=8'h11; inv_sbox[8][3]=8'h41;
    inv_sbox[8][4]=8'h4f; inv_sbox[8][5]=8'h67; inv_sbox[8][6]=8'hdc; inv_sbox[8][7]=8'hea;
    inv_sbox[8][8]=8'h97; inv_sbox[8][9]=8'hf2; inv_sbox[8][10]=8'hcf; inv_sbox[8][11]=8'hce;
    inv_sbox[8][12]=8'hf0; inv_sbox[8][13]=8'hb4; inv_sbox[8][14]=8'he6; inv_sbox[8][15]=8'h73;

    inv_sbox[9][0]=8'h96; inv_sbox[9][1]=8'hac; inv_sbox[9][2]=8'h74; inv_sbox[9][3]=8'h22;
    inv_sbox[9][4]=8'he7; inv_sbox[9][5]=8'had; inv_sbox[9][6]=8'h35; inv_sbox[9][7]=8'h85;
    inv_sbox[9][8]=8'he2; inv_sbox[9][9]=8'hf9; inv_sbox[9][10]=8'h37; inv_sbox[9][11]=8'he8;
    inv_sbox[9][12]=8'h1c; inv_sbox[9][13]=8'h75; inv_sbox[9][14]=8'hdf; inv_sbox[9][15]=8'h6e;

    inv_sbox[10][0]=8'h47; inv_sbox[10][1]=8'hf1; inv_sbox[10][2]=8'h1a; inv_sbox[10][3]=8'h71;
    inv_sbox[10][4]=8'h1d; inv_sbox[10][5]=8'h29; inv_sbox[10][6]=8'hc5; inv_sbox[10][7]=8'h89;
    inv_sbox[10][8]=8'h6f; inv_sbox[10][9]=8'hb7; inv_sbox[10][10]=8'h62; inv_sbox[10][11]=8'h0e;
    inv_sbox[10][12]=8'haa; inv_sbox[10][13]=8'h18; inv_sbox[10][14]=8'hbe; inv_sbox[10][15]=8'h1b;

    inv_sbox[11][0]=8'hfc; inv_sbox[11][1]=8'h56; inv_sbox[11][2]=8'h3e; inv_sbox[11][3]=8'h4b;
    inv_sbox[11][4]=8'hc6; inv_sbox[11][5]=8'hd2; inv_sbox[11][6]=8'h79; inv_sbox[11][7]=8'h20;
    inv_sbox[11][8]=8'h9a; inv_sbox[11][9]=8'hdb; inv_sbox[11][10]=8'hc0; inv_sbox[11][11]=8'hfe;
    inv_sbox[11][12]=8'h78; inv_sbox[11][13]=8'hcd; inv_sbox[11][14]=8'h5a; inv_sbox[11][15]=8'hf4;

    inv_sbox[12][0]=8'h1f; inv_sbox[12][1]=8'hdd; inv_sbox[12][2]=8'ha8; inv_sbox[12][3]=8'h33;
    inv_sbox[12][4]=8'h88; inv_sbox[12][5]=8'h07; inv_sbox[12][6]=8'hc7; inv_sbox[12][7]=8'h31;
    inv_sbox[12][8]=8'hb1; inv_sbox[12][9]=8'h12; inv_sbox[12][10]=8'h10; inv_sbox[12][11]=8'h59;
    inv_sbox[12][12]=8'h27; inv_sbox[12][13]=8'h80; inv_sbox[12][14]=8'hec; inv_sbox[12][15]=8'h5f;

    inv_sbox[13][0]=8'h60; inv_sbox[13][1]=8'h51; inv_sbox[13][2]=8'h7f; inv_sbox[13][3]=8'ha9;
    inv_sbox[13][4]=8'h19; inv_sbox[13][5]=8'hb5; inv_sbox[13][6]=8'h4a; inv_sbox[13][7]=8'h0d;
    inv_sbox[13][8]=8'h2d; inv_sbox[13][9]=8'he5; inv_sbox[13][10]=8'h7a; inv_sbox[13][11]=8'h9f;
    inv_sbox[13][12]=8'h93; inv_sbox[13][13]=8'hc9; inv_sbox[13][14]=8'h9c; inv_sbox[13][15]=8'hef;

    inv_sbox[14][0]=8'ha0; inv_sbox[14][1]=8'he0; inv_sbox[14][2]=8'h3b; inv_sbox[14][3]=8'h4d;
    inv_sbox[14][4]=8'hae; inv_sbox[14][5]=8'h2a; inv_sbox[14][6]=8'hf5; inv_sbox[14][7]=8'hb0;
    inv_sbox[14][8]=8'hc8; inv_sbox[14][9]=8'heb; inv_sbox[14][10]=8'hbb; inv_sbox[14][11]=8'h3c;
    inv_sbox[14][12]=8'h83; inv_sbox[14][13]=8'h53; inv_sbox[14][14]=8'h99; inv_sbox[14][15]=8'h61;

    inv_sbox[15][0]=8'h17; inv_sbox[15][1]=8'h2b; inv_sbox[15][2]=8'h04; inv_sbox[15][3]=8'h7e;
    inv_sbox[15][4]=8'hba; inv_sbox[15][5]=8'h77; inv_sbox[15][6]=8'hd6; inv_sbox[15][7]=8'h26;
    inv_sbox[15][8]=8'he1; inv_sbox[15][9]=8'h69; inv_sbox[15][10]=8'h14; inv_sbox[15][11]=8'h63;
    inv_sbox[15][12]=8'h55; inv_sbox[15][13]=8'h21; inv_sbox[15][14]=8'h0c; inv_sbox[15][15]=8'h7d;
end
    


logic [7:0] InvShiftRows [0:3][0:3];

///--- InvShiftRows ---///

// row 0
assign InvShiftRows[0][0] = in[0][0];
assign InvShiftRows[0][1] = in[0][1];
assign InvShiftRows[0][2] = in[0][2];
assign InvShiftRows[0][3] = in[0][3];

// row 1
assign InvShiftRows[1][0] = in[1][3];
assign InvShiftRows[1][1] = in[1][0];
assign InvShiftRows[1][2] = in[1][1];
assign InvShiftRows[1][3] = in[1][2];

// row 2
assign InvShiftRows[2][0] = in[2][2];
assign InvShiftRows[2][1] = in[2][3];
assign InvShiftRows[2][2] = in[2][0];
assign InvShiftRows[2][3] = in[2][1];

// row 3
assign InvShiftRows[3][0] = in[3][1];
assign InvShiftRows[3][1] = in[3][2];
assign InvShiftRows[3][2] = in[3][3];
assign InvShiftRows[3][3] = in[3][0];

///--- InvSubBytes ---///
logic [7:0] InvSubBytes [0:3][0:3];

genvar i,j;

generate

for(i=0;i<4;i++)
begin : rows
    for(j=0;j<4;j++)
    begin : cols
       assign InvSubBytes[i][j] = inv_sbox[InvShiftRows[i][j][7:4]]
                                         [InvShiftRows[i][j][3:0]];

    end
end

endgenerate


///--- AddRoundKey ---///

logic [7:0] AddRoundKey [0:3][0:3];

genvar r,c;

generate

for(c=0;c<4;c++)
begin : col
    for(r=0;r<4;r++)
    begin : row
       assign AddRoundKey[r][c] = InvSubBytes[r][c] ^ key[r][c];
    end
end

endgenerate

///--- InvMixColumns ---///

logic [7:0] InvMixColumns [0:3][0:3];


function [7:0] xtimes;
    input [7:0] x;
    begin 
        xtimes = (x << 1) ^ (!x[7] ? 8'h00 : 8'h1b) ;
    end
endfunction

function [7:0] mul_by_9;

    input [7:0] x;
    
    begin 
        mul_by_9  = xtimes(xtimes(xtimes(x))) ^ x;
    end

endfunction

function [7:0] mul_by_b; // b = 1011 = 11 = 8 + 2 + 1

    input [7:0] x;
    
    begin 
        mul_by_b  = xtimes(xtimes(xtimes(x))) ^ (xtimes(x)) ^ (x);
    end

endfunction

function [7:0] mul_by_d; // d = 1100 = 13 = 8 + 4 + 1

    input [7:0] x;
    
    begin 
        mul_by_d  = xtimes(xtimes(xtimes(x))) ^ xtimes(xtimes(x)) ^ (x);
    end

endfunction

function [7:0] mul_by_e; // e = 1110 = 14 = 8 + 4 + 2

    input [7:0] x;
    
    begin 
        mul_by_e  = xtimes(xtimes(xtimes(x))) ^ xtimes(xtimes(x)) ^ xtimes(x);
    end

endfunction


// col 0
assign InvMixColumns[0][0] =   mul_by_e(AddRoundKey[0][0]) ^ mul_by_b(AddRoundKey[1][0]) ^ mul_by_d(AddRoundKey[2][0]) ^ mul_by_9(AddRoundKey[3][0]);
assign InvMixColumns[1][0] =   mul_by_9(AddRoundKey[0][0]) ^ mul_by_e(AddRoundKey[1][0]) ^ mul_by_b(AddRoundKey[2][0]) ^ mul_by_d(AddRoundKey[3][0]);
assign InvMixColumns[2][0] =   mul_by_d(AddRoundKey[0][0]) ^ mul_by_9(AddRoundKey[1][0]) ^ mul_by_e(AddRoundKey[2][0]) ^ mul_by_b(AddRoundKey[3][0]);
assign InvMixColumns[3][0] =   mul_by_b(AddRoundKey[0][0]) ^ mul_by_d(AddRoundKey[1][0]) ^ mul_by_9(AddRoundKey[2][0]) ^ mul_by_e(AddRoundKey[3][0]);

// col 1
assign InvMixColumns[0][1] =   mul_by_e(AddRoundKey[0][1]) ^ mul_by_b(AddRoundKey[1][1]) ^ mul_by_d(AddRoundKey[2][1]) ^ mul_by_9(AddRoundKey[3][1]);
assign InvMixColumns[1][1] =   mul_by_9(AddRoundKey[0][1]) ^ mul_by_e(AddRoundKey[1][1]) ^ mul_by_b(AddRoundKey[2][1]) ^ mul_by_d(AddRoundKey[3][1]);
assign InvMixColumns[2][1] =   mul_by_d(AddRoundKey[0][1]) ^ mul_by_9(AddRoundKey[1][1]) ^ mul_by_e(AddRoundKey[2][1]) ^ mul_by_b(AddRoundKey[3][1]);
assign InvMixColumns[3][1] =   mul_by_b(AddRoundKey[0][1]) ^ mul_by_d(AddRoundKey[1][1]) ^ mul_by_9(AddRoundKey[2][1]) ^ mul_by_e(AddRoundKey[3][1]);

// col 2 
assign InvMixColumns[0][2] =   mul_by_e(AddRoundKey[0][2]) ^ mul_by_b(AddRoundKey[1][2]) ^ mul_by_d(AddRoundKey[2][2]) ^ mul_by_9(AddRoundKey[3][2]);
assign InvMixColumns[1][2] =   mul_by_9(AddRoundKey[0][2]) ^ mul_by_e(AddRoundKey[1][2]) ^ mul_by_b(AddRoundKey[2][2]) ^ mul_by_d(AddRoundKey[3][2]);
assign InvMixColumns[2][2] =   mul_by_d(AddRoundKey[0][2]) ^ mul_by_9(AddRoundKey[1][2]) ^ mul_by_e(AddRoundKey[2][2]) ^ mul_by_b(AddRoundKey[3][2]);
assign InvMixColumns[3][2] =   mul_by_b(AddRoundKey[0][2]) ^ mul_by_d(AddRoundKey[1][2]) ^ mul_by_9(AddRoundKey[2][2]) ^ mul_by_e(AddRoundKey[3][2]);
// col 3
assign InvMixColumns[0][3] =   mul_by_e(AddRoundKey[0][3]) ^ mul_by_b(AddRoundKey[1][3]) ^ mul_by_d(AddRoundKey[2][3]) ^ mul_by_9(AddRoundKey[3][3]);
assign InvMixColumns[1][3] =   mul_by_9(AddRoundKey[0][3]) ^ mul_by_e(AddRoundKey[1][3]) ^ mul_by_b(AddRoundKey[2][3]) ^ mul_by_d(AddRoundKey[3][3]);
assign InvMixColumns[2][3] =   mul_by_d(AddRoundKey[0][3]) ^ mul_by_9(AddRoundKey[1][3]) ^ mul_by_e(AddRoundKey[2][3]) ^ mul_by_b(AddRoundKey[3][3]);
assign InvMixColumns[3][3] =   mul_by_b(AddRoundKey[0][3]) ^ mul_by_d(AddRoundKey[1][3]) ^ mul_by_9(AddRoundKey[2][3]) ^ mul_by_e(AddRoundKey[3][3]);


assign out = InvMixColumns;
endmodule