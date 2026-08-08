#!/bin/bash

input_file="raw_data/satelite_temperature_data.csv"
output_dir="analyzed_data"
country="Mauritius"

mkdir -p "$output_dir"

{
    head -1 "$input_file"
    tail -n +2 "$input_file" | sort -t',' -k3,3nr | head -10
} > "$output_dir/highest_temp.csv"

{
    head -1 "$input_file"
    grep "^${country}," "$input_file" | sort -t',' -k4,4nr
} > "$output_dir/humidity_data_${country}.csv"

echo "Analysis completed successfully."
echo "Created:"
echo "$output_dir/highest_temp.csv"
echo "$output_dir/humidity_data_${country}.csv"
