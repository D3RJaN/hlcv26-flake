{
  description = "High Level Computer Vision SS26 - devshell";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }:
  let
    pkgs = nixpkgs.legacyPackages."x86_64-linux";
  in
  {
    devShells.x86_64-linux.default = pkgs.mkShell {
      packages = with pkgs; [
        (python3.withPackages(p: with p;[
	  jupyter
	  numpy
	  scikit-learn
	  torch
	  torchvision
	  torchaudio
	  matplotlib
	]))
      ];
    };
  };
}
