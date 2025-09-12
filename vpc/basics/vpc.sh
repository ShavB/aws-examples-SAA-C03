#!/bin/bash

# Create a vpc

echo "create a VPC!!!!"

read -p "Enter CIDR-BLOCK: " CIDR_BLOCK
read -p "Enter REGION: " REGION
read -p "Enter RESOURCE: " RESOURCE
read -p "Enter KEY: " KEY
read -p "Enter VALUE: " VALUE

aws ec2 create-vpc \
    --cidr-block $CIDR_BLOCK \
    --region $REGION \
    --tag-specifications "ResourceType=$RESOURCE,Tags=[{Key=$KEY,Value=$VALUE}]"

# Create a IGW

Echo "Create internet gateway!!!"
read -p "Enter ResourceType " RESOURCE
read -p "Enter tags: Key: " KEY
read -p "Enter Tags: Value: " VALUE

aws ec2 create-internet-gateway \
    --tag-specification "ResourceType=$RESOURCE,Tags=[{Key=$KEY,Value=$VALUE}]"
 
# Attach an IGW

echo "Attach Internet gateway!!!"

echo "list of vpc's available!"
aws ec2 describe-vpcs \
    --output table

read -p "Enter Internet gateway ID: " IGW_ID
read -p "Enter VPC ID: " VPC_ID

aws ec2 attach-internet-gateway \
    --internet-gateway-id $IGW_ID \
    --vpc-id $VPC_ID

# Create subnets
echo "Create subnet"
read -p "Enter number of subnets you want to create: " NUM_OF_SUBNETS
read -p "Enter VPC ID: " VPC_ID
read -p "Enter CIDR BLOCK: " CIDR_BLOCK
read -p "Enter AVAILABILITY_ZONE: " AVAILABILITY_ZONE
read -p "Enter Resource: " RESOURCE
read -p "Enter KEY: " KEY
read -p "Enter VALUE: " VALUE


for((i=0; i<=NUM_OF_SUBNETS; i++)); do
    aws ec2 create-subnet \
    --vpc-id $VPC_ID \
    --cidr-block $CIDR_BLOCK \
    --availability-zone $AVAILABILITY_ZONE \
    --tag-specifications "ResourceType=$RESOURCE,Tags[{Key="$KEY",Value="$VALUE"}]"
done    


# Associate a Subnet (route table)
echo "associate subnets in route table"

aws ec2 associate-route-table \
    --route-table-id $ROUTE_TABLE_ID \
    --subnet-id $SUBNET_ID

# Launch a ec2 instance in public subnet

