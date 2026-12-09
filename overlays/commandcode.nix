{ ... }:

(final: prev: {
  commandcode = prev.buildNpmPackage {
    pname = "commandcode";
    version = "1.88.3";

    src = ../pkgs/commandcode;

    npmDepsHash = "sha256-zbZOH26VRYmD23iX962FIXY3LeqnJg41M75NHWRoBt8=";

    dontNpmBuild = true;

    nativeBuildInputs = [ prev.makeWrapper ];

    installPhase = ''
      runHook preInstall
      mkdir -p $out/lib/commandcode
      cp -r node_modules $out/lib/commandcode/
      mkdir -p $out/bin
      for b in cmd cmdc command-code commandcode; do
        makeWrapper ${prev.nodejs}/bin/node $out/bin/$b \
          --add-flags "$out/lib/commandcode/node_modules/command-code/dist/index.mjs"
      done
      runHook postInstall
    '';

    meta = with prev.lib; {
      description = "Command Code AI — coding agent that continuously learns your coding taste";
      homepage = "https://commandcode.ai";
      license = licenses.unfree;
      platforms = platforms.all;
      mainProgram = "commandcode";
    };
  };
})
