# unbound_config_cachedb

[Back to resource list](../README.md#resources)

## Uses

- [_partial/_config_file](partials/unbound__config_file.md)

## Provides

- `:unbound_config_cachedb`

## Actions

- None

## Properties

| Name                   | Name? | Type                | Default | Description                                 | Allowed Values |
| ---------------------- | ----- | ------------------- | ------- | ------------------------------------------- | -------------- |
| `config_file`          |       | String              |         | Set to override unbound configuration file. |                |
| `backend`              |       | String              |         |                                             |                |
| `secret_seed`          |       | String              |         |                                             |                |
| `redis_server_host`    |       | String              |         |                                             |                |
| `redis_server_port`    |       | Integer             |         |                                             |                |
| `redis_timeout`        |       | Integer             |         |                                             |                |
| `redis_expire_records` |       | String, true, false |         |                                             |                |

## Redis settings

Use options supported by your installed Unbound build. Omitted values
leave Unbound defaults in place.

- `cachedb_no_store true` makes this cache reader skip writes.
- `redis_server_path` selects an absolute Unix socket path.
- `redis_logical_db` selects a nonnegative database index.
- `redis_connect_timeout` sets the connection timeout in milliseconds.
- `redis_command_timeout` sets the command timeout in milliseconds.

Both timeouts accept positive integers.
