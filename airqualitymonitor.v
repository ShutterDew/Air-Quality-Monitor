module air_quality_monitor (
    input clk,            // Clock signal
    input reset,          // Reset signal
    input [9:0] temp_data,  // Temperature sensor input (in Celsius)
    input [9:0] humid_data, // Humidity sensor input (in percentage)
    input [9:0] co2_data,   // Air quality sensor input (e.g., CO2 level in ppm)
    input [9:0] co_data,  // Carbon monoxide levels (ppm)
    input [7:0] so2_data,      // Sulphur Dioxide (SO2) sensor input (ppm)
    input [7:0] nox_data,      // Nitrogen Oxides (NOx) sensor input (ppm)
    input [7:0] pm25_data,     // Particulate Matter 2.5 sensor input (µg/m³)
    input [7:0] pm10_data,     // Particulate Matter 10 sensor input (µg/m³)
    input [9:0] voc_data,      // Volatile Organic Compounds (VOC) sensor input (ppm)
    output reg [9:0] temp_display,     
    output reg [9:0] humid_display,    
    output reg [9:0] co2_display,      
    output reg [1:0] temp_alert,           // Temperature alert
    output reg [1:0] humid_alert,          // Humidity alert
    output reg [1:0] co2_alert,            // Air quality alert
    output reg co_alert,              // Carbon Monoxide alert
    output reg so2_alert,              // Sulphur dioxide alert
    output reg nox_alert,              // Nitrogen oxides alert
    output reg [1:0] PM_alert,         // Particulate Matter alert
    output reg voc_alert               // VOC alert
);

    // Define thresholds 
    parameter TEMP_THRESHOLD_HIGH = 10'd32;   // 32°C
    parameter TEMP_THRESHOLD_LOW = 10'd10;   // 10°C
    parameter HUMID_THRESHOLD_HIGH = 10'd70; // 70%
    parameter HUMID_THRESHOLD_LOW = 10'd30;  // 30%
    parameter C02_THRESHOLD_1 = 10'd700;     // 700 ppm of carbon dioxide
    parameter C02_THRESHOLD_2 = 10'd900;     // 900 ppm of carbon dioxide
    parameter C0_THRESHOLD = 10'd210;        // 210 ppm of carbon monoxide
    parameter SO2_THRESHOLD = 8'd5;          // 5 ppm
    parameter NOX_THRESHOLD = 8'd10;         // 10 ppm
    parameter PM25_THRESHOLD = 8'd35;        // 35 µg/m³
    parameter PM10_THRESHOLD = 8'd50;        // 50 µg/m³
    parameter VOC_THRESHOLD = 10'd300;       // 300 ppm

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Reset all alerts to 0
            temp_alert = 2'b00;
            humid_alert = 2'b00;
            co2_alert = 2'b00;
            co_alert = 1'b0;
            so2_alert = 1'b0;
            nox_alert = 1'b0;
            PM_alert = 2'b00;
            voc_alert = 1'b0;
        end else begin
            // Check temperature thresholds
            if (temp_data >= TEMP_THRESHOLD_HIGH) begin
                temp_alert <= 2'b11;
                $display("Warning: High Ambient Temperature Levels");
            end else if (temp_data <= TEMP_THRESHOLD_LOW) begin
                temp_alert <= 2'b00;
                $display("Warning: Low Ambient Temperature Levels");
            end else begin
                temp_alert <= 2'b01; 
            end

            // Check humidity
            if (humid_data >= HUMID_THRESHOLD_HIGH) begin
                humid_alert <= 2'b11;
                $display("High Humidity Levels");
            end else if (humid_data <= HUMID_THRESHOLD_LOW) begin
                humid_alert <= 2'b00;
                $display("Low Humidity Levels");
            end else begin
                humid_alert <= 2'b01;
            end

            // Check air quality
            if (co2_data >= C02_THRESHOLD_2) begin
                co2_alert <= 2'b11;
                $display("Warning: Very Poor Air Quality: High Carbon Dioxide Concentrations Detected");
            end else if (co2_data >= C02_THRESHOLD_1) begin
                co2_alert <= 2'b01;
                $display("Warning: Poor Air Quality: Above Average Carbon Dioxide Levels Detected");
            end else begin
                co2_alert <= 2'b00;
            end

            // Checking Carbon Monoxide levels
            if (co_data > C0_THRESHOLD) begin
                co_alert <= 1;
                $display("Warning: Dangerous Levels of Carbon Monoxide Detected");
            end else begin
                co_alert <= 0;
            end

            // Checking SO2 levels
            if (so2_data > SO2_THRESHOLD) begin
                so2_alert <= 1;
                $display("Warning: Dangerous Levels of Sulphur Dioxide Detected");
            end else begin
                so2_alert <= 0;
            end

            // Checking Nitrogen Oxides levels
            if (nox_data > NOX_THRESHOLD) begin
                nox_alert <= 1;
                $display("Warning: Dangerous Levels of Nitrogen Oxides Detected");
            end else begin
                nox_alert <= 0;
            end

            // Checking Particulate Matter levels
            if (pm25_data > PM25_THRESHOLD && pm10_data > PM10_THRESHOLD) begin
                PM_alert <= 2'b11;
                $display("Warning: High Concentrations of Particulate Matter 2.5 and 10 Detected");
            end else if (pm25_data > PM25_THRESHOLD) begin
                PM_alert <= 2'b01;
                $display("Warning: High Concentrations of Particulate Matter 2.5 Detected");
            end else if (pm10_data > PM10_THRESHOLD) begin
                PM_alert <= 2'b10;
                $display("Warning: High Concentrations of Particulate Matter 10 Detected");
            end else begin
                PM_alert <= 2'b00;
            end

            // Checking VOC levels
            if (voc_data > VOC_THRESHOLD) begin
                voc_alert <= 1;
                $display("Warning: High Concentrations of Volatile Organic Compounds Detected");
            end else begin
                voc_alert <= 0;
            end
        end
    end

    // Displaying readings
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            temp_display <= 10'd0;
            humid_display <= 10'd0;
            co2_display <= 10'd0;
        end else begin
            temp_display <= (1 << (temp_data / 4)) - 1;
            humid_display <= (1 << (humid_data / 10)) - 1;
            co2_display <= (1 << (co2_data / 100)) - 1;
        end
    end

endmodule
