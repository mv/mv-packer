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

export PKR_VAR_vpc_id="vpc-0fe0133498a2e08c3"       # sandbox-01:project-vpc
export PKR_VAR_subnet_id="subnet-00f6108c88157bdc4" # public-a
export PKR_VAR_sg_id="sg-091db6eb112635ce3"         # ec2-packer
#xport PKR_VAR_sg_id="sg-04295e7fdf14d1f38"         # vpc:default/all-all
