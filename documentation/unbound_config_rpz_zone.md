# unbound_config_rpz_zone

[Back to resource list](../README.md#resources)

## Uses

- [_partial/_config_file](partials/unbound__config_file.md)

## Provides

- `:unbound_config_rpz_zone`

## Actions

- `:create`
- `:create_if_missing`
- `:delete`

Supply `tags` as a single tag or an array. The template quotes the tag
list. Set `rpz_signal_nxdomain_ra` to emit `rpz-signal-nxdomain-ra`.

## Properties

| Name                     | Name? | Type                | Default | Description                                 | Allowed Values                                    |
| ------------------------ | ----- | ------------------- | ------- | ------------------------------------------- | ------------------------------------------------- |
| `config_file`            |       | String              |         | Set to override unbound configuration file. |                                                   |
| `zone_name`              |       | String              |         |                                             |                                                   |
| `primary`                |       | String, Array       |         |                                             |                                                   |
| `master`                 |       | String, Array       |         |                                             |                                                   |
| `url`                    |       | String, Array       |         |                                             |                                                   |
| `allow_notify`           |       | String, Array       |         |                                             |                                                   |
| `zonefile`               |       | String              |         |                                             |                                                   |
| `rpz_action_override`    |       | String, Symbol      |         |                                             | nxdomain, nodata, passthru, drop, disabled, cname |
| `rpz_cname_override`     |       | String              |         |                                             |                                                   |
| `rpz_log`                |       | String, true, false |         |                                             |                                                   |
| `rpz_log_name`           |       | String              |         |                                             |                                                   |
| `rpz_signal_nxdomain_ra` |       | String, true, false |         |                                             |                                                   |
| `for_downstream`         |       | String, true, false |         |                                             |                                                   |
| `tags`                   |       | String, Array       |         |                                             |                                                   |
