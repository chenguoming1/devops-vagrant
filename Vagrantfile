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
  apt-get install php8.1 php8.1-gd php8.1-mbstring php8.1-xml php8.1-mysql php8.1-curl php8.1-fpm php8.1-gmp php8.1-zip  php8.1-pgsql php8.1-mongo php8.1-imagick php8.1-bcmath  -y
SCRIPT

$install_php82 = <<-'SCRIPT'
  apt-get install software-properties-common -y
  add-apt-repository ppa:ondrej/php -y
  apt-get update -y
  apt-get install php8.2 php8.2-gd php8.2-mbstring php8.2-xml php8.2-mysql php8.2-curl php8.2-fpm php8.2-gmp php8.2-zip  php8.2-pgsql php8.2-mongo php8.2-imagick php8.2-bcmath -y
SCRIPT

$install_php84 = <<-'SCRIPT'
  apt-get install software-properties-common -y
  add-apt-repository ppa:ondrej/php -y
  apt-get update -y
  apt-get install php8.4 php8.4-gd php8.4-mbstring php8.4-xml php8.4-mysql php8.4-curl php8.4-fpm php8.4-gmp php8.4-zip  php8.4-pgsql php8.4-mongo php8.4-imagick php8.4-bcmath -y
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

$install_roadrunner = <<-'SCRIPT'

  wget https://github.com/roadrunner-server/roadrunner/releases/download/v2023.X.X/roadrunner-2023.X.X-linux-amd64.deb
  sudo dpkg -i roadrunner-2023.X.X-linux-amd64.deb

SCRIPT

$install_cmake = <<-'SCRIPT'
#https://apt.kitware.com/
sudo apt-get update
sudo apt-get install ca-certificates gpg wget

wget -O - https://apt.kitware.com/keys/kitware-archive-latest.asc 2>/dev/null | gpg --dearmor - | sudo tee /usr/share/keyrings/kitware-archive-keyring.gpg >/dev/null

sudo rm /usr/share/keyrings/kitware-archive-keyring.gpg
sudo apt-get install kitware-archive-keyring

echo 'deb [signed-by=/usr/share/keyrings/kitware-archive-keyring.gpg] https://apt.kitware.com/ubuntu/ focal main' | sudo tee /etc/apt/sources.list.d/kitware.list >/dev/null
sudo apt-get update

sudo apt-get --fix-broken install cmake
SCRIPT

$install_stlink_tool = <<-'SCRIPT'

  wget https://github.com/stlink-org/stlink/releases/download/v1.7.0/stlink_1.7.0-1_amd64.deb
  
  sudo dpkg -i stlink_1.7.0-1_amd64.deb

SCRIPT

$install_stlink_tool_1_6_1 = <<-'SCRIPT'

  wget https://github.com/stlink-org/stlink/releases/download/v1.6.1/stlink-1.6.1-1_amd64.deb
  
  sudo dpkg -i stlink-1.6.1-1_amd64.deb

SCRIPT

$install_php_grpc = <<-'SCRIPT'
  sudo apt-get install autoconf zlib1g-dev php8.1-dev php8.1-pear -y
SCRIPT

$install_sops = <<-'SCRIPT'
  # Download the binary
  curl -LO https://github.com/getsops/sops/releases/download/v3.8.1/sops-v3.8.1.linux.amd64

  # Move the binary in to your PATH
  mv sops-v3.8.1.linux.amd64 /usr/local/bin/sops

  # Make the binary executable
  chmod +x /usr/local/bin/sops
SCRIPT

