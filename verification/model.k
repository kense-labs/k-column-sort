import std;
import column_sort from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for a in 0..3 {
        for b in 0..3 {
            for asc_i in 0..2 {
                for n_valid in 0..2 {
                    let k1: i64[2] = [a, b];
                    let k2: i64[2] = [1, 1];
                    var ord: i64[2] = [0; 2];
                    let n = if n_valid == 1 { 2 } else { 0 };
                    let exp = n_valid == 1;
                    let swap = if asc_i == 1 { b < a } else { b > a };
                    let wf = if swap { 1 } else { 0 };
                    let wl = if swap { 0 } else { 1 };
                    let r = column_sort::sort_rows(k1[..], k2[..], n, asc_i == 1, ord[..]);
                    let post = if exp { r.rc == 0 && r.first_row == wf && r.last_row == wl } else { r.rc > 0 && r.first_row == -1 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
