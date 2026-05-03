
let
  runId = builtins.getEnv "GITHUB_RUN_ID";
in
  builtins.trace "GITHUB_RUN_ID is: ${runId}" {}
