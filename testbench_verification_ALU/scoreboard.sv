
//scoreboard

class scoreboard;

mailbox #(transaction) mb_z;

int pass=0; int fail=0;

function new(mailbox #(transaction) mb_z);

this.mb_z = mb_z;

endfunction



task run();

transaction tr;
logic[3:0]y_0;

forever begin

mb_z.get(tr);

y_0 = y_r(tr);

//checker

if(tr.y == y_0) begin $display("passed[%0d]",pass); pass+=1; end

else begin $display("failed[%0d]",fail); fail+=1; end 

end

//display

$display("------------------------------------------");

$display("-------------fail=%0d-------------------",fail);

$display("-------------pass=%0d-------------------",pass);

$display("------------------------------------------");

endtask



//refernces model

function automatic logic[3:0]y_r(transaction tr);

case(tr.sel) 

3'd0 : y_r = tr.a + tr.b;

3'd1 : y_r = tr.a - tr.b;

3'd2 : y_r = tr.a & tr.b;

3'd3 : y_r = tr.a | tr.b;

3'd4 : y_r = tr.a ^ tr.b;

3'd5 : y_r = ~(tr.a^tr.b);

3'd6 : y_r = (!tr.b) ? 4'd0:(tr.a/tr.b);

3'd7 : y_r = ((^tr.a)==(^tr.b))?4'd1:4'd0;

default : y_r = 4'bzzzz;

endcase

endfunction

endclass
