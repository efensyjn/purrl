{
  description = "a purrfect (not at all) game engine";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: {

    packages = nixpkgs.lib.genAttrs [ "x86_64-linux" ] (system:
    let
      pkgs = import nixpkgs { inherit system; };
    in rec {
      default = pkgs.stdenv.mkDerivation {
        pname = "purrl";
        version = "1.0";

        src = ./src;

        nativeBuildInputs = with pkgs; [ libgcc ];

        buildInputs = with pkgs; [ ];

        buildPhase = ''
          runHook preBuild
          
          gcc -o purrl main.c

          runHook postBuild
        '';

        installPhase = ''
          runHook preInstall

          mkdir -p $out/bin
          cp purrl $out/bin

          runHook postInstall
        '';
      };
    });

  };
}
