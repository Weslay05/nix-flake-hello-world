{ stdenv, cmake, ninja }:

stdenv.mkDerivation {
  pname = "hello-project";
  version = "1.0";

  src = ./src;

  #dontUnpack = true;
  #dontBuild = true;
  #dontPatchShebangs = true;

  nativeBuildInputs = [ cmake ninja ]; # Build tools
  # buildInputs = []; # Build libraries
  # propagatedBuildInputs = []; # propagated into apps depending on this

  #preInstall = '' '';

  installPhase = ''
    mkdir -p $out/share/hello-project
  '';

  #postInstall = '' '';
}