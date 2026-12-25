{ config, inputs, ... }: {
  flake.modules.nixos.ollama = { pkgs, lib, ... }: {
    services.ollama = {
      enable = true;
      package = lib.mkDefault pkgs.ollama-rocm;

      loadModels = lib.mkDefault [
        "qwen3.5:4b"
        "qwen3.8:27b"
        "qwen3:8b"
        "nomic-embed-text"
      ];

      environmentVariables = {
        OLLAMA_MAX_LOADED_MODELS = "2";
        OLLAMA_CONTEXT_LENGTH = "16384";
      };
    };

    systemd.services.ollama-model-loader.wantedBy = lib.mkForce [ "ollama.service" ];
  };
}
