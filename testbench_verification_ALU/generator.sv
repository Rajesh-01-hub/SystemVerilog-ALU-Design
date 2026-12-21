//generator 
class generator;
mailbox #(transaction) mb_x;
int num;
function new(mailbox #(transaction)mb_x,int num);
this.mb_x=mb_x;
this.num=num;
endfunction

task run();

repeat(num) begin
transaction tr=new();
assert(tr.randomize())
for(int i=0;i<8;i++) begin
tr.sel=i;
mb_x.put(tr);
tr.display("gen");
end
end
endtask
endclass
