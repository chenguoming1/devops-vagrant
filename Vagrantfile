$install_aws_cli = <<-'SCRIPT'
  apt-get install unzip
  curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
  unzip awscliv2.zip
  ./aws/install 
SCRIPT

$install_ansible = <<-'SCRIPT'
  apt-get install -y ansible
SCRIPT

$install_tfswitch = <<-'SCRIPT'
  curl -L https://raw.githubusercontent.com/warrensbox/terraform-switcher/release/install.sh | bash
SCRIPT

$install_mysqlserver_master_slave = <<-'SCRIPT'
  apt-get update -y
  apt install mysql-server mysql-client -y
SCRIPT

$install_mysqlserver_slave = <<-'SCRIPT'
  sed -i 's/^\(bind-address\s*=\s*\).*$/\110.0.0.5/' /etc/mysql/mysql.conf.d/mysqld.cnf
  sed -i 's/.*server-id\s*=\s*.*/server-id=2/1' /etc/mysql/mysql.conf.d/mysqld.cnf

  echo "log_bin = /var/log/mysql/mysql-bin.log" >> /etc/mysql/mysql.conf.d/mysqld.cnf
  echo "log_bin_index =/var/log/mysql/mysql-bin.log.index" >> /etc/mysql/mysql.conf.d/mysqld.cnf
  echo "relay_log = /var/log/mysql/mysql-relay-bin" >> /etc/mysql/mysql.conf.d/mysqld.cnf
  echo "relay_log_index = /var/log/mysql/mysql-relay-bin.index" >> /etc/mysql/mysql.conf.d/mysqld.cnf
  systemctl restart mysql

  # STOP SLAVE;
  # CHANGE MASTER TO MASTER_HOST ='10.0.0.6', MASTER_USER ='replication_user', MASTER_PASSWORD ='password', MASTER_LOG_FILE = 'mysql-bin.000001', MASTER_LOG_POS = 728;
  # START SLAVE;
  # SHOW SLAVE STATUS\G
SCRIPT

$install_mysqlserver_master = <<-'SCRIPT'
  sed -i 's/^\(bind-address\s*=\s*\).*$/\110.0.0.6/' /etc/mysql/mysql.conf.d/mysqld.cnf
  sed -i 's/.*server-id\s*=\s*.*/server-id=1/1' /etc/mysql/mysql.conf.d/mysqld.cnf

  echo "log_bin = /var/log/mysql/mysql-bin.log" >> /etc/mysql/mysql.conf.d/mysqld.cnf
  echo "log_bin_index =/var/log/mysql/mysql-bin.log.index" >> /etc/mysql/mysql.conf.d/mysqld.cnf
  echo "relay_log = /var/log/mysql/mysql-relay-bin" >> /etc/mysql/mysql.conf.d/mysqld.cnf
  echo "relay_log_index = /var/log/mysql/mysql-relay-bin.index" >> /etc/mysql/mysql.conf.d/mysqld.cnf
  systemctl restart mysql
  systemctl status mysql

  # CREATE USER 'replication_user'@'10.0.0.5' IDENTIFIED BY 'password';
  # GRANT REPLICATION SLAVE ON *.* TO 'replication_user'@'10.0.0.5';
  # SHOW MASTER STATUS\G
  # *************************** 1. row ***************************
  #              File: mysql-bin.000001
  #          Position: 728
  #      Binlog_Do_DB: 
  #  Binlog_Ignore_DB: 
  # Executed_Gtid_Set: 
  # 1 row in set (0.00 sec)
SCRIPT

$install_mysqlserver = <<-'SCRIPT'
  apt-get update -y
  apt-get install mysql-server -y
SCRIPT

$install_vuejs = <<-'SCRIPT'
  apt update -y
  apt install nodejs npm -y
  npm install vue@next
SCRIPT

$install_nodejs18 = <<-'SCRIPT'
  curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
  sudo apt-get install -y nodejs
SCRIPT

