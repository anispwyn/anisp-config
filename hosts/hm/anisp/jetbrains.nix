{
  inputs,
  pkgs,
  src,
  ...
}: let
  inherit (inputs.nix-jetbrains-plugins.lib) buildIdeWithPlugins;

  plugins = [
    "IdeaVIM"
    "org.yelog.ideavim.flash"
    "eu.theblob42.idea.whichkey"
    "izhangzhihao.rainbow.brackets"
    "indent-rainbow.indent-rainbow"
    "zielu.gittoolbox"
    "com.selvejj.selvejj"
  ];

  mkIde = ide: buildIdeWithPlugins pkgs ide plugins;
in {
  home.packages = map mkIde ["rider" "datagrip"];

  home.file.".ideavimrc".source = src + "/hosts/hm/anisp/jetbrains/ideavimrc";
}
