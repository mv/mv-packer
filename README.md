# mv-packer
My Packer sandbox

## Steps

To build a specific machine image:

```
cd machines/amzn-ssh-test.al2023
make          # help
make build    # do it
```

A new EC2 machine requires a target `VPC` and `Subnet ID` and `Security Group`.

After those are defined, create a specific `_varibles.sh` script with the values of your available build environment:

```
cd machines/amzn-ssh-test.al2023/
cp ./variables.sh.sample  ./_variables.sh
vim ./_variable.sh        # edit and set vpc, subnet and sg IDs
```


## Pre-requisites

In AWS a reference `Security Group` and `EC2 Instance Profile` may be required. To build those pre-requisites:

```
bin/ec2-security-group-create.sha  <vpc_id>
bin/iam-packer-instance-profile.sh -y
```

## Helpers

When using AWS SSM, the following helpers can be useful:

```
bin/ssm-start-session.sh <instance-name>
bin/ssm-port-forward.sh  <instance-name>
```
