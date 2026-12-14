{ pkgs, ... }:

let
  # go/packages driver for gopls in Bazel (rules_go) workspaces.
  gopackagesdriver = pkgs.writeShellScript "gopackagesdriver.sh" ''
    dir=$(pwd -P)
    while [ -n "$dir" ]; do
      if [ -f "$dir/DO_NOT_BUILD_HERE" ]; then
        cd "$(<"$dir/DO_NOT_BUILD_HERE")" || exit 1
        break
      fi
      dir=''${dir%/*}
    done

    exec bazel run -- @rules_go//go/tools/gopackagesdriver "$@"
  '';
in
pkgs.mkShell {
  name = "go-bazel-shell";

  packages = with pkgs; [
    gopls
  ];

  GOPACKAGESDRIVER = "${gopackagesdriver}";
}
