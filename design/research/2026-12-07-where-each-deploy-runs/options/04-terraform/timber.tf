# Example of options 4 and 5, Terraform and HCP Terraform: the lines a root
# module adds so timber can read what runs, in infra/network/timber.tf of the
# repository that holds the module.
#
# timber passes the version it applies as timber_version. The output keeps it
# in the state, so "runs" is read back from the state after the apply.

variable "timber_version" { type = string }

output "timber_version" { value = var.timber_version }
