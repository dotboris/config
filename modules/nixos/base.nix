{...}: {
  flake.nixosModules.base = {
    lib,
    config,
    ...
  }: {
    options.nixpkgs.allowUnfreePackages = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [];
    };
    config = {
      nixpkgs.config.allowUnfreePredicate = pkg:
        builtins.elem (lib.getName pkg) config.nixpkgs.allowUnfreePackages;

      # Certs not to trust. That's usually leaked / compromised private keys.
      # We add them here so that we don't have to wait for bundle updates.
      security.pki.caCertificateBlacklist = [
        # eMudhra: Legacy root that cross-signs the eMudhra certs
        "Comodo AAA Services root"
      ];
    };
  };
}
