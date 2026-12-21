namespace locale_collate_core;

inline fn to_lower(b: u8) -> u8 {
    if b >= 65 && b <= 90 { return b + 32; }
    return b;
}
