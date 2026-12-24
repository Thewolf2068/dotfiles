{ ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    extraLuaFiles = {
      "binds" = {
        content = ./hyprland/binds.lua;
        autoLoad = true;
      };
      "outputs" = {
        content = ./hyprland/outputs.lua;
        autoLoad = true;
      };
    };
  };
}
