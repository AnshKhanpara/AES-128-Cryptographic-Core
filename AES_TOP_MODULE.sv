`timescale 1ns / 1ps

module AES_TOP_MODULE(
    input [127:0] plaintext,
    input [127:0] key,
    input clk,
    output [127:0] plaintext_op
);

wire [127:0] cipher_text;   

AES AES_ENCRYPTION(
    .key(key),
    .plain_text(plaintext),
    .clk(clk),
    .cipher_text(cipher_text)
);

AES_DECRYPTION AES_DECRYPTION_(
    .key(key),
    .cipher_text(cipher_text),
    .clk(clk),
    .plain_text(plaintext_op)
);

endmodule