module apb4_slave_dut #(
  parameter int ADDR_W      = 32,
  parameter int DATA_W      = 32,
  parameter int DEPTH       = 16,
  parameter int WAIT_CYCLES = 0,
  parameter logic [DATA_W-1:0] RO_VALUE = 32'hDEAD_BEEF
)(
  input  logic                  pclk,
  input  logic                  presetn,
  input  logic                  psel,
  input  logic                  penable,
  input  logic                  pwrite,
  input  logic [ADDR_W-1:0]     paddr,
  input  logic [DATA_W-1:0]     pwdata,
  input  logic [DATA_W/8-1:0]   pstrb,
  input  logic [2:0]            pprot,

  output logic                  pready,
  output logic [DATA_W-1:0]     prdata,
  output logic                  pslverr
  
);

 initial
 $display("### DUT LOADED: %m  WAIT_CYCLES=%0d", WAIT_CYCLES);

  localparam int IDX_W = $clog2(DEPTH);
  localparam int LSB   = $clog2(DATA_W/8);

  // ---------------- FSM ----------------
  typedef enum logic {IDLE, ACCESS} state_t;
  state_t      state;
  int unsigned wait_cnt;

  always_ff @(posedge pclk or negedge presetn) begin
    if (!presetn) begin
      state    <= IDLE;
      wait_cnt <= 0;
    end
    else begin
      case (state)
        IDLE: begin
          wait_cnt <= 0;
          if (psel && !penable)          // SETUP phase seen on the bus
            state <= ACCESS;
        end
        ACCESS: begin
          if (pready) begin              // transfer completes this cycle
            state    <= IDLE;
            wait_cnt <= 0;
          end
          else
            wait_cnt <= wait_cnt + 1;    // one more wait state
        end
      endcase
    end
  end

  // ---------------- PREADY ----------------
  wire access = (state == ACCESS) && psel && penable;
  assign pready = access && (wait_cnt == WAIT_CYCLES);

  // ---------------- address decode ----------------
  logic [IDX_W-1:0] idx;
  logic             addr_oor;
  logic             is_ro;

  assign idx      = paddr[LSB +: IDX_W];
  assign addr_oor = |paddr[ADDR_W-1 : LSB+IDX_W];
  assign is_ro    = (idx == DEPTH-1);

  // ---------------- PSLVERR (valid only with PREADY) ----------------
  assign pslverr = pready && (addr_oor || (pwrite && is_ro));

  // ---------------- register file ----------------
  logic [DATA_W-1:0] regs [DEPTH];

  always_ff @(posedge pclk or negedge presetn) begin
    if (!presetn) begin
      for (int i = 0; i < DEPTH-1; i++) regs[i] <= '0;
      regs[DEPTH-1] <= RO_VALUE;
    end
    else if (pready && pwrite && !addr_oor && !is_ro) begin
      for (int b = 0; b < DATA_W/8; b++)
        if (pstrb[b]) regs[idx][8*b +: 8] <= pwdata[8*b +: 8];
    end
  end

  // ---------------- read data ----------------
  always_comb begin
    prdata = '0;
    if (access && !pwrite && !addr_oor)
      prdata = regs[idx];
  end

endmodule
