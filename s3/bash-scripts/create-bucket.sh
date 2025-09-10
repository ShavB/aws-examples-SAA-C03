#!/bin/bash

# Create bucket in S3

echo "Steps to create a bucket in S3"

read -p "Bucket name: " bucketName
read -p "Enter region: " regionName

if [ "${#bucketName}" -gt 0 ]; then 
    aws s3api create-bucket \
    --bucket $bucketName \
    --region $regionName \
    --output text
   
else
    echo "Please enter correct bucket name."
fi
