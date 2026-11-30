{ pkgs, ... }:

{
    programs.ghostty = {
        enable = true;
        package = pkgs.ghostty;
        enableZshIntegration = true;

        settings = {
            maximize = true;

            background = "191A23";
            font-family = "JetBrainsMono Nerd Font Mono";
            font-size = "13";

            background-blur = true;
            # background-opacity = "0.7";

            custom-shader = [
                "${./shaders/cursor_tail.glsl}"
                "${./shaders/sonic_boom_cursor.glsl}"
            ];

            keybind = [
                "ctrl+left=new_split:left"
                "ctrl+right=new_split:right"
                "ctrl+up=new_split:up"
                "ctrl+down=new_split:down"

                "ctrl+shift+left=goto_split:left"
                "ctrl+shift+right=goto_split:right"
                "ctrl+shift+up=goto_split:up"
                "ctrl+shift+down=goto_split:down"
            ];
        };
    };
}
