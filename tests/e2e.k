import std;
import column_ipc from "..";

fn main() {
    let valid: u8[8] = [0xA4, 1, 2, 1, 10, 0, 20, 0];
    let r = column_ipc::decode_batch(valid[..]);
    assert(r.ok && r.ncols == 1 && r.nrows == 2 && r.dtype == 1);

    let trailing: u8[9] = [0xA4, 1, 2, 1, 10, 0, 20, 0, 99];
    let bad = column_ipc::decode_batch(trailing[..]);
    assert(!bad.ok && bad.rc == 3);
    assert(column_ipc::ipc_diagnostic(bad.rc) == "IPC payload length mismatch");
    // edge coverage
    let bad_hdr: u8[2] = [0x00, 1];
    let e_hdr = column_ipc::decode_batch(bad_hdr[..]);
    assert(!e_hdr.ok && e_hdr.rc == 1 && column_ipc::ipc_diagnostic(e_hdr.rc) == "invalid IPC header or magic");
    let bad_dt: u8[4] = [0xA4, 1, 1, 9];
    let e_dt = column_ipc::decode_batch(bad_dt[..]);
    assert(!e_dt.ok && e_dt.rc == 2 && column_ipc::ipc_diagnostic(e_dt.rc) == "unsupported column dtype");
    let valid2: u8[6] = [0xA4, 1, 2, 2, 10, 20];
    let r2 = column_ipc::decode_batch(valid2[..]);
    assert(r2.ok && r2.dtype == 2);
    print("E2E OK");
}
