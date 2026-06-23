
// Testbench code
module aqm_tb;
    reg clk, rst;
    reg [9:0] temp, humid, co2, co, voc;
    reg [7:0] so2, nox, pm25, pm10;
    wire [1:0] temp_alert, humid_alert, co2_alert, PM_alert;
    wire co_alert, so2_alert, nox_alert, voc_alert;
    wire [9:0] temp_display, humid_display, co2_display;

    air_quality_monitor aa1(
        clk, rst, temp, humid, co2, co, so2, nox, pm25, pm10, voc,
        temp_display, humid_display, co2_display,
        temp_alert, humid_alert, co2_alert, co_alert, so2_alert, nox_alert, PM_alert, voc_alert
    );

    initial begin
        clk = 0; 
        rst = 1; #40;
        rst = 0;
        temp = 10'd20; humid = 10'd60; co2 = 10'd300; co = 10'd100; so2 = 8'd2; nox = 8'd5; pm25 = 8'd20; pm10 = 8'd40; voc = 10'd200; #80;
        temp = 10'd2; humid = 10'd30; co2 = 10'd750; #80; 
        temp = 10'd34; humid = 10'd80; co2 = 10'd950; #80;
        temp = 10'd20; humid = 10'd60; co2 = 10'd300; co = 10'd250; #80;
        co = 10'd100; so2 = 8'd15; #80;
        so2 = 8'd2; nox = 8'd25; #80;
        nox = 8'd5; pm25 = 8'd45; pm10 = 8'd75; #80;
        pm25 = 8'd45; pm10 = 8'd25; #80;
        pm25 = 8'd15; pm10 = 8'd65; #80;
        voc = 10'd400; #80;
        $finish;
    end

    always #10 clk = ~clk;
endmodule
