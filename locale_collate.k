namespace locale_collate;

import std;
import .internal.locale_collate_core;

struct CollateResult {
    ok:  bool = false,
    rc:  i64  = 0,
    ord: i64  = 0,
}

inline fn collate_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_collation_strength"; }
    return "unknown_error";
}

// ord: -1 (a < b), 0 (a == b), 1 (a > b)
inline fn compare_words(a: const u8[:], b: const u8[:], strength: i64) -> CollateResult {
    if strength < 1 || strength > 2 {
        return CollateResult { ok: false, rc: 1, .. };
    }
    let case_insensitive = strength == 1;
    let n = if a.len < b.len { a.len } else { b.len };
    for i in 0..n {
        let ca = if case_insensitive { locale_collate_core::to_lower(a[i]) } else { a[i] };
        let cb = if case_insensitive { locale_collate_core::to_lower(b[i]) } else { b[i] };
        if ca < cb { return CollateResult { ok: true, rc: 0, ord: -1 }; }
        if ca > cb { return CollateResult { ok: true, rc: 0, ord: 1 }; }
    }
    if a.len < b.len { return CollateResult { ok: true, rc: 0, ord: -1 }; }
    if a.len > b.len { return CollateResult { ok: true, rc: 0, ord: 1 }; }
    return CollateResult { ok: true, rc: 0, ord: 0 };
}
