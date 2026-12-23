# unbound_service

[Back to resource list](../README.md#resources)

## Provides

- `:unbound_service`

## Actions

- `:start`
- `:stop`
- `:restart`
- `:reload`
- `:enable`
- `:disable`
- `:test`

## Properties

| Name                      | Name? | Type        | Default | Description                                                      | Allowed Values |
| ------------------------- | ----- | ----------- | ------- | ---------------------------------------------------------------- | -------------- |
| `service_name`            |       | String      |         | The service name to perform actions upon                         |                |
| `config_test`             |       | true, false |         | Perform configuration file test before performing service action |                |
| `config_test_fail_action` |       | Symbol      |         | Action to perform upon configuration test failure.               | raise, log     |

## Configuration checks

Set `config_test_file` to the absolute configuration path used by a
custom service. Set `config_test_timeout` to a positive number of seconds
to limit the check. Omit both to keep the default check command.

A failed check prevents a start, restart or reload. The default policy
raises an error. With `config_test_fail_action :log`, Chef logs the error,
skips the service action and continues the run.
