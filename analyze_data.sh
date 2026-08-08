#!/usr/bin/env bash

input_file="raw_data/satelite_temperature_data.csv"
output_dir="analyzed_data"
country="Mauritius"

if [ ! -f "$input_file" ]; then
    echo "Error: input file not found."
    exit 1
fi

mkdir -p "$output_dir"
