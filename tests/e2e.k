import std;
import locale_collate from "..";

fn main() {
    let r = locale_collate::compare_words("Apple", "apple", 1);
    assert(r.ok && r.ord == 0);

    let bad = locale_collate::compare_words("a", "b", 0);
    assert(!bad.ok && bad.rc == 1);
    assert(locale_collate::collate_diagnostic(bad.rc) == "invalid_collation_strength");

    let strict = locale_collate::compare_words("Apple", "apple", 2);
    assert(strict.ok && strict.ord == -1);
    assert(locale_collate::collate_diagnostic(0) == "ok");
    assert(locale_collate::collate_diagnostic(1) == "invalid_collation_strength");
    assert(locale_collate::collate_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
