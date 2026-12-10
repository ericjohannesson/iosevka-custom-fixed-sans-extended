{ pkgs ? import <nixpkgs> { }, ... }:

let
  iosevka-custom =
    pkgs.iosevka.override {
      set = "Custom";
      privateBuildPlan = builtins.readFile ./private-build-plans.toml;
    };
in

pkgs.stdenv.mkDerivation {
  pname = "iosevka-custom-fixed-sans-extended";
  version = "0";
  buildInputs = [ iosevka-custom ];
  src = ./.;
  buildPhase = ''
    mkdir -p $out/share/fonts
    cd $out/share/fonts
    ln -s ${iosevka-custom}/share/fonts/truetype truetype
    cd -
  '';
  installPhase = ''
    echo "Not sure what to do here"
  '';
}
