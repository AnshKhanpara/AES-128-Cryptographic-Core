module AES_DECRYPTION(
    input [127:0] cipher_text,
    input [127:0] key,
    input  clk,
    output  [127:0] plain_text
    );
    
logic [7:0] buffer_in  [0:3][0:3];
logic [7:0] buffer_key [0:3][0:3];
logic [7:0] buffer_out [0:3][0:3]; 

logic [7:0] keys [0:10][0:3][0:3];
// packing array from the 128 bits data

genvar i,j;

generate 

for(i=0;i<4;i++)
begin : col
    for(j=0;j<4;j++)
    begin : row
        localparam int bytes = 4*i + j; 
        assign buffer_in[j][i] = cipher_text[127-bytes*8 -: 8];
        assign buffer_key[j][i] = key[127-8*bytes -: 8];
    end    
end
endgenerate


///--- GENERATING KEYS ---///
KEY_EXPANSION key_expansion(
    .key_in(buffer_key),
    .key_out(keys)
);

///--- PRE ROUND ---///
logic [7:0] state_0 [0:3][0:3];

genvar r,c;

generate 
for(c=0;c<4;c++)
begin : cols
    for(r=0;r<4;r++)
    begin : rows
        assign state_0[r][c] = keys[10][r][c] ^ buffer_in[r][c];
    end    
end


endgenerate
 
///--- ROUNDS 1-9 ---///
logic  [3:0] rounds_count      = 4'b0000;

logic  [7:0] state_current       [0:3][0:3];
logic  [7:0] state_last_round_ip [0:3][0:3];
logic  [7:0] state_next          [0:3][0:3];

ROUNDS_D rounds_1_9(
    .in(state_current),
    .key(keys[10 - rounds_count]),
    .out(state_next)
);

integer rr,cc;

always @(posedge clk)
begin 

    if(rounds_count == 4'd0)
    begin 
        for(rr = 0; rr < 4; rr = rr + 1)
            for(cc = 0; cc < 4; cc = cc + 1)
                state_current[rr][cc] <= state_0[rr][cc]; 
        
        rounds_count <= rounds_count + 1;
    end
    else if(rounds_count >= 4'd1 && rounds_count < 4'd9)
    begin 
        for(rr = 0; rr < 4; rr = rr + 1)
            for(cc = 0; cc < 4; cc = cc + 1)
                state_current[rr][cc] <= state_next[rr][cc]; 
                
        rounds_count <= rounds_count + 1;
    end
    else if(rounds_count  == 4'd9) 
    begin 
        for(rr = 0; rr < 4; rr = rr + 1)
            for(cc = 0; cc < 4; cc = cc + 1)
                state_last_round_ip[rr][cc] <= state_next[rr][cc]; 
                
        rounds_count <= 4'd11;
     end  
     else if(rounds_count == 4'd11)
     begin 
        rounds_count <= 4'd11;
     end
    
end

LAST_ROUNDS_D last_round(
    .in(state_last_round_ip),
    .out(buffer_out),
    .key(keys[0])
);

genvar ii,jj;

generate 

    for(ii = 0; ii < 4; ii = ii + 1)
    begin : iii
        for(jj = 0; jj < 4; jj = jj + 1)
        begin : jjj
        
            localparam int bytes = 4*ii + jj;
                        assign plain_text[127 - 8*bytes -: 8]  =  buffer_out[jj][ii];
        end
    end

endgenerate
endmodule
