#!/bin/bash

echo "list objects"

read -p "Max buckets count: " bucket_count

if [ "${#bucket_count}" -gt 0 ]; then
    aws s3api list-buckets \
    --max-buckets $bucket_count \
    --output table
else
    echo "Enter a number."
fi
