`timescale 1ns / 1ps
module AES(
    input  [127:0] plain_text, 
    input  [127:0] key,
    input          clk, 
    output [127:0] cipher_text 
    );
    
wire [7:0] buffer_in  [0:3][0:3];
wire [7:0] buffer_key [0:3][0:3];
wire [7:0] buffer_out [0:3][0:3];

wire [7:0] state_0             [0:3][0:3];
reg  [7:0] state_current       [0:3][0:3];
reg  [7:0] state_last_round_ip [0:3][0:3];
wire [7:0] state_next          [0:3][0:3];

// key and plain text unpacking
genvar i,j;

generate 

    for(i = 0; i < 4; i = i + 1)
    begin : col
        for(j = 0; j < 4; j = j + 1)
        begin : row
        
            localparam int bytes = 4*i+j;
            
            assign buffer_in[j][i]  =  plain_text[127 - 8*bytes -: 8];
            assign buffer_key[j][i] = key[127 - 8*bytes -: 8];
        end
    end

endgenerate

///--- generating the keys ---///

wire [7:0] keys [0:10][0:3][0:3];

KEY_EXPANSION key_expansion(
    .key_in(buffer_key),
    .key_out(keys)
);

///--- PRE-ROUND ---///

genvar r,c;

generate 

    for(c = 0; c < 4; c = c + 1)
    begin : cols
        for(r = 0; r < 4; r = r + 1)
        begin : rows
            assign state_0[r][c] = buffer_in[r][c] ^ keys[0][r][c];
        end
    end

endgenerate


///--- ROUND 1-9 ---///
reg [3:0] rounds_count = 4'b0000;

ROUNDS_EN rounds_1_9(
    .ip(state_current),
    .key(keys[rounds_count]),
    .op(state_next)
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

LAST_ROUND_EN last_round(
    .ip(state_last_round_ip),
    .op(buffer_out),
    .key(keys[10])
);

/// re packing the array to the cipher text

genvar ii,jj;

generate 

    for(ii = 0; ii < 4; ii = ii + 1)
    begin : iii
        for(jj = 0; jj < 4; jj = jj + 1)
        begin : jjj
        
            localparam int bytes = 4*ii + jj;
                        assign cipher_text[127 - 8*bytes -: 8]  =  buffer_out[jj][ii];
        end
    end

endgenerate
endmodule

