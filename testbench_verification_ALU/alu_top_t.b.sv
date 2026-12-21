//  Test->(Transaction)DRV->INF->DUT->INF->MON->SCB->checker<-REF_model

//tb_top

module tb_top;

al_if vif();

alu_4 dut(.a(vif.a),.b(vif.b),.sel(vif.sel),.y(vif.y),.zero(vif.zero),.overflow(vif.overflow));

test t1(vif,5);

endmodule
