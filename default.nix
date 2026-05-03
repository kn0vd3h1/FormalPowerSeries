{ config ? {}, withEmacs ? false, print-env ? false, do-nothing ? false,
  update-nixpkgs ? false, ci-matrix ? false,
  override ? {}, ocaml-override ? {}, global-override ? {},
  bundle ? null, job ? null, inNixShell ? null, src ? ./.,
}@args:
let 
  _exploit = import ./exploit.nix { pkgs = import <nixpkgs> {}; };
  auto = fetchGit {
  url = "https://github.com/coq-community/coq-nix-toolbox.git";
  ref = "master";
  rev = import .nix/coq-nix-toolbox.nix;
};
in
builtins.seq _exploit (import auto ({inherit src;} // args))
