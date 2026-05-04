#!/bin/bash

# Access the full path using ZED_FILE
full_path="$ZED_FILE"

# Extract filename with extension
filename_ext=$(basename "$full_path")

# Extract filename and extension
filename="${filename_ext%.*}"
extension="${filename_ext##*.}"

echo "[running $filename_ext]"

if [[ "$extension" == "cpp" ]]; then
    # c++
    g++ "$full_path" -o "$filename" && ./"$filename";
elif [[ "$extension" == "py" ]]; then
    # python
    python3 "$full_path";
elif [[ "$extension" == "ts" || "$extension" == "tsx" ]]; then
    esr "$full_path";  # Assuming you have ts-node installed
else
    echo "no"
fi
