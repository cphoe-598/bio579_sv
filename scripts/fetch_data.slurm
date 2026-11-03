#!/usr/bin/env bash

cd /home/cphoebe/bio579

mkdir -p data
cd data

wget -i ./data_urls.txt
