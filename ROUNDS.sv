`timescale 1ns / 1ps

module ROUNDS_EN(
    input [7:0] ip [0:3][0:3],  // row,col
    input [7:0] key [0:3][0:3],
    output [7:0] op [0:3][0:3]
    );
    
reg [7:0] sbox [0:15][0:15];   

initial begin
    sbox[0][0]=8'h63; sbox[0][1]=8'h7c; sbox[0][2]=8'h77; sbox[0][3]=8'h7b;
    sbox[0][4]=8'hf2; sbox[0][5]=8'h6b; sbox[0][6]=8'h6f; sbox[0][7]=8'hc5;
    sbox[0][8]=8'h30; sbox[0][9]=8'h01; sbox[0][10]=8'h67; sbox[0][11]=8'h2b;
    sbox[0][12]=8'hfe; sbox[0][13]=8'hd7; sbox[0][14]=8'hab; sbox[0][15]=8'h76;

    sbox[1][0]=8'hca; sbox[1][1]=8'h82; sbox[1][2]=8'hc9; sbox[1][3]=8'h7d;
    sbox[1][4]=8'hfa; sbox[1][5]=8'h59; sbox[1][6]=8'h47; sbox[1][7]=8'hf0;
    sbox[1][8]=8'had; sbox[1][9]=8'hd4; sbox[1][10]=8'ha2; sbox[1][11]=8'haf;
    sbox[1][12]=8'h9c; sbox[1][13]=8'ha4; sbox[1][14]=8'h72; sbox[1][15]=8'hc0;

    sbox[2][0]=8'hb7; sbox[2][1]=8'hfd; sbox[2][2]=8'h93; sbox[2][3]=8'h26;
    sbox[2][4]=8'h36; sbox[2][5]=8'h3f; sbox[2][6]=8'hf7; sbox[2][7]=8'hcc;
    sbox[2][8]=8'h34; sbox[2][9]=8'ha5; sbox[2][10]=8'he5; sbox[2][11]=8'hf1;
    sbox[2][12]=8'h71; sbox[2][13]=8'hd8; sbox[2][14]=8'h31; sbox[2][15]=8'h15;

    sbox[3][0]=8'h04; sbox[3][1]=8'hc7; sbox[3][2]=8'h23; sbox[3][3]=8'hc3;
    sbox[3][4]=8'h18; sbox[3][5]=8'h96; sbox[3][6]=8'h05; sbox[3][7]=8'h9a;
    sbox[3][8]=8'h07; sbox[3][9]=8'h12; sbox[3][10]=8'h80; sbox[3][11]=8'he2;
    sbox[3][12]=8'heb; sbox[3][13]=8'h27; sbox[3][14]=8'hb2; sbox[3][15]=8'h75;

    sbox[4][0]=8'h09; sbox[4][1]=8'h83; sbox[4][2]=8'h2c; sbox[4][3]=8'h1a;
    sbox[4][4]=8'h1b; sbox[4][5]=8'h6e; sbox[4][6]=8'h5a; sbox[4][7]=8'ha0;
    sbox[4][8]=8'h52; sbox[4][9]=8'h3b; sbox[4][10]=8'hd6; sbox[4][11]=8'hb3;
    sbox[4][12]=8'h29; sbox[4][13]=8'he3; sbox[4][14]=8'h2f; sbox[4][15]=8'h84;

    sbox[5][0]=8'h53; sbox[5][1]=8'hd1; sbox[5][2]=8'h00; sbox[5][3]=8'hed;
    sbox[5][4]=8'h20; sbox[5][5]=8'hfc; sbox[5][6]=8'hb1; sbox[5][7]=8'h5b;
    sbox[5][8]=8'h6a; sbox[5][9]=8'hcb; sbox[5][10]=8'hbe; sbox[5][11]=8'h39;
    sbox[5][12]=8'h4a; sbox[5][13]=8'h4c; sbox[5][14]=8'h58; sbox[5][15]=8'hcf;

    sbox[6][0]=8'hd0; sbox[6][1]=8'hef; sbox[6][2]=8'haa; sbox[6][3]=8'hfb;
    sbox[6][4]=8'h43; sbox[6][5]=8'h4d; sbox[6][6]=8'h33; sbox[6][7]=8'h85;
    sbox[6][8]=8'h45; sbox[6][9]=8'hf9; sbox[6][10]=8'h02; sbox[6][11]=8'h7f;
    sbox[6][12]=8'h50; sbox[6][13]=8'h3c; sbox[6][14]=8'h9f; sbox[6][15]=8'ha8;

    sbox[7][0]=8'h51; sbox[7][1]=8'ha3; sbox[7][2]=8'h40; sbox[7][3]=8'h8f;
    sbox[7][4]=8'h92; sbox[7][5]=8'h9d; sbox[7][6]=8'h38; sbox[7][7]=8'hf5;
    sbox[7][8]=8'hbc; sbox[7][9]=8'hb6; sbox[7][10]=8'hda; sbox[7][11]=8'h21;
    sbox[7][12]=8'h10; sbox[7][13]=8'hff; sbox[7][14]=8'hf3; sbox[7][15]=8'hd2;

    sbox[8][0]=8'hcd; sbox[8][1]=8'h0c; sbox[8][2]=8'h13; sbox[8][3]=8'hec;
    sbox[8][4]=8'h5f; sbox[8][5]=8'h97; sbox[8][6]=8'h44; sbox[8][7]=8'h17;
    sbox[8][8]=8'hc4; sbox[8][9]=8'ha7; sbox[8][10]=8'h7e; sbox[8][11]=8'h3d;
    sbox[8][12]=8'h64; sbox[8][13]=8'h5d; sbox[8][14]=8'h19; sbox[8][15]=8'h73;

    sbox[9][0]=8'h60; sbox[9][1]=8'h81; sbox[9][2]=8'h4f; sbox[9][3]=8'hdc;
    sbox[9][4]=8'h22; sbox[9][5]=8'h2a; sbox[9][6]=8'h90; sbox[9][7]=8'h88;
    sbox[9][8]=8'h46; sbox[9][9]=8'hee; sbox[9][10]=8'hb8; sbox[9][11]=8'h14;
    sbox[9][12]=8'hde; sbox[9][13]=8'h5e; sbox[9][14]=8'h0b; sbox[9][15]=8'hdb;

    sbox[10][0]=8'he0; sbox[10][1]=8'h32; sbox[10][2]=8'h3a; sbox[10][3]=8'h0a;
    sbox[10][4]=8'h49; sbox[10][5]=8'h06; sbox[10][6]=8'h24; sbox[10][7]=8'h5c;
    sbox[10][8]=8'hc2; sbox[10][9]=8'hd3; sbox[10][10]=8'hac; sbox[10][11]=8'h62;
    sbox[10][12]=8'h91; sbox[10][13]=8'h95; sbox[10][14]=8'he4; sbox[10][15]=8'h79;

    sbox[11][0]=8'he7; sbox[11][1]=8'hc8; sbox[11][2]=8'h37; sbox[11][3]=8'h6d;
    sbox[11][4]=8'h8d; sbox[11][5]=8'hd5; sbox[11][6]=8'h4e; sbox[11][7]=8'ha9;
    sbox[11][8]=8'h6c; sbox[11][9]=8'h56; sbox[11][10]=8'hf4; sbox[11][11]=8'hea;
    sbox[11][12]=8'h65; sbox[11][13]=8'h7a; sbox[11][14]=8'hae; sbox[11][15]=8'h08;

    sbox[12][0]=8'hba; sbox[12][1]=8'h78; sbox[12][2]=8'h25; sbox[12][3]=8'h2e;
    sbox[12][4]=8'h1c; sbox[12][5]=8'ha6; sbox[12][6]=8'hb4; sbox[12][7]=8'hc6;
    sbox[12][8]=8'he8; sbox[12][9]=8'hdd; sbox[12][10]=8'h74; sbox[12][11]=8'h1f;
    sbox[12][12]=8'h4b; sbox[12][13]=8'hbd; sbox[12][14]=8'h8b; sbox[12][15]=8'h8a;

    sbox[13][0]=8'h70; sbox[13][1]=8'h3e; sbox[13][2]=8'hb5; sbox[13][3]=8'h66;
    sbox[13][4]=8'h48; sbox[13][5]=8'h03; sbox[13][6]=8'hf6; sbox[13][7]=8'h0e;
    sbox[13][8]=8'h61; sbox[13][9]=8'h35; sbox[13][10]=8'h57; sbox[13][11]=8'hb9;
    sbox[13][12]=8'h86; sbox[13][13]=8'hc1; sbox[13][14]=8'h1d; sbox[13][15]=8'h9e;

    sbox[14][0]=8'he1; sbox[14][1]=8'hf8; sbox[14][2]=8'h98; sbox[14][3]=8'h11;
    sbox[14][4]=8'h69; sbox[14][5]=8'hd9; sbox[14][6]=8'h8e; sbox[14][7]=8'h94;
    sbox[14][8]=8'h9b; sbox[14][9]=8'h1e; sbox[14][10]=8'h87; sbox[14][11]=8'he9;
    sbox[14][12]=8'hce; sbox[14][13]=8'h55; sbox[14][14]=8'h28; sbox[14][15]=8'hdf;

    sbox[15][0]=8'h8c; sbox[15][1]=8'ha1; sbox[15][2]=8'h89; sbox[15][3]=8'h0d;
    sbox[15][4]=8'hbf; sbox[15][5]=8'he6; sbox[15][6]=8'h42; sbox[15][7]=8'h68;
    sbox[15][8]=8'h41; sbox[15][9]=8'h99; sbox[15][10]=8'h2d; sbox[15][11]=8'h0f;
    sbox[15][12]=8'hb0; sbox[15][13]=8'h54; sbox[15][14]=8'hbb; sbox[15][15]=8'h16;
end

wire [7:0] sub_bytes [0:3][0:3] ;    


///--- STEP 1 ---///
genvar i,j;

generate

    for(i=0;i<4;i=i+1)
    begin : ROW
        for(j=0;j<4;j=j+1)
        begin : COL 
            assign sub_bytes[i][j] = sbox[ip[i][j][7:4]][ip[i][j][3:0]];
        end 
    end

endgenerate

///--- STEP 2---///

wire [7:0] shifted_rows [0:3][0:3];

// row 0
assign shifted_rows[0][0] = sub_bytes[0][0];
assign shifted_rows[0][1] = sub_bytes[0][1];
assign shifted_rows[0][2] = sub_bytes[0][2];
assign shifted_rows[0][3] = sub_bytes[0][3];

// row 1
assign shifted_rows[1][0] = sub_bytes[1][1];
assign shifted_rows[1][1] = sub_bytes[1][2];
assign shifted_rows[1][2] = sub_bytes[1][3];
assign shifted_rows[1][3] = sub_bytes[1][0];

// row 2
assign shifted_rows[2][0] = sub_bytes[2][2];
assign shifted_rows[2][1] = sub_bytes[2][3];
assign shifted_rows[2][2] = sub_bytes[2][0];
assign shifted_rows[2][3] = sub_bytes[2][1];

// row 3
assign shifted_rows[3][0] = sub_bytes[3][3];
assign shifted_rows[3][1] = sub_bytes[3][0];
assign shifted_rows[3][2] = sub_bytes[3][1];
assign shifted_rows[3][3] = sub_bytes[3][2];


///--- STAGE 3 ---/// colum mixing 

wire [7:0] cm [0:3][0:3];

function [7:0] xtimes; // plain_text aes xtimes is fn used to multiple by 2 

    input [7:0] x;
    begin 
        xtimes = (x << 1) ^ (x[7] ? 8'h1b : 8'h00); 
        /* we use this bcz aes have GF(2^8) and we dont do the '+' 
        we use the xor operations so we donot consider the carry, and 
        if we have overflow then we xor it with the 1b else no changes */
    end
    
endfunction

function [7:0] mul_by_3;

    input [7:0] x;
    begin 
        mul_by_3 = xtimes(x) ^ x; // simply using x*2 + x concept
    end

endfunction

// col 0
assign cm[0][0] =   xtimes(shifted_rows[0][0]) ^ mul_by_3(shifted_rows[1][0]) ^         (shifted_rows[2][0]) ^         (shifted_rows[3][0]);
assign cm[1][0] =         (shifted_rows[0][0]) ^   xtimes(shifted_rows[1][0]) ^ mul_by_3(shifted_rows[2][0]) ^         (shifted_rows[3][0]);
assign cm[2][0] =         (shifted_rows[0][0]) ^         (shifted_rows[1][0]) ^   xtimes(shifted_rows[2][0]) ^ mul_by_3(shifted_rows[3][0]);
assign cm[3][0] = mul_by_3(shifted_rows[0][0]) ^         (shifted_rows[1][0]) ^         (shifted_rows[2][0]) ^   xtimes(shifted_rows[3][0]);

// col 1
assign cm[0][1] =   xtimes(shifted_rows[0][1]) ^ mul_by_3(shifted_rows[1][1]) ^         (shifted_rows[2][1]) ^         (shifted_rows[3][1]);
assign cm[1][1] =         (shifted_rows[0][1]) ^   xtimes(shifted_rows[1][1]) ^ mul_by_3(shifted_rows[2][1]) ^         (shifted_rows[3][1]);
assign cm[2][1] =         (shifted_rows[0][1]) ^         (shifted_rows[1][1]) ^   xtimes(shifted_rows[2][1]) ^ mul_by_3(shifted_rows[3][1]);
assign cm[3][1] = mul_by_3(shifted_rows[0][1]) ^         (shifted_rows[1][1]) ^         (shifted_rows[2][1]) ^   xtimes(shifted_rows[3][1]);

// col 2
assign cm[0][2] =   xtimes(shifted_rows[0][2]) ^ mul_by_3(shifted_rows[1][2]) ^         (shifted_rows[2][2]) ^         (shifted_rows[3][2]);
assign cm[1][2] =         (shifted_rows[0][2]) ^   xtimes(shifted_rows[1][2]) ^ mul_by_3(shifted_rows[2][2]) ^         (shifted_rows[3][2]);
assign cm[2][2] =         (shifted_rows[0][2]) ^         (shifted_rows[1][2]) ^   xtimes(shifted_rows[2][2]) ^ mul_by_3(shifted_rows[3][2]);
assign cm[3][2] = mul_by_3(shifted_rows[0][2]) ^         (shifted_rows[1][2]) ^         (shifted_rows[2][2]) ^   xtimes(shifted_rows[3][2]);

// col 3
assign cm[0][3] =   xtimes(shifted_rows[0][3]) ^ mul_by_3(shifted_rows[1][3]) ^         (shifted_rows[2][3]) ^         (shifted_rows[3][3]);
assign cm[1][3] =         (shifted_rows[0][3]) ^   xtimes(shifted_rows[1][3]) ^ mul_by_3(shifted_rows[2][3]) ^         (shifted_rows[3][3]);
assign cm[2][3] =         (shifted_rows[0][3]) ^         (shifted_rows[1][3]) ^   xtimes(shifted_rows[2][3]) ^ mul_by_3(shifted_rows[3][3]);
assign cm[3][3] = mul_by_3(shifted_rows[0][3]) ^         (shifted_rows[1][3]) ^         (shifted_rows[2][3]) ^   xtimes(shifted_rows[3][3]);


///--- STAGE 4---///

genvar r,c;

generate 
    for(r=0;r<4;r=r+1)
    begin : rows
        for(c=0;c<4;c=c+1)
        begin : cols
            assign op[r][c] = cm[r][c] ^ key[r][c];
        end
    end
endgenerate

endmodule
