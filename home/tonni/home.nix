{ config, pkgs, ... }:

{
  home.username = "tonni";
  home.homeDirectory = "/home/tonni";
  home.stateVersion = "25.05";

  home.packages = with pkgs; [
    neovim
    alacritty
    fuzzel
    mako
    wl-clipboard
    waybar
  ];

  # 🔧 LazyVim setup
  home.file.".config/nvim/init.lua".text = ''
    -- LazyVim bootstrap
    local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
    if not vim.loop.fs_stat(lazypath) then
      vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
      })
    end
    vim.opt.rtp:prepend(lazypath)
    require("lazy").setup({
      { import = "lazyvim.plugins" },
    })
  '';

  # 🔲 Niri konfiguration
  xdg.configFile."niri/config.kdl".text = ''
    layout "tiled"
    focus-follows-mouse true
    gaps 8

    binds {
      mod = "Super"
      keybind { mod; key = "Return"; command = "alacritty" }
      keybind { mod; key = "F"; command = "fuzzel" }
      keybind { mod; key = "Q"; command = "close" }
      keybind { mod; key = "H"; command = "focus-left" }
      keybind { mod; key = "L"; command = "focus-right" }
      keybind { mod; key = "K"; command = "focus-up" }
      keybind { mod; key = "J"; command = "focus-down" }
    }
  '';

  # 🔔 Notifikationer
  services.mako.enable = true;

  # 🪄 Waybar config
  xdg.configFile."waybar/config.jsonc".text = ''
    {
      "layer": "top",
      "position": "top",
      "modules-left": ["workspaces"],
      "modules-center": ["clock"],
      "modules-right": ["cpu", "memory", "network", "bluetooth", "pulseaudio"],
      "clock": { "format": "%a %d %b %H:%M" },
      "cpu": { "interval": 10 },
      "memory": { "interval": 10 }
    }
  '';
}
