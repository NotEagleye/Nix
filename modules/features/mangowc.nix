{ self, inputs, ... }: {
	flake.nixosModules.MangoWC = {pkgs, ...}: {
    programs.mango = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.MangoWC;
    };
	};

  perSystem  = { pkgs, ... }: {
    packages.MangoWC = inputs.wrapper-modules.wrappers.mangowc.wrap {
      inherit pkgs;

      autostart_sh = ''
        awww-daemon &
        wlsunset -t 4000 -T 4001 &
      '';

      settings =
      let
        Modifier = "SUPER";
      in
      {
        blur = 1;
        blur_optimized = 1;

        blur_params = {
          radius = 5;
          num_passes = 2;
        };

        focused_opacity = 1.0;

        animations = 1;

        animation_type_open = "slide";
        animation_type_close = "slide";
        animation_duration_open = 400;
        animation_duration_close = 800;

        animation_curve = {
          open = "0.46,1.0,0.29,1";
          close = "0.08,0.92,0,1";
        };

        window_rule = [
          "is_floating:1,width:1000,height:650,app_id:filemanager"
          "is_floating:1,width:1000,height:650,title:filemanager"

          "is_floating:1,width:650,height:750,app_id:launcher"
          "is_floating:1,width:650,height:750,title:launcher"
        ];

        monitor_rule = [
          "name:^eDP-1$,width:1920,height:1080,refresh:144.003,x:0,y:0,scale:1"
        ];

        bind = [
          "${Modifier},Return,spawn,kitty"
          "${Modifier},E,spawn,kitty --app-id filemanager --name filemanager -e yazi"
          "${Modifier},R,spawn,kitty --app-id launcher --name launcher -e sh -c 'fsel --detach'"
          "${Modifier},B,spawn,helium"

          "none,Print,spawn,sh -c 'grim -g \"$(slurp)\" - | wl-copy -t image/png'"
          "CTRL,Print,spawn,sh -c 'grim - | wl-copy -t image/png'"

          "${Modifier},Q,killclient"
          "${Modifier},F,togglemaximizescreen"
          "${Modifier}+SHIFT,F,togglefullscreen"
          "${Modifier},T,togglefloating"
          "${Modifier},N,switch_layout"

          "${Modifier},1,view,1"
          "${Modifier},2,view,2"
          "${Modifier},3,view,3"
          "${Modifier},4,view,4"
          "${Modifier},5,view,5"
          "${Modifier},6,view,6"
          "${Modifier},7,view,7"
          "${Modifier},8,view,8"
          "${Modifier},9,view,9"

          "${Modifier}+CTRL,1,toggleview,1"
          "${Modifier}+CTRL,2,toggleview,2"
          "${Modifier}+CTRL,3,toggleview,3"
          "${Modifier}+CTRL,4,toggleview,4"
          "${Modifier}+CTRL,5,toggleview,5"
          "${Modifier}+CTRL,6,toggleview,6"
          "${Modifier}+CTRL,7,toggleview,7"
          "${Modifier}+CTRL,8,toggleview,8"
          "${Modifier}+CTRL,9,toggleview,9"

          "${Modifier}+SHIFT,1,tagsilent,1"
          "${Modifier}+SHIFT,2,tagsilent,2"
          "${Modifier}+SHIFT,3,tagsilent,3"
          "${Modifier}+SHIFT,4,tagsilent,4"
          "${Modifier}+SHIFT,5,tagsilent,5"
          "${Modifier}+SHIFT,6,tagsilent,6"
          "${Modifier}+SHIFT,7,tagsilent,7"
          "${Modifier}+SHIFT,8,tagsilent,8"
          "${Modifier}+SHIFT,9,tagsilent,9"

          "${Modifier},H,focusdir,left"
          "${Modifier},J,focusdir,down"
          "${Modifier},K,focusdir,up"
          "${Modifier},L,focusdir,right"

          "${Modifier},Left,focusdir,left"
          "${Modifier},Down,focusdir,down"
          "${Modifier},Up,focusdir,up"
          "${Modifier},Right,focusdir,right"

          "${Modifier}+CTRL,H,exchange_client,left"
          "${Modifier}+CTRL,J,exchange_client,down"
          "${Modifier}+CTRL,K,exchange_client,up"
          "${Modifier}+CTRL,L,exchange_client,right"

          "${Modifier}+CTRL,Left,exchange_client,left"
          "${Modifier}+CTRL,Down,exchange_client,down"
          "${Modifier}+CTRL,Up,exchange_client,up"
          "${Modifier}+CTRL,Right,exchange_client,right"

          "${Modifier}+SHIFT,C,reload_config"
          "${Modifier}+SHIFT,E,quit"

          "${Modifier},equal,resizewin,+50,0"
          "${Modifier},minus,resizewin,-50,0"

          "${Modifier}+SHIFT,equal,resizewin,0,+50"
          "${Modifier}+SHIFT,minus,resizewin,0,-50"

          "none,XF86AudioRaiseVolume,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+ -l 1.0"
          "none,XF86AudioLowerVolume,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- -l 1.0"
          "none,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
          "none,XF86AudioMicMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
          "none,XF86MonBrightnessUp,spawn,brightnessctl set +5%"
          "none,XF86MonBrightnessDown,spawn,brightnessctl set 5%-"
        ];

        mousebind = [
          "${Modifier},btn_left,moveresize,curmove"
          "${Modifier},btn_right,moveresize,curresize"
        ];
      };
    };

  };
}
