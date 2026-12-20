import std;
import distributed_consistent from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let toks: i64[3] = [6, 2, 4];
    var idx: i64 = 0;
    for n_ok in 0..2 {
        for kh in 0..8 {
            let n = if n_ok == 1 { 3 } else { 0 };
            let exp = n_ok == 1;
            var widx: i64 = -1;
            var wwrap = false;
            if exp {
                if kh <= 2 { widx = 1; }
                else if kh <= 4 { widx = 2; }
                else if kh <= 6 { widx = 0; }
                else { widx = 1; wwrap = true; }
            }
            let r = distributed_consistent::assign_key(toks[..], n, kh);
            let post = if exp { r.rc == 0 && r.node_idx == widx && r.wrapped == wwrap } else { r.rc > 0 && r.node_idx == -1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
