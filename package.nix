{lib, rustPlatform, pkg-config, makeWrapper, wayland, libxkbcommon, libGL,
 libx11, libxcursor, libxi, libxrandr, libxcb, wl-clipboard}:
rustPlatform.buildRustPackage {
  pname = "otpick";
  version = "1.0.0";
  src = lib.cleanSource ./.;
  cargoLock = {
    lockFile = ./Cargo.lock;
  };
  nativeBuildInputs = [pkg-config makeWrapper];
  buildInputs = [wayland libxkbcommon libGL libx11 libxcursor libxi libxrandr libxcb];
  postFixup = ''
    wrapProgram "$out/bin/otpick" \
      --prefix PATH : ${lib.makeBinPath [wl-clipboard]} \
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [libGL wayland libxkbcommon]}
  '';
  meta = {
    description = "One-shot TOTP picker";
    license = with lib.licenses; [mit asl20];
    mainProgram = "otpick";
    platforms = lib.platforms.linux;
  };
}
