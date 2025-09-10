#!/bin/bash

echo "Create bucket uing CLoud Formation"

read -p "Enter stack name: " stackName
read -p "Enter file name from current dir: " fileName
if [ "${#stackName} -gt 0" ]; then
    aws cloudformation deploy \
    --template-file $fileName \
    --stack-name $stackName
fi
