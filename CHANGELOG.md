cookbook-airflow CHANGELOG
===============

## 3.0.4

  - Miguel Negrón
    - [d77c439] Merge pull request #26 from redBorder/improvement/#28026_cookbook_sbom_deps
  - manegron
    - [f4d09e9] Add the cookbook dependencies and the installed packages to the SBOM

## 3.0.3

  - Miguel Negrón
    - [c704638] Merge pull request #25 from redBorder/improvement/#28023_actions_node24
  - manegron
    - [2ba16b8] Update the pinned actions to their Node 24 versions

## 3.0.2

  - Miguel Negrón
    - [8e564e8] Merge pull request #21 from redBorder/improvement/#27985_pin_ci_tools
  - manegron
    - [2bbc64a] Pin the CI tools and restrict the workflow token

## 3.0.1

  - Miguel Negrón
    - [ca55a6c] Merge pull request #20 from redBorder/feature/sbom
  - manegron
    - [ca55a6c] Generate the SBOM and the vulnerability report of each release

## 3.0.0

  - Miguel Negrón
    - [ba1b53e] Merge pull request #19 from redBorder/improvement/#27292_remove_consul
  - manegron
    - [ba1b53e] Merge pull request #19 from redBorder/improvement/#27292_remove_consul
    - [298c24f] Remove consul dependencies

## 2.0.0

  - Miguel Negrón
    - [8ab54a2] Merge pull request #17 from redBorder/improvement/#27293_minio_to_seaweed
  - manegron
    - [8ab54a2] Merge pull request #17 from redBorder/improvement/#27293_minio_to_seaweed
    - [a840cbc] Swap minio by seaweed

## 1.2.2

  - manegron
    - [d48d421] Upload cookbook only if opscode-erchef is active

## 1.2.1

  - nilsver
    - [ebf5fd0] Bugfix/#23891 default path changed by airflow (#15)

## 1.2.0

  - Vimesa
    - [dcdc2b5] Remove action ‘remove’ from redborder-malware-pythonpyenv (#13)

## 1.1.0

  - vimesa
    - [67033af] Add logging_level

## 1.0.0

  - Rafael Gomez
    - [98f66ce] If airflow_webserver_hosts is empty or have more than 1 entry use the ipmgt as base url
    - [107fe3f] Use airflow_webserver_hosts.first in airflow config file
    - [0bd4bcc] Create airflow_dags_folder and airflow_venv_bin attributes
  - vimesa
    - [bbf59d2] Modify the DAG for Logstash, make it run in a cluster
    - [b6368c5] Add airflow user to malware group
    - [4b082ba] Generate UUID
    - [6547cff] Run the following DAG only if files have been moved
    - [0c9afa8] Modify DAG name, add tags
    - [50ab0bf] Add first DAGs and their configuration
    - [cbd9a54] Add MinIo connection

## 0.3.0

  - Rafa Gómez
    - [0545f94] Feature/#23213 Make dag processor and airflow triggerer cluster compatible (#8)

## 0.2.0

  - Rafa Gómez
    - [18752c7] Feature/#23083 Make airflow compatible with a cluster-node environment (#5)

## 0.1.0

  - vimesa
    - [bfc572c] Fix the error when disabling Airflow.
    - [9445d97] Add new package redborder-malware-pythonpyenv
  - Rafael Gomez
    - [643187f] Remove unnecessary block
    - [c475f22] Change simple_auth_manager_passwords.json to be created at /opt/airflow, fix remove directory airflow_env_dir and register airflow web with the mgt ip
    - [880d4e5] Enable authenticaction and put automatic authenticaction to False
    - [3484dc0] Remove unused vairable to pass linter
    - [e1007ce] Using the magement ip instead of the sync in the base url
