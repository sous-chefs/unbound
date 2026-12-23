# frozen_string_literal: true

unbound_package 'unbound'

unbound_config 'unbound' do
  extra_options(server: { 'prefetch' => true, 'log-queries' => false })
  server({
           verbosity: 1,
           chroot: '',
           interface: [
             '127.0.0.1',
             '127.0.0.1@853',
           ],
         })
  notifies :restart, 'unbound_service[unbound]', :delayed
end

file '/etc/unbound/unbound.conf.d/root-auto-trust-anchor-file.conf' do
  action :delete
end if platform_family?('debian')

unbound_config_forward_zone 'test.zone' do
  forward_addr %w(1.1.1.1 8.8.8.8)
  notifies :restart, 'unbound_service[unbound]', :delayed
end

unbound_config_remote_control 'unbound-remote-control' do
  control_enable false
end

unbound_service 'unbound' do
  action :enable
end

unbound_service 'unbound start' do
  service_name 'unbound'
  config_test_file '/etc/unbound/unbound.conf'
  config_test_timeout 30
  action :start
end