Vagrant.configure("2") do |config|
  # config.vm.network :private_network, type: "dhcp"#, virtualbox__intnet: true#, nic_type: "hostonly"
  config.vm.box = "bento/ubuntu-20.04"
  config.vm.synced_folder "~/develop", "/home/vagrant/develop"

  config.vm.provider "virtualbox" do |v|

    # v.customize ["modifyvm", :id, "--nic1", "hostonlynet", "--host-only-net2=HostOnly"]
    #v.gui = true
    v.memory = 5120
    # v.cpus = 4
    # v.customize ["modifyvm", :id, "--usb", "on"]
    # v.customize ["modifyvm", :id, "--usbehci", "on"]
    # v.customize ["modifyvm", :id, "--usbxhci", "on"]
    # UUID:               e833bdb7-6751-4f54-af20-207a787e5779
    # VendorId:           0x0483 (0483)
    # ProductId:          0x3744 (3744)
    # Revision:           1.0 (0100)
    # Port:               1
    # USB version/speed:  0/Full
    # Manufacturer:       STMicroelectronics
    # Product:            STM32 STLink
    # SerialNumber:       0ÿn4F91 "W
    # Address:            p=0x3744;v=0x0483;s=0x0000ba068e4b3a2a;l=0x14410000
    # Current State:      Busy
    
    # v.customize ['usbfilter', 'add', '0', '--target', :id, '--name', 'STMicroelectronics STM32 STLink [0100]', '--action', 'hold', '--active', 'yes', '--vendorid', '0483', '--productid', '3744']
  end

  # config.vm.define "slave0" do |slave|
  #   slave.vm.network "private_network", ip: "10.0.0.4"
  #  # slave.vm.provision "install_php7", type: "shell", inline: $install_php7
  #  # slave.vm.provision "install_composer", type: "shell", inline: $install_composer

  #  # slave.vm.provision "install_mysqlserver_master_slave", type: "shell", inline: $install_mysqlserver_master_slave
  #  # slave.vm.provision "install_mysqlserver_slave", type: "shell", inline: $install_mysqlserver_slave
  # end
  
  # config.vm.define "slave1" do |slave|
  #   slave.vm.network "private_network", ip: "10.0.0.5" 
  # #  slave.vm.provision "install_php7", type: "shell", inline: $install_php7
  # #  slave.vm.provision "install_composer", type: "shell", inline: $install_composer
    
  #  # slave.vm.provision "install_mysqlserver_master_slave", type: "shell", inline: $install_mysqlserver_master_slave
  #  # slave.vm.provision "install_mysqlserver_slave", type: "shell", inline: $install_mysqlserver_slave
  # end



  config.vm.define "master", primary: true do |master|
    
    # master.vm.network "private_network", ip: "10.0.0.6"

    master.vm.provision "shell", inline: "apt-get update -y"

    master.vm.provision "install_ntp", type: "shell", inline: $install_ntp

    master.vm.provision "install_zip", type: "shell", inline: $install_zip

    master.vm.provision "install_ansible", type: "shell", inline: $install_ansible
    master.vm.provision "install_aws_cli", type: "shell", inline: $install_aws_cli
    master.vm.provision "install_tfswitch", type: "shell", inline: $install_tfswitch

    master.vm.provision "install_ror_dependencies", type: "shell", path: "install_ror_dependencies.sh"
   master.vm.provision "install_ror_rbenv", type: "shell", path: "install_ror_rbenv.sh", privileged: false
#    master.vm.provision "install_ror", type: "shell", path: "install_ror.sh", privileged: false

    master.vm.provision "install_mysqlserver", type: "shell", inline: $install_mysqlserver

    master.vm.provision "install_golang", type: "shell", path: "install_golang.sh"

    # master.vm.provision "install_pip", type: "shell", inline: $install_pip
    # master.vm.provision "install_pipenv", type: "shell", inline: $install_pipenv, privileged: false

    master.vm.provision "install_php8", type: "shell", inline: $install_php8
    master.vm.provision "install_php82", type: "shell", inline: $install_php82
    master.vm.provision "install_php84", type: "shell", inline: $install_php84
    
   master.vm.provision "install_php7", type: "shell", inline: $install_php7
   master.vm.provision "install_composer", type: "shell", inline: $install_composer
   master.vm.provision "install_redis", type: "shell", inline: $install_redis
  #  master.vm.provision "install_nvm", type: "shell", inline: $install_nvm, privileged: false

    config.vm.network "forwarded_port", guest: 5432, host: 5432
   master.vm.network "forwarded_port", guest: 8000, host: 8000
   master.vm.network "forwarded_port", guest: 8080, host: 8080
   master.vm.network "forwarded_port", guest: 7233, host: 7233
   master.vm.network "forwarded_port", guest: 8233, host: 8233
   master.vm.network "forwarded_port", guest: 6001, host: 6001
  #  master.vm.network "forwarded_port", guest: 3306, host: 3306    
   master.vm.network "forwarded_port", guest: 36931, host: 36931
    master.vm.network "forwarded_port", guest: 3306, host: 3307  
        master.vm.network "forwarded_port", guest: 5173, host: 5173    

 #   master.vm.provision "install_mysqlserver_master_slave", type: "shell", inline: $install_mysqlserver_master_slave
 #   master.vm.provision "install_mysqlserver_master", type: "shell", inline: $install_mysqlserver_master

   master.vm.provision "install_make", type: "shell", inline: $install_make

   # master.vm.provision "install_nodejs18", type: "shell", inline: $install_nodejs18
   # master.vm.provision "install_nodejs", type: "shell", inline: $install_nodejs
   
   master.vm.provision "install_kubectl", type: "shell", inline: $install_kubectl
   master.vm.provision "install_cfssl", type: "shell", inline: $install_cfssl
   master.vm.provision "install_psql", type: "shell", inline: $install_psql

   master.vm.provision "install_roadrunner", type: "shell", inline: $install_roadrunner
   master.vm.provision "install_php_grpc", type: "shell", inline: $install_php_grpc

   master.vm.provision "install_stlink_tool", type: "shell", inline: $install_stlink_tool

   master.vm.provision "install_cmake", type: "shell", inline: $install_cmake

    master.vm.provision "install_stlink_tool_1_6_1", type: "shell", inline: $install_stlink_tool_1_6_1

    master.vm.provision "install_sops", type: "shell", inline: $install_sops
  end 
end


#https://aws.amazon.com/blogs/mt/get-notified-specific-lambda-function-error-patterns-using-cloudwatch/