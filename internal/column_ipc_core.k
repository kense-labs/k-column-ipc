namespace column_ipc_core;

import std;

inline fn elem_bytes(dtype: i64) -> i64 {
    if dtype == 1 { return 2; }
    if dtype == 2 { return 1; }
    return 0;
}
