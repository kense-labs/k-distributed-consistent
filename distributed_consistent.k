namespace distributed_consistent;

import std;
import .internal.distributed_consistent_core;

struct RingAssign {
    ok:       bool = false,
    rc:       i64  = 0,
    node_idx: i64  = -1,
    wrapped:  bool = false,
}

inline fn consistent_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty hash ring or negative key hash";
}

inline fn assign_key(tokens: const i64[:], n: i64, key_hash: i64) -> RingAssign {
    if n <= 0 || n > tokens.len || key_hash < 0 {
        return RingAssign { ok: false, rc: 1, node_idx: -1, wrapped: false };
    }
    var best_idx: i64 = -1;
    var best_tok: i64 = 0;
    for i in 0..n {
        if tokens[i] >= key_hash && (best_idx == -1 || tokens[i] < best_tok) {
            best_idx = i;
            best_tok = tokens[i];
        }
    }
    if best_idx >= 0 {
        return RingAssign { ok: true, rc: 0, node_idx: best_idx, wrapped: false };
    }
    let wrap_idx = distributed_consistent_core::min_token_idx(tokens, n);
    return RingAssign { ok: true, rc: 0, node_idx: wrap_idx, wrapped: true };
}
