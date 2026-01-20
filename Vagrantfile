ENV['VAGRANT_DEFAULT_PROVIDER'] = 'virtualbox'

Vagrant.configure("2") do |config|
  config.vbguest.auto_update = false
  config.vbguest.no_remote = true

  # Konfigurasi untuk instance pertama
  config.vm.define :instance1 do |instance1|
    instance1.vm.box = "almalinux/9"
    instance1.vm.hostname = "almalinux"
    instance1.vm.disk :disk, size: "50GB", primary: true
    instance1.vm.synced_folder '.', '/vagrant', disabled: true
    instance1.vm.network "private_network", ip: "192.168.56.10"
    instance1.vbguest.installer_options = { allow_kernel_upgrade: true }
    
    instance1.vm.provider :virtualbox do |vb|
      vb.customize ["modifyvm", :id, "--memory", "4096"]
      vb.customize ["modifyvm", :id, "--cpus", "1"]
    end	
  end

  config.vm.define :instance2 do |instance2|
    instance2.vm.box = "phz/noble64"
    instance2.vm.hostname = "ubuntu"
    instance2.vm.disk :disk, size: "50GB", primary: true
    instance2.vm.synced_folder '.', '/vagrant', disabled: true
    instance2.vm.network "private_network", ip: "192.168.56.11"
    instance2.vbguest.installer_options = { allow_kernel_upgrade: true }
    
    instance2.vm.provider :virtualbox do |vb|
        vb.customize ["modifyvm", :id, "--memory", "4096"]
        vb.customize ["modifyvm", :id, "--cpus", "1"]
    end	
  end

  config.vm.define :worker1 do |instance1|
    instance1.vm.box = "almalinux/9"
    instance1.vm.hostname = "worker-01"
    instance1.vm.disk :disk, size: "50GB", primary: true
    instance1.vm.synced_folder '.', '/vagrant', disabled: true
    instance1.vm.network "private_network", ip: "192.168.56.12"
    instance1.vbguest.installer_options = { allow_kernel_upgrade: true }
    
    instance1.vm.provider :virtualbox do |vb|
      vb.customize ["modifyvm", :id, "--memory", "1024"]
      vb.customize ["modifyvm", :id, "--cpus", "1"]
    end	
  end
end
