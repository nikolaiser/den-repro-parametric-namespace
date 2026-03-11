{ inputs, den, ... }:
{
  imports = [
    inputs.den.flakeModule
    (inputs.den.namespace "provider" true)
  ];

  provider.broken =
    { host, ... }:
    {
      ${host.class} = {
        environment.sessionVariables.PROVIDER_HOST = host.name;
      };
    };

  provider.working = {
    nixos = {
      environment.sessionVariables.PROVIDER_HOST = "working";
    };
  };
}
