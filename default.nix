let
  nova-pkgs = builtins.fetchTarball {
    url = "https://github.com/Novavero-AI/nova-pkgs/archive/946229ef4c36731cddafbc1bbb832a28dd39f920.tar.gz";
    sha256 = "sha256-2ABIXRb5qSbHnBsTzShJWIgi/X//uPRRbGiKMmC6g/Y=";
  };
  pkgs = import nova-pkgs { };
in
pkgs.stdenv.mkDerivation {
  pname = "aurora-bricks";
  version = "1.0";
  src = builtins.path {
    name = "source";
    path = ./.;
    # Without git's files, a bundle, a recipe beside a CMakeLists.txt, as this
    # one is, the link to an earlier result and any build folder, which is one
    # that holds a CMakeCache.txt.
    filter =
      path: type:
      !(builtins.elem (baseNameOf path) [ ".git" "CMakeCache.txt" "result-bundle" ])
      && !(baseNameOf path == "default.nix" && builtins.pathExists (dirOf path + "/CMakeLists.txt"))
      && !(type == "symlink" && baseNameOf path == "result")
      && !(builtins.pathExists (path + "/CMakeCache.txt"));
  };
  nativeBuildInputs = [ pkgs.cmake pkgs.ninja ];
  buildInputs = [ pkgs.sdl3 ];
}
