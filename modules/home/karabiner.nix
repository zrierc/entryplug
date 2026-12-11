# Karabiner rewrites karabiner.json on launch (selected profile, device state); a store
# symlink is read-only, hence "cannot be saved safely". Point it at the repo copy instead,
# so edits stay writable and show up as git diffs.
{ pkgs, lib, config, ... }:

lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
  home.file.".config/karabiner/karabiner.json".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/Dev/projects/entryplug/config/karabiner.json";
}
