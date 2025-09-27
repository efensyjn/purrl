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

        nativeBuildInputs = with pkgs; [ libgcc pkg-config ];

        buildInputs = with pkgs; [ glfw libGL ];

        buildPhase = ''
          runHook preBuild
          
          gcc -Iinclude \
            main.c gl.c \
            -o purrl \
            $(pkg-config --cflags --libs glfw3) \
            -lGL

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
