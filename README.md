## Requirements

- `multipass` (`brew install --cask multipass`)
- `ansible` (`brew install ansible`)

## Getting started

### Provisioning

You can provision 3 Ubuntu VMs and an SSH keypair by running `make provision`. Currently we're using `multipass` to provision the 3 VMs.
`multipass` already supports SSHing out of the box with its CLI, however, we're configuring the VM using `ansible` and `ansible` requires SSH access.
