namespace column_sort_core;

import std;

inline fn comes_before(a1: i64, a2: i64, b1: i64, b2: i64, asc: bool) -> bool {
    if a1 != b1 {
        return if asc { a1 < b1 } else { a1 > b1 };
    }
    if a2 != b2 {
        return if asc { a2 < b2 } else { a2 > b2 };
    }
    return false;
}
