namespace column_sort;

import std;
import .internal.column_sort_core;

struct SortResult {
    ok:        bool = false,
    rc:        i64  = 0,
    first_row: i64  = -1,
    last_row:  i64  = -1,
}

fn sort_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid row count for multi-column sort";
}

fn sort_rows(k1: const i64[:], k2: const i64[:], n: i64, asc: bool, ord: i64[:]) -> SortResult {
    if n <= 0 || n > 16 || n > k1.len || n > k2.len || n > ord.len {
        return SortResult { ok: false, rc: 1, first_row: -1, last_row: -1 };
    }
    for i in 0..n { ord[i] = i; }
    for i in 1..n {
        var j = i;
        while j > 0 && column_sort_core::comes_before(k1[ord[j]], k2[ord[j]], k1[ord[j - 1]], k2[ord[j - 1]], asc) {
            let tmp = ord[j];
            ord[j] = ord[j - 1];
            ord[j - 1] = tmp;
            j -= 1;
        }
    }
    return SortResult { ok: true, rc: 0, first_row: ord[0], last_row: ord[n - 1] };
}
