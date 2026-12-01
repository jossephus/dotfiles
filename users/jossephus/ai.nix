{
  pkgs,
  inputs,
  ...
}: let
  llmAgents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};

  cl = pkgs.writeShellScriptBin "cl" ''
    export CLAUDE_CONFIG_DIR="$HOME/.claude-personal"
    export DISABLE_AUTOUPDATER=1
    exec ${llmAgents.claude-code}/bin/claude "$@"
  '';

  opencode = pkgs.writeShellScriptBin "opencode" ''
    export OPENCODE_DISABLE_AUTOUPDATE=1
    exec ${llmAgents.opencode2}/bin/opencode2 "$@"
  '';
in {
  home.packages =
    (with llmAgents; [
      cl
      opencode
      agent-browser
      antigravity-cli
      herdr
      pi
      skills
      terminal-use
      fx
      opencode2
      pi
    ])
    # Only where the pinned llm-agents has it (the machine host pins an older one).
    ++ pkgs.lib.optional (llmAgents ? opencode-browse) llmAgents.opencode-browse;
}
