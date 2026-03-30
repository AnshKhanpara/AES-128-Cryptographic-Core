`timescale 1ns / 1ps

module TB_KEY_EXPANSION;

    reg  [7:0] key_in  [0:3][0:3];
    wire [7:0] key_out [0:10][0:3][0:3];

    integer r, row, col;

    // DUT
    KEY_EXPANSION DUT (
        .key_in (key_in),
        .key_out(key_out)
    );

    initial begin
        // AES-128 test key: 000102030405060708090a0b0c0d0e0f
        // Column-major (AES state format)

        key_in[0][0] = 8'h00;  key_in[0][1] = 8'h04;  key_in[0][2] = 8'h08;  key_in[0][3] = 8'h0c;
        key_in[1][0] = 8'h01;  key_in[1][1] = 8'h05;  key_in[1][2] = 8'h09;  key_in[1][3] = 8'h0d;
        key_in[2][0] = 8'h02;  key_in[2][1] = 8'h06;  key_in[2][2] = 8'h0a;  key_in[2][3] = 8'h0e;
        key_in[3][0] = 8'h03;  key_in[3][1] = 8'h07;  key_in[3][2] = 8'h0b;  key_in[3][3] = 8'h0f;

        #1;

        $display("==============================================");
        $display(" AES-128 KEY EXPANSION OUTPUT (11 ROUND KEYS)");
        $display("==============================================\n");

        // Print all 11 round keys
        for (r = 0; r < 11; r = r + 1) begin
            $display("Round %0d key:", r);

            for (row = 0; row < 4; row = row + 1) begin
                $display("%02h %02h %02h %02h",
                    key_out[r][row][0],
                    key_out[r][row][1],
                    key_out[r][row][2],
                    key_out[r][row][3]
                );
            end

            $display("");
        end

        $display("==============================================");
        $finish;
    end

endmodule
