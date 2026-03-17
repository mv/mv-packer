#!/usr/bin/env bash
# vscode-modelines
# vim: set ft=bash:

usage() {
  echo
  echo "Usage: source $0"
  echo
  echo "This file must be 'sourced'"
  echo "  $ source $0"
  echo
  exit 1
}
[[ "${BASH_SOURCE[0]}" == "${0}" ]] && usage

echo
echo "== Sourcing: [_variables.sh]"
echo

export PKR_VAR_vpc_id="vpc-097a75348bcc3614a"       # sandbox-01:isolated-vpc
export PKR_VAR_subnet_id="subnet-04701c5fc0d0d48b3" # private-a
export PKR_VAR_sg_id="sg-0bff94c15dc6925d9"         # vpc:default/all-all

export PKR_VAR_iam_instance_profile="Packer-Instance-Profile"
