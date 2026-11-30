# Debug Evidence Record

Record the smallest reproduction, expected and actual result, environment/version, inputs, relevant request/correlation ID, stack trace/log excerpt with sensitive values removed, and the hypothesis tested.

Common traps: treating a downstream exception as cause, reproducing with a different configuration, adding timeouts/retries that mask a race, fixing only one caller, and declaring success without proving the original path changed.
