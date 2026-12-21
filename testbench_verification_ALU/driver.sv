
//driver

class driver;

virtual al_if.DRV vif;
mailbox #(transaction) mb_x;
int i;
function new(virtual al_if.DRV vif,mailbox #(transaction) mb_x);

this.vif = vif;

this.mb_x=mb_x;

endfunction

//rest_phase

//drive

task drive(transaction tr);

vif.a <= tr.a;

vif.b <= tr.b;

vif.sel <= tr.sel;
#2;
endtask

task run();
transaction tr;
forever begin
tr=new();
mb_x.get(tr);
drive(tr);
tr.display("drv");
end

endtask
endclass
