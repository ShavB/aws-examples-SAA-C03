#!/bin/bash

# Create a vpc

aws ec2 create-vpc --cidr-block "10.0.0.0/16" --region "eu-west-1"

# Create a IGW

read -p "Enter Internet-gate-way-ID: " IGW_ID
read -p "Enter ResourceType " RESOURCE
read -p "Enter tags: Key: " KEY
read -p "Enter Tags: Value: " VALUE
aws ec2 create-internet-gateway \
    --tag-specification ResourceType=$RESOURCE, Tags=[{KEY=$KEY,VALUE=$VALUE}]
 
# Attach an IGW

# Create subnets
# Associate a Subnet

# Create route-tables
# Attach it to IGW

