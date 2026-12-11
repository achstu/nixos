{ pkgs, ... }:

{
  services.ollama = {
    enable = true;
    package = pkgs.ollama-cpu;
    # Optional: preload models, see https://ollama.com/library
    loadModels = [
      "lfm3:1.7b"
      "qwen3.5:4b"
      "qwen3.5:9b"
      # "llama3.2:3b"
      # "deepseek-r1:1.5b"
    ];
  };
}
