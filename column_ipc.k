namespace column_ipc;

import std;
import .internal.column_ipc_core;

struct IpcBatch {
    ok:    bool = false,
    rc:    i64  = 0,
    ncols: i64  = 0,
    nrows: i64  = 0,
    dtype: i64  = 0,
}

inline fn ipc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid IPC header or magic"; }
    if rc == 2 { return "unsupported column dtype"; }
    return "IPC payload length mismatch";
}

// Header: [0xA4][ncols][nrows][dtype] + ncols * nrows * elem_bytes
inline fn decode_batch(buf: const u8[:]) -> IpcBatch {
    if buf.len < 4 || buf[0] != 0xA4 {
        return IpcBatch { ok: false, rc: 1, .. };
    }
    let nc = buf[1] as! i64;
    let nr = buf[2] as! i64;
    let dt = buf[3] as! i64;
    let eb = column_ipc_core::elem_bytes(dt);
    if nc <= 0 || eb == 0 {
        return IpcBatch { ok: false, rc: 2, .. };
    }
    let need_len = 4 + nc * nr * eb;
    if buf.len != need_len {
        return IpcBatch { ok: false, rc: 3, .. };
    }
    return IpcBatch { ok: true, rc: 0, ncols: nc, nrows: nr, dtype: dt };
}