$install_nodejs = <<-'SCRIPT'
  apt update -y
  apt install nodejs npm -y
  npm install -g npm@latest
SCRIPT

$install_ntp = <<-'SCRIPT'
  apt-get update -y
  apt-get install ntp -y
  apt-get install chrony -y
SCRIPT

$install_pip = <<-'SCRIPT'
  apt-get install python3-pip -y
SCRIPT

$install_pipenv = <<-'SCRIPT'
  python3 -m pip install --user pipenv
SCRIPT

$install_zip = <<-'SCRIPT'
  apt-get install zip -y
SCRIPT

$install_php8 = <<-'SCRIPT'
  apt-get install software-properties-common -y
  add-apt-repository ppa:ondrej/php -y
  apt-get update -y
  apt-get install php8.0 php8.0-gd php8.0-mbstring php8.0-xml php8.0-mysql php8.0-curl php-zip php8.0-fpm -y
SCRIPT

$install_php7 = <<-'SCRIPT'
  apt-get install zip unzip software-properties-common
  add-apt-repository ppa:ondrej/php -y
  apt-get update -y
  apt-get install php7.4 php7.4-gd php7.4-mbstring php7.4-xml php7.4-mysql php7.4-curl php7.4-fpm php7.4-gmp php7.4-zip  php7.4-pgsql php7.4-mongo -y
SCRIPT

$install_redis = <<-'SCRIPT'
  apt-get install redis-server -y
SCRIPT

$install_composer = <<-'SCRIPT'
  apt-get update -y
  apt-get install php-cli unzip -y
  curl -sS https://getcomposer.org/installer -o composer-setup.php
  HASH=`curl -sS https://composer.github.io/installer.sig`
  echo $HASH
  php -r "if (hash_file('SHA384', 'composer-setup.php') === '$HASH') { echo 'Installer verified'; } else { echo 'Installer corrupt'; unlink('composer-setup.php'); } echo PHP_EOL;"
  php composer-setup.php --install-dir=/usr/local/bin --filename=composer
SCRIPT

$install_nvm = <<-'SCRIPT'
  curl https://raw.githubusercontent.com/creationix/nvm/master/install.sh | bash 
  nvm install 14.17.3
SCRIPT

$install_elasticsearch = <<-'SCRIPT'
  curl -fsSL https://artifacts.elastic.co/GPG-KEY-elasticsearch | apt-key add -
  echo "deb https://artifacts.elastic.co/packages/7.x/apt stable main" | tee -a /etc/apt/sources.list.d/elastic-7.x.list
  apt-get update
  apt-get install elasticsearch
SCRIPT

$install_psql = <<-'SCRIPT'
  apt-get update -y
  apt-get install postgresql postgresql-contrib -y
SCRIPT


$install_make = <<-'SCRIPT'
  apt-get update -y
  apt-get install make -y
SCRIPT

$install_yarn = <<-'SCRIPT'
  curl -sS https://dl.yarnpkg.com/debian/pubkey.gpg | sudo apt-key add
  echo "deb https://dl.yarnpkg.com/debian/ stable main" | sudo tee /etc/apt/sources.list.d/yarn.list
SCRIPT

$install_cfssl = <<-'SCRIPT'
  #https://github.com/cloudflare/cfssl/releases
  wget -q --show-progress --https-only --timestamping \
  https://github.com/cloudflare/cfssl/releases/download/v1.6.2/cfssl_1.6.2_linux_amd64 \
  https://github.com/cloudflare/cfssl/releases/download/v1.6.2/cfssljson_1.6.2_linux_amd64
  chmod +x cfssl_1.6.2_linux_amd64 cfssljson_1.6.2_linux_amd64
  sudo mv cfssl_1.6.2_linux_amd64 /usr/local/bin/cfssl
  sudo mv cfssljson_1.6.2_linux_amd64 /usr/local/bin/cfssljson
SCRIPT

$install_kubectl = <<-'SCRIPT'
  curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
  sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
  /usr/local/bin/kubectl version --client --output=yaml
