{
  config,
  pkgs,
  ...
}:
let
  inherit (builtins) head;
  peers = config.signal.remoteMachines;
in
{
  config = {
    environment.systemPackages = [ pkgs.wireguard-tools ];

    security.nix-secrets.secrets = {
      "base/wireguard/wg-signal/presharedKey" = {
        generator = "wireguard";
        owner = "systemd-network";
        group = "systemd-network";
      };
      "base/wireguard/gossipSecret" = {
        generator = "wireguard";
        recipients = [
          "artemis"
          "terra"
          "hermes"
        ];
      };
    };

    services.wgautomesh = {
      enable = true;
      gossipSecretFile = config.security.nix-secrets.secrets."base/wireguard/gossipSecret".path;
      logLevel = "debug";
      settings = {
        gossip_port = 1666;
        interface = "wg-signal";
        peers = map (peer: {
          address = (head peer.wireguard.addresses).address;
          endpoint = peer.wireguard.endpoint;
          pubkey = peer.wireguard.publicKey;
        }) peers;
      };
    };
  };
}
