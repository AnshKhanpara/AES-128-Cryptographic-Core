`timescale 1ns / 1ps

module TB_AES();

reg  [127:0] plain_text; 
reg  [127:0] key;
reg          clk = 0; 
wire [127:0] cipher_text;

AES DUT(
    .plain_text(plain_text),
    .key(key),
    .clk(clk),
    .cipher_text(cipher_text)
);

always #5 clk = ~ clk;

initial 
begin 
    plain_text  = 128'h00112233445566778899aabbccddeeff;
    key = 128'h000102030405060708090a0b0c0d0e0f;   
    
//    plain_text  = 128'h00000000000000000000000000000000;
//    key = 128'h00000000000000000000000000000000;
    
    #110;
    
    $display("ciphertext = %h",cipher_text);
end
endmodule
