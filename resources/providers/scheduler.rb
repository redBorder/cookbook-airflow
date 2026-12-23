# Cookbook:: airflow
# Provider:: scheduler

include Airflow::Scheduler

action :add do
  begin
    service 'airflow-scheduler' do
      service_name 'airflow-scheduler'
      ignore_failure true
      supports status: true, restart: true, enable: true
      action [:enable, :start]
    end

    Chef::Log.info('Airflow Scheduler has been processed')
  rescue => e
    Chef::Log.error(e.message)
  end
end

action :remove do
  begin
    service 'airflow-scheduler' do
      service_name 'airflow-scheduler'
      ignore_failure true
      supports status: true, enable: true
      action [:stop, :disable]
    end

    Chef::Log.info('Airflow Scheduler service has been removed')
  rescue => e
    Chef::Log.error(e.message)
  end
end
