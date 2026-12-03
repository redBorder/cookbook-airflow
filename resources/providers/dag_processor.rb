# Cookbook:: airflow
# Provider:: dag_processor

include Airflow::DagProcessor

action :add do
  begin
    service 'airflow-dag-processor' do
      service_name 'airflow-dag-processor'
      ignore_failure true
      supports status: true, restart: true, enable: true
      action [:enable, :start]
    end

    Chef::Log.info('Airflow Dag Processor has been processed')
  rescue => e
    Chef::Log.error(e.message)
  end
end

action :remove do
  begin
    service 'airflow-dag-processor' do
      service_name 'airflow-dag-processor'
      ignore_failure true
      supports status: true, enable: true
      action [:stop, :disable]
    end

    Chef::Log.info('Airflow Dag Processor service has been removed')
  rescue => e
    Chef::Log.error(e.message)
  end
end
