{ pkgs ? import <nixpkgs> {} }:
let
  browsers = pkgs.playwright-driver.browsers.override {
    withFirefox = false;
    withWebkit = false;
  };
in
pkgs.mkShell {
  packages = [
    pkgs.ffmpeg
    (pkgs.python3.withPackages (ps: [ ps.playwright ]))
  ];
  shellHook = ''
    export PLAYWRIGHT_BROWSERS_PATH=${browsers}
    export PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS=true
  '';
}
