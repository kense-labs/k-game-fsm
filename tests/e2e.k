import std;
import game_fsm from "..";

fn main() {
    var f = game_fsm::Fsm { state: 0, steps: 0 };
    assert(game_fsm::transition(f, 0).ok && f.state == 1);
    assert(game_fsm::transition(f, 1).ok && f.state == 2);

    let e = game_fsm::transition(f, 0);
    assert(!e.ok && e.rc == 2 && f.state == 2);
    assert(game_fsm::fsm_diagnostic(e.rc) == "undefined_fsm_transition");
    assert(game_fsm::fsm_diagnostic(0) == "ok");
    assert(game_fsm::fsm_diagnostic(1) == "invalid_event_code");
    assert(game_fsm::fsm_diagnostic(2) == "undefined_fsm_transition");
    assert(game_fsm::fsm_diagnostic(99) == "unknown_error");
    var cov_sp_1 = game_fsm::Fsm { state: 0, steps: 0 };
    let cov_r_1 = game_fsm::transition(cov_sp_1, -1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
