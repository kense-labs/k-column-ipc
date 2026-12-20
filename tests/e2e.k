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
    print("E2E OK");
}
