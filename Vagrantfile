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



Vagrant.configure("2") do |config|
  config.vm.network :private_network, type: "dhcp"
  config.vm.box = "bento/ubuntu-20.04"
  config.vm.synced_folder "/Users/aungbonaing/develop", "/home/vagrant/develop"

  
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
  end 
end

