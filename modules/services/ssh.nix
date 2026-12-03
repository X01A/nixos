{
  config,
  pkgs,
  lib,
  ...
}:

with lib;
let
  cfg = config.indexyz.services.ssh;
  keys = [
    # Main Key
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBuNngR3JgkjC7I7g8/v4YQNH8Pu13bZcCl9q7Ho8hYJ"
    # Yubi Key
    "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIJ2VGrmjVBgF8cim47K/iDAG5nqKonLEseUzCEc0jhbYAAAABHNzaDo= indexyz-yubikey-fido"
    # herdr mobile
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIP+ziAl91JBqlmQsizrQDIqqFk2p6LRcTySeDhYkYMYU herdr-mobile"
    # post-quantum key
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAbPZQWVij/wo6BvMe0xOboi/7u2qXJD8yUT2UeNozkF8yQ609wjVyk+BIH3PYKJLEK5VdAkIMufx56xsQP9Y9bWgG6450Rv6jiJ0WwX49pTvsR8tMO59b8XdKugMiT7VS8EcuZmlsyRmhpQUqdkyLqiy9n/jEd5yLDUPVFiQIFbIaWUEfvqt4jsRG7KyTG62dMu+ZV3qYP1OLfXzDJD0S4dtySLH2gZycniysIWQwYO3Cs4PJd2pCS/ISSgFpe9oUDEdBftYQZAJwVsTsMs5Xwdr2Xjbr3/XSE/FSKKtZr66qVsP2EQi/fjDZ/oeLJxaena/VCG6GzfbazhPDPKn7bp3xNEjzUN/og463FccrG4SDhzJOlS7ui4rp0TS6D3pdHS579kvbRcnSqKQlG30Vnr9RciGSIW26wfNY86zaDKHzsA/hIEi6mZKSh1L0PnGJttPxzFHYpMKFkUdnUvmIf5QKqMjpEJibccY2fozWdothVIBFx2HZVON+tuFnagu6egyq02tItzM/yGg/3UTgtke2cUuBkZzXsJynlBclM/i2uNi3JdlLXhxzW0HunkzB1nkXlfHQ1ioz/H4hy0z1N27vXevkE8lyCGvBp3EbV2qyD4jBfUgGkHhjvFSw/HTvwNI7T7jklBwYnuJwICDTp0GMIWB73TZopYKGzpDzvWye01wLvCdwoum6TD/h+o3WBAb39eGC4301d/wsLy/icy/WsIvvTSQrXgMTClwn7fJAQbXG6PtWfbPMi1hOX7kgMn5X73YXw/DM1J0F+7RC/kpMDuTXQI2BNKc9i3An3O9VcX+e72HXrWPIB4I4/EvISzs0GVo9cPKuLF2JG4iyQnGesCb8zgOOdxJeonWdZfxjuON2dWXUXo9GrCrym9Xvf8YOBJkX3d/ley+l/Z/emSrL038bcApofOqM2na4oTV+4p8c+YSEjhMxWIEZo4ccPV0aP4brz6AhGBkzZIQ1KtG+tcQ/litI2bMhGbxeUFcW4unbgrHs+YQMn0jhJEe1FGaaB2gyz3RkSibbLPzfhv9PCOMI5tgyUAshIQpqQ1FPEmVb9dDmfAG1i38AhQ2nqb9qvDZbNXRnFnhUYBZBQWuuHjlH1y+N0QrP2+rTDBQodx/TgoDu/inHsc2qkaCjrQRoVYYqLDFc7bZ8cbeofXc3GHoEXuxUNxdD6Le52N+cw/9eWSBhDNdb9Uit4YefOfALyYwK4uFaEHbaCVMvvsrPyD2m5SHqlUJcTHRTldGx54ghDqp7wDm7Wz+vUJsE9nIFnMxEnx+40c7TlRDPfQS+egajO5DBHuVziKWYmVs9NdkBL1T0V8vIC7NiXKNysFuw0myiLiSSCtKCcfF4nlx/ht9CBJVkWkcPkYa/cPSgMvL6v/eHWBEzdsgq1YKN49lKqAuWxfWIJm2PXlh0M88rST+45y8hQIdcSMsHKkGtCVrG2/1ZEs4zs96YxQHqj2rmAcwoNx06+dNfoW/PUb+aOpKofEfSJVP39iOsFe8y8RtKzhjs7XOtvXOLI00fIEbstAlvWXyy6j4CfjwfLpItvPoDxMWiq5QD2SAbhHGyudx1P37Y+9xCxpTb9S0fTjM559ax1ZUI+mRax/KonujQeTPAxqtFX6vNJbhrUkxPMn+pmFXHkteHlW3n2e0BE2sYAkMd0tXzXrtBPUmppRWexp6nx/e7YoryCpggxur92m1mCBV97USxCF9ZxwuwswGPB63QAMFYcuv2oFJnTFgHZVCVWCU5jZ5ylVBhCx39qRL6Livw1cYziRN0Mmes"
  ];
in
{
  options = {
    indexyz.services.ssh = {
      enable = mkEnableOption "Enable ssh config override";

      keys = mkOption {
        default = keys;
        type = with types; listOf str;
      };
    };
  };

  config = mkIf cfg.enable {
    services.openssh = {
      enable = true;

      settings = {
        X11Forwarding = true;
        PermitRootLogin = lib.mkDefault "prohibit-password";
        PasswordAuthentication = false;

        # 暴力破解惩罚：认证失败 30s、无效用户/超时 1m，累计上限 1h
        PerSourcePenalties = "authfail:30s invaliduser:1m grace-exceeded:1m min:15s max:1h";
        # 回环豁免，避免本机自连/端口转发被误封
        PerSourcePenaltyExemptList = "127.0.0.0/8,::1/128";
      };
    };

    networking.firewall.allowedTCPPorts = [ 22 ];

    users.users = {
      root.openssh.authorizedKeys.keys = cfg.keys;
      indexyz.openssh.authorizedKeys.keys = cfg.keys;
    };
  };

}
