{
  lib,
  fetchFromGitHub,
  buildHomeAssistantComponent,
}:

buildHomeAssistantComponent rec {
  owner = "jameskorzekwa";
  domain = "ambient_local";
  version = "0.6.0";

  src = fetchFromGitHub {
    owner = "jameskorzekwa";
    repo = "ha-ambient-local";
    tag = "v${version}";
    hash = "sha256-K5zpWglJOZKURStnACGvFp699zE96YHWpn8iHxDRYcE=";
  };

  dependencies = [ ];

  meta = {
    changelog = "https://github.com/jameskorzekwa/ha-ambient-local/releases/tag/${src.tag}";
    description = "Self-contained integration for local Ambient Weather consoles";
    homepage = "https://github.com/jameskorzekwa/ha-ambient-local";
    license = lib.licenses.mit;
  };
}
