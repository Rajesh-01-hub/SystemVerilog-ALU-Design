

//monitor
class monitor;

virtual al_if.MON vif;

mailbox #(transaction) mb_z;

function new(mailbox #(transaction) mb_z,virtual al_if.MON vif);

this.mb_z = mb_z;

this.vif = vif;

endfunction

task run();
transaction tr;
forever begin

tr = new();

#1;

tr.a = vif.a;

tr.b = vif.b;

tr.sel =  vif.sel;

tr.y = vif.y;

tr.zero = vif.zero;

tr.overflow = vif.overflow;

#1;

mb_z.put(tr);

tr.display("MON");

end

endtask

endclass
