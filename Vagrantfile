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

$install_mysqlserver = <<-'SCRIPT'
  apt-get update -y
  apt-get install mysql-server -y
SCRIPT

$install_vuejs = <<-'SCRIPT'
  apt update -y
  apt install nodejs npm -y
  npm install vue@next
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
  apt-get install -y php7.2 php7.2-gd php7.2-mbstring php7.2-xml php7.2-mysql php-zip -y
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

Vagrant.configure("2") do |config|
  config.vm.network :private_network, type: "dhcp"
  config.vm.box = "bento/ubuntu-20.04"
  config.vm.synced_folder "/Users/aungbonaing/develop", "/home/vagrant/develop"
  config.vm.provider "virtualbox" do |v|
    v.memory = 4096
    # v.cpus = 2
  end
  
  config.vm.define "ipfs" do |ipfs|
	ipfs.vm.network "private_network", ip: "10.0.0.5" 
 
  end

  config.vm.define "master", primary: true do |master|
    master.vm.network "private_network", ip: "10.0.0.6"

    master.vm.provision "shell", inline: "apt-get update -y"
    master.vm.provision "install_aws_cli", type: "shell", inline: $install_aws_cli
    master.vm.provision "install_ansible", type: "shell", inline: $install_ansible
    master.vm.provision "install_tfswitch", type: "shell", inline: $install_tfswitch
    master.vm.provision "install_ror_dependencies", type: "shell", path: "install_ror_dependencies.sh"
    master.vm.provision "install_ror_rbenv", type: "shell", path: "install_ror_rbenv.sh", privileged: false
    master.vm.provision "install_ror", type: "shell", path: "install_ror.sh", privileged: false

    master.vm.provision "install_mysqlserver", type: "shell", inline: $install_mysqlserver

    master.vm.provision "install_golang", type: "shell", path: "install_golang.sh"

    master.vm.provision "install_ntp", type: "shell", inline: $install_ntp

    master.vm.provision "install_pip", type: "shell", inline: $install_pip

    master.vm.provision "install_pipenv", type: "shell", inline: $install_pipenv, privileged: false

    master.vm.provision "install_zip", type: "shell", inline: $install_zip

    master.vm.provision "install_php8", type: "shell", inline: $install_php8
    master.vm.provision "install_php7", type: "shell", inline: $install_php7
    master.vm.provision "install_composer", type: "shell", inline: $install_composer
    master.vm.provision "install_redis", type: "shell", inline: $install_redis
    master.vm.provision "install_nvm", type: "shell", inline: $install_nvm, privileged: false

    # config.vm.network "forwarded_port", guest: 1313, host: 1313
    config.vm.network "forwarded_port", guest: 8000, host: 8000
  end 
end

