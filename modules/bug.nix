{ denTest, inputs, ... }:
{

  flake.tests.bogus = {

    broken = denTest (
      {
        den,
        igloo, # igloo = nixosConfigurations.igloo.config
        provider,
        ...
      }:
      {

        imports = [
          (inputs.den.namespace "provider" [
            true
            inputs.provider
          ])
        ];

        den.hosts.x86_64-linux.igloo.users.tux = {
        };

        den.aspects.igloo = den.lib.parametric {
          includes = [ provider.broken ];
        };

        expr = igloo.environment.sessionVariables.PROVIDER_HOST ? _;
        expected = "igloo";
      }
    );

    working = denTest (
      {
        den,
        igloo, # igloo = nixosConfigurations.igloo.config
        provider,
        ...
      }:
      {

        imports = [
          (inputs.den.namespace "provider" [
            true
            inputs.provider
          ])
        ];

        den.hosts.x86_64-linux.igloo.users.tux = {
        };

        den.aspects.igloo = den.lib.parametric {
          includes = [ provider.working ];
        };

        expr = igloo.environment.sessionVariables.PROVIDER_HOST ? _;
        expected = "working";
      }
    );

    workingLocal = denTest (
      {
        den,
        igloo, # igloo = nixosConfigurations.igloo.config
        provider,
        ...
      }:
      {

        imports = [
          (inputs.den.namespace "provider" [
            true
            inputs.provider
          ])
        ];

        provider.workingLocal =
          { host, ... }:
          {
            ${host.class} = {
              environment.sessionVariables.PROVIDER_HOST = host.name;
            };
          };

        den.hosts.x86_64-linux.igloo.users.tux = {
        };

        den.aspects.igloo = den.lib.parametric {
          includes = [ provider.workingLocal ];
        };

        expr = igloo.environment.sessionVariables.PROVIDER_HOST ? _;
        expected = "igloo";
      }
    );

  };
}
