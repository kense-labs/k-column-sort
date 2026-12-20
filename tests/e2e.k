import std;
import column_sort from "..";

fn main() {
    let k1: i64[3] = [2, 1, 1];
    let k2: i64[3] = [5, 5, 5];
    var ord: i64[3] = [0; 3];
    // rows 1 and 2 are completely tied -> stable sort keeps 1 before 2
    let r = column_sort::sort_rows(k1[..], k2[..], 3, true, ord[..]);
    assert(r.ok && ord[0] == 1 && ord[1] == 2 && ord[2] == 0);

    let bad = column_sort::sort_rows(k1[..], k2[..], 0, true, ord[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(column_sort::sort_diagnostic(bad.rc) == "invalid row count for multi-column sort");
    // edge coverage
    let k1b: i64[2] = [1, 1];
    let k2b: i64[2] = [9, 2];
    var ordb: i64[2] = [0; 2];
    let rb = column_sort::sort_rows(k1b[..], k2b[..], 2, true, ordb[..]);
    assert(rb.ok && ordb[0] == 1 && ordb[1] == 0);
    print("E2E OK");
}
