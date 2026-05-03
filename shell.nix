{ pkgs ? import <nixpkgs> {} }:

let
  nrfnet = import ./nix-packages/nrfnet.nix { inherit pkgs; };

  pythonEnv = pkgs.python3.withPackages (ps: with ps; [
    paramiko
  ]);
 allowUnsupportedSystem = true;
in

pkgs.mkShell {
  packages = [
    nrfnet
    pythonEnv

    pkgs.meshtastic
    pkgs.screen
    pkgs.minicom
    pkgs.picocom
    pkgs.git
  ];

  shellHook = ''
    echo "nrfnet dev shell"
    echo "Python: $(python --version)"
    echo "Paramiko: $(python -c 'import paramiko; print(paramiko.__version__)')"
  '';
}