import std;
import distributed_consistent from "..";

fn main() {
    let toks: i64[3] = [30, 10, 20];
    let r1 = distributed_consistent::assign_key(toks[..], 3, 15);
    assert(r1.ok && r1.node_idx == 2 && !r1.wrapped);
    let r2 = distributed_consistent::assign_key(toks[..], 3, 35);
    assert(r2.ok && r2.node_idx == 1 && r2.wrapped);

    let bad = distributed_consistent::assign_key(toks[..], 0, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(distributed_consistent::consistent_diagnostic(bad.rc) == "empty hash ring or negative key hash");
    print("E2E OK");
}
