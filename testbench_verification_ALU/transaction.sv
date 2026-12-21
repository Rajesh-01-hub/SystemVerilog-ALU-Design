//basic_transaction updated use parameterized class
class basic_transaction #(parameter w=4,s=3);

randc logic [w-1:0]a,b;
 logic [s-1:0]sel;
 function new();
 a=0;b=0;sel=0;
 $display("cleared transaction");
 endfunction
virtual function void display(string tag="TNX");
$display("[%s]->a=%b||b=%b||sel=%0d",tag,a,b,sel);
endfunction

endclass

//transaction
class transaction extends basic_transaction;

logic zero;
logic [w-1:0]y;
logic overflow;
function new();
super.new();
endfunction
virtual function void display(string tag = "TNX");

$display("[%s]->a=%b||b=%b||sel=%0d||y=%b||zero=%0d||overflow=%0d",tag,a,b,sel,y,zero,overflow);
endfunction
endclass
