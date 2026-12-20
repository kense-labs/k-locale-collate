import std;
import locale_collate from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for st in 0..4 {
        for p_i in 0..6 {
            let a: const u8[:] = if p_i == 0 { "Apple" } else if p_i == 1 { "beta" } else if p_i == 2 { "ab" } else if p_i == 3 { "z" } else if p_i == 4 { "" } else { "Cat" };
            let b: const u8[:] = if p_i == 0 { "apple" } else if p_i == 1 { "alpha" } else if p_i == 2 { "abc" } else if p_i == 3 { "Z" } else if p_i == 4 { "" } else { "cat" };
            let exp = st == 1 || st == 2;
            let r = locale_collate::compare_words(a, b, st);
            let eord = if p_i == 0 || p_i == 5 { if st == 1 { 0 } else { -1 } }
                else if p_i == 1 { 1 }
                else if p_i == 2 { -1 }
                else if p_i == 3 { if st == 1 { 0 } else { 1 } }
                else { 0 };
            let post = if exp {
                r.rc == 0 && r.ord == eord
            } else {
                r.rc == 1 && r.ord == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
