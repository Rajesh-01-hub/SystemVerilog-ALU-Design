import tb_pkg::*;

//test

program test(al_if vif,input int num_trans);

generator gen;

driver drv;

monitor mon;

scoreboard scb;

mailbox #(transaction) mb_x;
mailbox #(transaction) mb_z;


initial begin

mb_x = new();
mb_z = new();
gen = new(mb_x,num_trans);
drv = new(vif,mb_x);

mon = new(mb_z,vif);

scb = new(mb_z);

 fork
gen.run();

drv.run();

mon.run();

scb.run(); 

join

end

endprogram
