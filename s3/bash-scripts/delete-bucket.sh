#!/bin/bash

echo "Delete a bucket!!!"

echo "Select the bucket you want to delete."
aws s3api list-buckets

read -p "Enter bucket name: " bucketName

if [ "${#bucketName}" -gt 0 ]; then
    aws s3api delete-bucket \
    --bucket $bucketName
else
    echo "Please enter correct bucket name."
fi
