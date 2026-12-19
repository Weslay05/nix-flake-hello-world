{ stdenv, cmake, ninja }:

stdenv.mkDerivation {
  pname = "hello-project";
  version = "1.0";

  src = ./src;

  nativeBuildInputs = [
    cmake
    ninja
  ];

  cmakeBuildType = "RelWithDebInfo"; # Options [ Debug, Release, RelWithDebInfo and MinSizeRel ]

  installPhase = ''
    mkdir -p $out/share/hello-project
    cp -r . $out/share/hello-project/

    mkdir -p $out/bin/
    cp ./hello-project $out/bin/

    rm -rf $out/share/hello-project
  '';
}