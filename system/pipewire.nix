{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.nix-leonhard.audio.enable {
    systemd.user.services.headset-keepalive = {
      wantedBy = [ "default.target" ];
      after = [
        "pipewire.service"
        "pipewire-pulse.service"
        "wireplumber.service"
      ];
      serviceConfig = {
        Restart = "always";
        RestartSec = 2;
        ExecStart = "${pkgs.ffmpeg}/bin/ffmpeg -loglevel error -f lavfi -i sine=frequency=25:sample_rate=48000 -af volume=0.032 -ac 2 -f pulse -stream_name headset-keepalive default";
      };
    };

    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      pulse.enable = true;

      extraConfig.pipewire."99-headset-standard-eq" = {
        "context.modules" = [
          {
            name = "libpipewire-module-filter-chain";
            args = {
              "node.description" = "Headset Standard EQ";
              "media.name" = "Headset Standard EQ";
              "filter.graph" = {
                nodes = [
                  {
                    type = "builtin";
                    label = "linear";
                    name = "preL";
                    control = {
                      Mult = 0.501;
                      Add = 0.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "linear";
                    name = "preR";
                    control = {
                      Mult = 0.501;
                      Add = 0.0;
                    };
                  }

                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqL1";
                    control = {
                      Freq = 31;
                      Q = 1.41;
                      Gain = 4.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqL2";
                    control = {
                      Freq = 63;
                      Q = 1.41;
                      Gain = 4.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqL3";
                    control = {
                      Freq = 125;
                      Q = 1.41;
                      Gain = 3.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqL4";
                    control = {
                      Freq = 250;
                      Q = 1.41;
                      Gain = 0.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqL5";
                    control = {
                      Freq = 500;
                      Q = 1.41;
                      Gain = -3.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqL6";
                    control = {
                      Freq = 1000;
                      Q = 1.41;
                      Gain = -1.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqL7";
                    control = {
                      Freq = 2000;
                      Q = 1.41;
                      Gain = 3.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqL8";
                    control = {
                      Freq = 4000;
                      Q = 1.41;
                      Gain = 5.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqL9";
                    control = {
                      Freq = 8000;
                      Q = 1.41;
                      Gain = 2.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqL10";
                    control = {
                      Freq = 16000;
                      Q = 1.41;
                      Gain = 1.0;
                    };
                  }

                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqR1";
                    control = {
                      Freq = 31;
                      Q = 1.41;
                      Gain = 4.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqR2";
                    control = {
                      Freq = 63;
                      Q = 1.41;
                      Gain = 4.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqR3";
                    control = {
                      Freq = 125;
                      Q = 1.41;
                      Gain = 3.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqR4";
                    control = {
                      Freq = 250;
                      Q = 1.41;
                      Gain = 0.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqR5";
                    control = {
                      Freq = 500;
                      Q = 1.41;
                      Gain = -3.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqR6";
                    control = {
                      Freq = 1000;
                      Q = 1.41;
                      Gain = -1.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqR7";
                    control = {
                      Freq = 2000;
                      Q = 1.41;
                      Gain = 3.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqR8";
                    control = {
                      Freq = 4000;
                      Q = 1.41;
                      Gain = 5.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqR9";
                    control = {
                      Freq = 8000;
                      Q = 1.41;
                      Gain = 2.0;
                    };
                  }
                  {
                    type = "builtin";
                    label = "bq_peaking";
                    name = "eqR10";
                    control = {
                      Freq = 16000;
                      Q = 1.41;
                      Gain = 1.0;
                    };
                  }
                ];
                links = [
                  {
                    output = "preL:Out";
                    input = "eqL1:In";
                  }
                  {
                    output = "eqL1:Out";
                    input = "eqL2:In";
                  }
                  {
                    output = "eqL2:Out";
                    input = "eqL3:In";
                  }
                  {
                    output = "eqL3:Out";
                    input = "eqL4:In";
                  }
                  {
                    output = "eqL4:Out";
                    input = "eqL5:In";
                  }
                  {
                    output = "eqL5:Out";
                    input = "eqL6:In";
                  }
                  {
                    output = "eqL6:Out";
                    input = "eqL7:In";
                  }
                  {
                    output = "eqL7:Out";
                    input = "eqL8:In";
                  }
                  {
                    output = "eqL8:Out";
                    input = "eqL9:In";
                  }
                  {
                    output = "eqL9:Out";
                    input = "eqL10:In";
                  }

                  {
                    output = "preR:Out";
                    input = "eqR1:In";
                  }
                  {
                    output = "eqR1:Out";
                    input = "eqR2:In";
                  }
                  {
                    output = "eqR2:Out";
                    input = "eqR3:In";
                  }
                  {
                    output = "eqR3:Out";
                    input = "eqR4:In";
                  }
                  {
                    output = "eqR4:Out";
                    input = "eqR5:In";
                  }
                  {
                    output = "eqR5:Out";
                    input = "eqR6:In";
                  }
                  {
                    output = "eqR6:Out";
                    input = "eqR7:In";
                  }
                  {
                    output = "eqR7:Out";
                    input = "eqR8:In";
                  }
                  {
                    output = "eqR8:Out";
                    input = "eqR9:In";
                  }
                  {
                    output = "eqR9:Out";
                    input = "eqR10:In";
                  }
                ];
                inputs = [
                  "preL:In"
                  "preR:In"
                ];
                outputs = [
                  "eqL10:Out"
                  "eqR10:Out"
                ];
              };
              "audio.channels" = 2;
              "audio.position" = [
                "FL"
                "FR"
              ];
              "capture.props" = {
                "node.name" = "effect_input.headset_standard";
                "media.class" = "Audio/Sink";
              };
              "playback.props" = {
                "node.name" = "effect_output.headset_standard";
                "node.passive" = true;
              };
            };
          }
        ];
      };

      extraConfig.pipewire."99-rnnoise" = {
        "context.modules" = [
          {
            name = "libpipewire-module-filter-chain";
            args = {
              "node.description" = "Noise Canceling Mic";
              "media.name" = "Noise Canceling Mic";
              "filter.graph" = {
                nodes = [
                  {
                    type = "ladspa";
                    name = "rnnoise";
                    plugin = "${pkgs.rnnoise-plugin}/lib/ladspa/librnnoise_ladspa.so";
                    label = "noise_suppressor_mono";
                    control = {
                      "VAD Threshold (%)" = 50.0;
                      "VAD Grace Period (ms)" = 200;
                      "Retroactive VAD Grace (ms)" = 0;
                    };
                  }
                ];
              };
              "audio.rate" = 48000;
              "audio.channels" = 1;
              "audio.position" = [ "MONO" ];
              "capture.props" = {
                "node.name" = "capture.rnnoise_source";
                "node.passive" = true;
                "target.object" = "~alsa_input.usb-1532_.*";
              };
              "playback.props" = {
                "node.name" = "rnnoise_source";
                "media.class" = "Audio/Source";
              };
            };
          }
        ];
      };
    };
  };
}
