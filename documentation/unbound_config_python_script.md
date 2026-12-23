# unbound_config_python_script

[Back to resource list](../README.md#resources)

## Uses

- [_partial/_config_file](partials/unbound__config_file.md)

## Provides

- `:unbound_config_python_script`

## Actions

- `:create`
- `:create_if_missing`
- `:delete`

The create actions install the Python support package and require
`python_script`. Delete removes the fragment without installing packages
or requiring the original script name.

## Properties

| Name            | Name? | Type          | Default | Description                                 | Allowed Values |
| --------------- | ----- | ------------- | ------- | ------------------------------------------- | -------------- |
| `config_file`   |       | String        |         | Set to override unbound configuration file. |                |
| `python_script` |       | String, Array |         |                                             |                |
