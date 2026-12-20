import std;
import column_ipc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for bad_m in 0..2 {
        for dt in 1..4 {
            for nr in 0..3 {
                for extra in 0..2 {
                    var buf: u8[>..] = [];
                    buf.push(if bad_m == 1 { 0x00 } else { 0xA4 });
                    buf.push(1);
                    buf.push(nr as! u8);
                    buf.push(dt as! u8);
                    let eb = if dt == 1 { 2 } else { 1 };
                    for j in 0..(nr * eb + extra) { buf.push(0); }
                    let exp = bad_m == 0 && (dt == 1 || dt == 2) && extra == 0;
                    let r = column_ipc::decode_batch(buf[..]);
                    let post = if exp { r.rc == 0 && r.ncols == 1 && r.nrows == nr && r.dtype == dt } else { r.rc > 0 && r.ncols == 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
