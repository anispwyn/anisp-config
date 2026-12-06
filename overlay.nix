{inputs}: [
  inputs.niri.overlays.niri
  inputs.firefox-addons.overlays.default
  (final: _prev: {
    apollo = final.callPackage ./packages/apollo.nix {};
    googlesans-code-nerd = final.callPackage ./packages/googlesans-code-nerd.nix {};
    niri-sidebar = final.callPackage ./packages/niri-sidebar.nix {};
    omen-fan = final.callPackage ./packages/omen-fan.nix {};
    osu-lazer-bin = final.callPackage ./packages/osu-lazer-bin.nix {};
    qtbridge-csharp = final.callPackage ./packages/qtbridge-csharp.nix {};
    tosu = final.callPackage ./packages/tosu.nix {};
  })
]
