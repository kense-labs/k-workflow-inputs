namespace workflow_inputs_core;

import std;

inline fn is_bool_str(s: const u8[:]) -> bool {
    return s == "true" || s == "false";
}

inline fn is_env_choice(s: const u8[:]) -> bool {
    return s == "dev" || s == "staging" || s == "prod";
}
