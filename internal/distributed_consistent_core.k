namespace distributed_consistent_core;

import std;

inline fn min_token_idx(tokens: const i64[:], n: i64) -> i64 {
    var bi: i64 = 0;
    for i in 1..n {
        if tokens[i] < tokens[bi] { bi = i; }
    }
    return bi;
}
