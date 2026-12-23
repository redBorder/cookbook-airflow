# Cookbook:: airflow
# Provider:: triggerer

include Airflow::Triggerer

action :add do
  begin
    service 'airflow-triggerer' do
      service_name 'airflow-triggerer'
      ignore_failure true
      supports status: true, restart: true, enable: true
      action [:enable, :start]
    end

    Chef::Log.info('Airflow Triggerer has been processed')
  rescue => e
    Chef::Log.error(e.message)
  end
end

action :remove do
  begin
    service 'airflow-triggerer' do
      service_name 'airflow-triggerer'
      ignore_failure true
      supports status: true, enable: true
      action [:stop, :disable]
    end

    Chef::Log.info('Airflow Triggerer service has been removed')
  rescue => e
    Chef::Log.error(e.message)
  end
end
