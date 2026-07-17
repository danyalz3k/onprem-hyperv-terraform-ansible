resource "hyperv_vhd" "danyal_vm_disk" {
  path = "C:\\VMs\\onprem-ubuntu\\onprem-ubuntu.vhdx"
  size = 21474836480 # 20GB
}

resource "hyperv_machine_instance" "danyal_vm" {
  name                             = "onprem-ubuntu-vm"
  generation                       = 2
  processor_count                  = 2
  memory_startup_bytes             = 2147483648 # 2GB
  automatic_critical_error_action  = "Pause"
  automatic_critical_error_action_timeout = 30
  automatic_start_action           = "StartIfRunning"
  automatic_start_delay            = 0
  automatic_stop_action            = "Save"
  checkpoint_type                  = "Production"
  guest_controlled_cache_types     = false
  high_memory_mapped_io_space      = 536870912
  lock_on_disconnect               = "Off"
  low_memory_mapped_io_space       = 134217728
  memory_maximum_bytes             = 2147483648
  memory_minimum_bytes             = 536870912
  static_memory                    = true
  smart_paging_file_path           = "C:/VMs/onprem-ubuntu"
  snapshot_file_location           = "C:/VMs/onprem-ubuntu"

  vm_firmware {
    enable_secure_boot = "Off"
    boot_order {
      boot_type = "dvddrive"
    }
    boot_order {
      boot_type = "harddiskdrive"
    }
  }

  hard_disk_drives {
    controller_type     = "Scsi"
    controller_number   = 0
    controller_location = 0
    path                 = hyperv_vhd.danyal_vm_disk.path
  }

  dvd_drives {
    controller_number   = 0
    controller_location = 1
    path                 = "C:\\ISOs\\ubuntu-22.04.5-live-server-amd64.iso"
  }

  network_adaptors {
    name        = "onprem-nic"
    switch_name = "ExternalSwitch"
  }

  lifecycle {
    ignore_changes = [hard_disk_drives]
  }
}