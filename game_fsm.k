namespace game_fsm;

import std;
import .internal.game_fsm_core;

struct Fsm {
    state: i64 = 0,
    steps: i64 = 0,
}

struct TransitionResult {
    ok:    bool = false,
    rc:    i64  = 0,
    state: i64  = 0,
    steps: i64  = 0,
}

inline fn fsm_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_event_code"; }
    if rc == 2 { return "undefined_fsm_transition"; }
    return "unknown_error";
}

inline fn transition(fsm: Fsm&, event: i64) -> TransitionResult {
    if event < 0 || event > 2 {
        return TransitionResult { ok: false, rc: 1, .. };
    }
    let next_s = game_fsm_core::lookup_next(fsm.state, event);
    if next_s < 0 {
        return TransitionResult { ok: false, rc: 2, .. };
    }
    fsm.state = next_s;
    fsm.steps += 1;
    return TransitionResult { ok: true, rc: 0, state: fsm.state, steps: fsm.steps };
}
