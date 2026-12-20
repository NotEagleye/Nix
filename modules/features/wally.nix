{ self, ... }: {
  flake.nixosModules.Wally = { pkgs, ... }: {
    environment.systemPackages = [
      self.packages.${pkgs.stdenv.hostPlatform.system}.Wally
    ];
  };

  perSystem = { pkgs, lib, ... }: {
    packages.Wally = pkgs.rustPlatform.buildRustPackage rec {
      pname = "wally-package-types";
      version = "1.7.0";

      src = pkgs.fetchFromGitHub {
        owner = "JohnnyMorganz";
        repo = "wally-package-types";
        tag = "v${version}";
        hash = "sha256-2cpXVh18HZyUsfcWnecsKbKwO5qUnMzrxsYvul5XQoo=";
      };

      cargoHash = "sha256-rlYJivuOHbfhGYB3tFwk9j5q0fGiWBg/WowyA0wd2H8=";

      meta = {
        description = "Tool to fix wally package thunks with Luau types";
        homepage = "https://github.com/JohnnyMorganz/wally-package-types";
        license = lib.licenses.mit;
        mainProgram = "wally-package-types";
      };
    };
  };
}
