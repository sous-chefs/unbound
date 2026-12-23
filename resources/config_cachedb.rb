# frozen_string_literal: true
#
# Cookbook:: unbound
# Resource:: config_cachedb
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

provides :unbound_config_cachedb
unified_mode true

include Unbound::Cookbook::Helpers

use '_partial/_config_file'

property :config_file, String,
          default: lazy { "#{config_dir}/cachedb.conf" },
          desired_state: false,
          description: 'Set to override unbound configuration file.'

property :backend, String

property :secret_seed, String

property :redis_server_host, String

property :redis_server_port, Integer

property :redis_timeout, Integer
property :cachedb_no_store, [String, true, false],
          coerce: proc { |p| unbound_yes_no?(p) }
property :redis_server_path, String, regex: %r{\A/[^\r\n]+\z}
property :redis_logical_db, Integer, callbacks: { 'must be nonnegative' => proc { |v| v >= 0 } }
property :redis_connect_timeout, Integer, callbacks: { 'must be positive' => proc(&:positive?) }
property :redis_command_timeout, Integer, callbacks: { 'must be positive' => proc(&:positive?) }

property :redis_expire_records, [String, true, false],
          coerce: proc { |p| unbound_yes_no?(p) }

load_current_value do |new_resource|
  current_value_does_not_exist! unless ::File.exist?(new_resource.config_file)

  if ::File.exist?(new_resource.config_file)
    owner ::Etc.getpwuid(::File.stat(new_resource.config_file).uid).name
    group ::Etc.getgrgid(::File.stat(new_resource.config_file).gid).name
    mode ::File.stat(new_resource.config_file).mode.to_s(8)[-4..-1]
  end
end

action_class do
  include Unbound::Cookbook::Helpers

  def do_template_action(action_type)
    cachedb_config = {
      'backend' => new_resource.backend,
      'cachedb-no-store' => new_resource.cachedb_no_store,
      'redis-server-path' => new_resource.redis_server_path,
      'redis-logical-db' => new_resource.redis_logical_db,
      'redis-connect-timeout' => new_resource.redis_connect_timeout,
      'redis-command-timeout' => new_resource.redis_command_timeout,
      'secret-seed' => new_resource.secret_seed,
      'redis-server-host' => new_resource.redis_server_host,
      'redis-server-port' => new_resource.redis_server_port,
      'redis-timeout' => new_resource.redis_timeout,
      'redis-expire-records' => new_resource.redis_expire_records,
    }.compact

    config = {
      'cachedb' => cachedb_config,
    }

    perform_config_action(config, action_type)
  end
end

%i(create create_if_missing delete).each { |action_type| action(action_type) { do_template_action(action_type) } }
