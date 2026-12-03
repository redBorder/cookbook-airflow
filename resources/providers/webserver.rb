# Cookbook:: airflow
# Provider:: webserver

include Airflow::WebServer

action :add do
  begin
    service 'airflow-webserver' do
      service_name 'airflow-webserver'
      ignore_failure true
      supports status: true, restart: true, enable: true
      action [:enable, :start]
    end

    Chef::Log.info('Airflow Webserver has been processed')
  rescue => e
    Chef::Log.error(e.message)
  end
end

action :remove do
  begin
    service 'airflow-webserver' do
      service_name 'airflow-webserver'
      ignore_failure true
      supports status: true, enable: true
      action [:stop, :disable]
    end

    Chef::Log.info('Airflow Webserver service has been removed')
  rescue => e
    Chef::Log.error(e.message)
  end
end
