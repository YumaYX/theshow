# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure('2') do |config|
  config.vm.box = 'almalinux/9'

  config.vm.provider 'libvirt' do |vb|
    vb.video_type = "virtio"
    vb.memory = 2048
    vb.cpus = 4

    # DRBD用ディスク 10GB
    vb.storage :file, size: '10G', type: 'qcow2', bus: 'virtio'
  end

  config.vm.define "machine" do |machine|
    machine.vm.network :private_network, ip: "172.17.64.101"
  end

  config.vm.provision "shell", inline: <<-SHELL
    ip a | grep 172
    echo "hello"
  SHELL

end
