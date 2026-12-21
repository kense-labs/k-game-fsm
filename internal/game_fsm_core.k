namespace game_fsm_core;

import std;

inline fn lookup_next(state: i64, event: i64) -> i64 {
    if state == 0 && event == 0 { return 1; }
    if state == 1 && event == 1 { return 2; }
    if state == 1 && event == 2 { return 0; }
    if state == 2 && event == 2 { return 0; }
    return -1;
}
