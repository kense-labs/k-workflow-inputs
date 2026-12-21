namespace workflow_inputs;

import std;
import .internal.workflow_inputs_core;

struct InputCheck {
    ok:           bool = false,
    rc:           i64  = 0,
    used_default: bool = false,
}

inline fn inputs_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_input_type"; }
    if rc == 2 { return "missing_required_input"; }
    if rc == 3 { return "input_value_type_mismatch"; }
    return "unknown_error";
}

// kind: 1=string, 2=boolean, 3=env_choice
inline fn check_inputs(kind: i64, required: bool, provided: const u8[:], fallback: const u8[:]) -> InputCheck {
    if kind < 1 || kind > 3 {
        return InputCheck { ok: false, rc: 1, .. };
    }
    let used_def = provided.len == 0 && fallback.len > 0;
    let val = if provided.len > 0 { provided } else { fallback };
    if val.len == 0 && required {
        return InputCheck { ok: false, rc: 2, .. };
    }
    if val.len > 0 {
        if kind == 2 && !workflow_inputs_core::is_bool_str(val) {
            return InputCheck { ok: false, rc: 3, .. };
        }
        if kind == 3 && !workflow_inputs_core::is_env_choice(val) {
            return InputCheck { ok: false, rc: 3, .. };
        }
    }
    return InputCheck { ok: true, rc: 0, used_default: used_def };
}
