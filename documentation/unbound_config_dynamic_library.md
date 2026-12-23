# unbound_config_dynamic_library

[Back to resource list](../README.md#resources)

## Uses

- [_partial/_config_file](partials/unbound__config_file.md)

## Provides

- `:unbound_config_dynamic_library`

## Actions

- `:create`
- `:create_if_missing`
- `:delete`

Each `dynlib_file` entry is written in a `dynlib` section. Enable the
module in your server configuration on a build that supports it.

## Properties

| Name          | Name? | Type          | Default | Description                                 | Allowed Values |
| ------------- | ----- | ------------- | ------- | ------------------------------------------- | -------------- |
| `config_file` |       | String        |         | Set to override unbound configuration file. |                |
| `dynlib_file` |       | String, Array |         |                                             |                |
