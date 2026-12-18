{ pkgs ? import <nixpkgs> { }, ... }:

let
  iosevka-custom =
    pkgs.iosevka.override {
      set = "Custom";
      privateBuildPlan = builtins.readFile ./src/private-build-plans.toml;
    };
in

pkgs.stdenv.mkDerivation {
  pname = "iosevka-custom-fixed-sans-extended";
  version = "0";
  buildInputs = [ iosevka-custom ];
  src = ./.;
  buildPhase = ''
    make bin path="$out/share/fonts/truetype"
    ln -s ${iosevka-custom}/share share
  '';
  installPhase = ''
    mkdir -p $out
    cp -r bin $out/
    cp -r share $out/
  '';
}
