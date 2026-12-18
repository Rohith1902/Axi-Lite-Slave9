`timescale 1ns/1ps

module axi_slave #(
    parameter ADDR_W = 8,
    parameter DATA_W = 32
)(
    input logic aclk,
    input logic arst_n,
    //AW
    input logic awvalid,
    output logic awready,
    input logic [ADDR_W - 1: 0] awaddr,
    //W
    input logic wvalid,
    output logic wready,
    input logic [DATA_W-1:0] wdata,
    input logic [DATA_W/8-1:0] wstrb,
    //WR
    input logic bready,
    output logic bvalid,
    output logic [1:0] bresp,
    //RA
    input logic arvalid,
    output logic arready,
    input logic [ADDR_W-1:0] araddr,
    //RD
    output logic rvalid,
    input logic rready,
    output logic [DATA_W-1:0] rdata,
    output logic [1:0] rresp,
    //Hardware ports
    input logic [3:0] hw_event,
    output logic [DATA_W-1:0] ctrl_out
);

    logic [DATA_W-1:0] ctrl_reg;
    logic [DATA_W-1:0] status_reg;
    logic [DATA_W-1:0] scratch_reg;
    logic [DATA_W-1:0] event_reg;
    logic [ADDR_W-1:0] write_addr_reg;
    logic [ADDR_W-1:0] read_addr_reg;

    logic aw_done;
    logic w_done;

    logic [DATA_W-1:0] write_data_reg;
    logic [DATA_W/8-1:0] write_strb_reg;
    


    always_ff @(posedge aclk or negedge arst_n) begin

        if(!arst_n) begin

            awready <= 0;
            wready <= 0;
            bvalid <= 0;
            bresp <= '0;
            arready <= 0;
            rvalid <= 0;
            rdata <= '0;
            rresp <= '0;
            ctrl_out <= '0;

            ctrl_reg <= 0;
            status_reg <= 0;
            scratch_reg <= 0;
            event_reg <= 0;

            aw_done <= 0;
            w_done <= 0;

            write_addr_reg <= 0;
            read_addr_reg <= 0;

        end 

        else begin
            //AW implementation
            if(!aw_done) begin
                awready <= 1'b1;
                if (awvalid && awready) begin

                    write_addr_reg <= awaddr;
                    aw_done <= 1'b1;
                    awready <= 1'b0;

                end

            end 

            if(!w_done) begin
                
                wready <= 1'b1;

                if(wvalid && wready) begin
                    
                    write_data_reg <= wdata;
                    write_strb_reg <= wstrb;

                    w_done <= 1'b1;
                    w_ready <= 1'b0;

                end


            
        

        end

    end
    

endmodule
