{ pkgs, ... }:

let
  # go/packages driver for gopls in Bazel (rules_go) workspaces.
  gopackagesdriver = pkgs.writeShellScript "gopackagesdriver.sh" ''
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