SCRIPT

Vagrant.configure("2") do |config|
  config.vm.network :private_network, type: "dhcp"
  config.vm.box = "bento/ubuntu-20.04"
  config.vm.synced_folder "~/develop", "/home/vagrant/develop"
  config.vm.provider "virtualbox" do |v|
    #v.gui = true
    v.memory = 6144
    # v.cpus = 2
  end

  config.vm.define "slave0" do |slave|
    slave.vm.network "private_network", ip: "10.0.0.4"
   # slave.vm.provision "install_php7", type: "shell", inline: $install_php7
   # slave.vm.provision "install_composer", type: "shell", inline: $install_composer

   # slave.vm.provision "install_mysqlserver_master_slave", type: "shell", inline: $install_mysqlserver_master_slave
   # slave.vm.provision "install_mysqlserver_slave", type: "shell", inline: $install_mysqlserver_slave
  end
  
  config.vm.define "slave1" do |slave|
    slave.vm.network "private_network", ip: "10.0.0.5" 
  #  slave.vm.provision "install_php7", type: "shell", inline: $install_php7
  #  slave.vm.provision "install_composer", type: "shell", inline: $install_composer
    
   # slave.vm.provision "install_mysqlserver_master_slave", type: "shell", inline: $install_mysqlserver_master_slave
   # slave.vm.provision "install_mysqlserver_slave", type: "shell", inline: $install_mysqlserver_slave
  end

  config.vm.define "master", primary: true do |master|
    
    master.vm.network "private_network", ip: "10.0.0.6"

    master.vm.provision "shell", inline: "apt-get update -y"

    master.vm.provision "install_ntp", type: "shell", inline: $install_ntp

    master.vm.provision "install_zip", type: "shell", inline: $install_zip

    master.vm.provision "install_ansible", type: "shell", inline: $install_ansible
    master.vm.provision "install_aws_cli", type: "shell", inline: $install_aws_cli
    master.vm.provision "install_tfswitch", type: "shell", inline: $install_tfswitch

#    master.vm.provision "install_ror_dependencies", type: "shell", path: "install_ror_dependencies.sh"
#    master.vm.provision "install_ror_rbenv", type: "shell", path: "install_ror_rbenv.sh", privileged: false
#    master.vm.provision "install_ror", type: "shell", path: "install_ror.sh", privileged: false

    master.vm.provision "install_mysqlserver", type: "shell", inline: $install_mysqlserver

    master.vm.provision "install_golang", type: "shell", path: "install_golang.sh"

    # master.vm.provision "install_pip", type: "shell", inline: $install_pip
    # master.vm.provision "install_pipenv", type: "shell", inline: $install_pipenv, privileged: false

    # master.vm.provision "install_php8", type: "shell", inline: $install_php8
   master.vm.provision "install_php7", type: "shell", inline: $install_php7
   master.vm.provision "install_composer", type: "shell", inline: $install_composer
   master.vm.provision "install_redis", type: "shell", inline: $install_redis
   master.vm.provision "install_nvm", type: "shell", inline: $install_nvm, privileged: false

    # config.vm.network "forwarded_port", guest: 1313, host: 1313
#    master.vm.network "forwarded_port", guest: 8000, host: 8000
    # master.vm.network "forwarded_port", guest: 3307, host: 3307    

 #   master.vm.provision "install_mysqlserver_master_slave", type: "shell", inline: $install_mysqlserver_master_slave
 #   master.vm.provision "install_mysqlserver_master", type: "shell", inline: $install_mysqlserver_master

   master.vm.provision "install_make", type: "shell", inline: $install_make

   # master.vm.provision "install_nodejs18", type: "shell", inline: $install_nodejs18
   # master.vm.provision "install_nodejs", type: "shell", inline: $install_nodejs
   
   master.vm.provision "install_kubectl", type: "shell", inline: $install_kubectl
   master.vm.provision "install_cfssl", type: "shell", inline: $install_cfssl
  end 
end
