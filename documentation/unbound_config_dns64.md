# unbound_config_dns64

[Back to resource list](../README.md#resources)

## Uses

- [_partial/_config_file](partials/unbound__config_file.md)

## Provides

- `:unbound_config_dns64`

## Actions

- `:create`
- `:create_if_missing`
- `:delete`

Use a domain string or an array of domains for `dns64_ignore_aaaa`.
Each domain becomes a separate directive.

## Properties

| Name                | Name? | Type                | Default | Description                                 | Allowed Values |
| ------------------- | ----- | ------------------- | ------- | ------------------------------------------- | -------------- |
| `config_file`       |       | String              |         | Set to override unbound configuration file. |                |
| `dns64_prefix`      |       | String              |         |                                             |                |
| `dns64_synthall`    |       | String, true, false |         |                                             |                |
| `dns64_ignore_aaaa` |       | String, Array       |         |                                             |                |
