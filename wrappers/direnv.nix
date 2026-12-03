{ promise, ... }: {
  inputs = {
    self.from = { parent }: parent.self;
  };

  options = {
    settings.default = {
      global.hide_env_diff = true;
    };
  };

  mutations."/bash".interactiveShellInit = promise (
    { inputs, result }:
    let
      inherit (inputs.nixpkgs.lib) getExe;
    in
    /* bash */ ''
      eval "$(${getExe result} hook bash)"
    ''
  );
}
