# remote control allows only `launch --type=tab [--cwd=DIR] [CMD ...]`

from kitty.launch import parse_launch_args  # type: ignore

DEFAULTS = vars(parse_launch_args()[0])

# options a request may set to anything
FREE = {"cwd", "args", "no_response"}


def is_cmd_allowed(pcmd, window, from_socket, extra_data):
    if not from_socket or pcmd.get("cmd") != "launch":
        return False

    options = pcmd.get("payload") or {}
    if options.get("type") != "tab":
        return False

    for name, value in options.items():
        if name in FREE or name == "type":
            continue
        if value and value != DEFAULTS.get(name):
            return False
    return True
