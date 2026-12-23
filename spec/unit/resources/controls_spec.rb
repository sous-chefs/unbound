# frozen_string_literal: true

require 'spec_helper'

describe 'Unbound configuration controls' do
  platform 'ubuntu', '24.04'
  step_into :unbound_config_server, :unbound_config_rpz_zone, :unbound_config_dns64,
            :unbound_config_dynamic_library, :unbound_config_cachedb, :unbound_config_python_script
  let(:dir) { '/etc/unbound/unbound.conf.d' }

  context 'when extending a server section' do
    recipe do
      unbound_config_server 'default' do
        server('do-ip6' => false, 'verbosity' => 1)
        extra_options(server: { 'prefetch' => true, verbosity: 2 })
      end
    end

    it 'retains original settings and renders booleans as Unbound switches' do
      %w(do-ip6:no prefetch:yes verbosity:2).each do |setting|
        is_expected.to render_file('/etc/unbound/unbound.conf').with_content(setting.sub(':', ': '))
      end
    end
  end

  context 'with response policy tags' do
    recipe do
      unbound_config_rpz_zone 'office' do
        tags 'employees'
        rpz_signal_nxdomain_ra false
      end
      unbound_config_rpz_zone 'shared' do
        tags %w(guests staff)
      end
    end

    it { is_expected.to render_file("#{dir}/rpz-zone-office.conf").with_content('rpz-signal-nxdomain-ra: no') }
    it { is_expected.to render_file("#{dir}/rpz-zone-office.conf").with_content('tags: "employees"') }
    it { is_expected.to render_file("#{dir}/rpz-zone-shared.conf").with_content('tags: "guests staff"') }
  end

  context 'with modules' do
    recipe do
      unbound_config_dynamic_library 'filters' do
        dynlib_file '/opt/example.so'
      end
      unbound_config_dns64 'ipv6' do
        dns64_ignore_aaaa %w(a.example b.example)
      end
    end

    it { is_expected.to render_file("#{dir}/dyn-lib-filters.conf").with_content(%r{dynlib:\s+dynlib-file: /opt/example.so}) }
    it { is_expected.to render_file("#{dir}/dns64.conf").with_content(/dns64-ignore-aaaa: a\.example\s+dns64-ignore-aaaa: b\.example/) }
  end

  context 'with a Redis cache' do
    recipe do
      unbound_config_cachedb 'cache' do
        backend 'redis'
        cachedb_no_store true
        redis_server_path '/run/redis/redis.sock'
        redis_logical_db 0
        redis_connect_timeout 200
        redis_command_timeout 300
      end
    end

    it 'sets write policy, socket, logical database and individual timeouts' do
      ['cachedb-no-store: yes', 'redis-server-path: /run/redis/redis.sock', 'redis-logical-db: 0',
       'redis-connect-timeout: 200', 'redis-command-timeout: 300'].each do |line|
        is_expected.to render_file("#{dir}/cachedb.conf").with_content(line)
      end
    end

    it 'rejects invalid cache limits' do
      resource = chef_run.find_resource(:unbound_config_cachedb, 'cache')
      %i(redis_logical_db redis_connect_timeout redis_command_timeout).each do |name|
        expect { resource.public_send(name, -1) }.to raise_error(Chef::Exceptions::ValidationFailed)
      end
    end
  end

  context 'on Python script removal' do
    recipe do
      unbound_config_python_script 'obsolete' do
        action :delete
      end
    end

    it { is_expected.not_to install_package('python3-unbound') }
    it { is_expected.to delete_template("#{dir}/python-script-obsolete.conf") }
  end
end

describe 'Unbound validation' do
  platform 'ubuntu', '24.04'
  step_into :unbound_service

  context 'with a custom file and timeout' do
    recipe do
      unbound_service 'custom' do
        config_test_file '/srv/test config/unbound.conf'
        config_test_timeout 8
        action :test
      end
    end

    stubs_for_provider('unbound_service[custom]') do |provider|
      expect(provider).to receive(:shell_out).with('/usr/sbin/unbound-checkconf', '/srv/test config/unbound.conf', timeout: 8).and_return(double(error!: nil))
    end

    it { is_expected.to test_unbound_service('custom') }
  end

  context 'when a check times out' do
    recipe do
      unbound_service 'custom' do
        config_test_timeout 3
        action :reload
      end
    end

    stubs_for_provider('unbound_service[custom]') do |provider|
      allow(provider).to receive(:shell_out).and_raise(Mixlib::ShellOut::CommandTimeout, 'check timed out')
    end

    it { expect { chef_run }.to raise_error(RuntimeError, /Configuration test failed.*check timed out/m) }
  end

  context 'when a failed check should log' do
    recipe do
      unbound_service 'custom' do
        config_test_fail_action :log
        action :restart
      end
    end

    stubs_for_provider('unbound_service[custom]') do |provider|
      command = double(stderr: 'invalid option')
      allow(command).to receive(:error!).and_raise(Mixlib::ShellOut::ShellCommandFailed)
      allow(provider).to receive(:shell_out).and_return(command)
    end

    it 'does not schedule a restart' do
      expect(chef_run.resource_collection.all_resources.map(&:resource_name)).not_to include(:service)
    end
  end
end
