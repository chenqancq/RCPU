#!/bin/bash
# RCPU Batch Replace Script
# Run this script in the rcpu_source directory to replace all rcpu references with RCPU

echo "Starting batch replacement of rcpu -> RCPU..."

# Replace in source files
find . -type f \( -name "*.cpp" -o -name "*.h" -o -name "*.rc" -o -name "*.txt" -o -name "*.md" -o -name "*.py" -o -name "*.sh" -o -name "*.am" -o -name "*.ac" \) -exec sed -i \
    -e 's/rcpu/rcpu/g' \
    -e 's/rcpu/RCPU/g' \
    -e 's/rcpu/Rcpu/g' \
    {} \;

# Replace in config files
find . -type f \( -name "*.mk" -o -name "Makefile*" -o -name "*.in" -o -name "*.yml" -o -name "*.yaml" \) -exec sed -i \
    -e 's/rcpu/rcpu/g' \
    -e 's/rcpu/RCPU/g' \
    -e 's/rcpu/Rcpu/g' \
    {} \;

# Replace in JSON files
find . -type f -name "*.json" -exec sed -i \
    -e 's/rcpu/rcpu/g' \
    -e 's/rcpu/RCPU/g' \
    {} \;

# Rename directories containing rcpu
find . -type d -name "*rcpu*" | while read dir; do
    newdir=$(echo "$dir" | sed 's/rcpu/rcpu/g')
    if [ "$dir" != "$newdir" ]; then
        mv "$dir" "$newdir"
        echo "Renamed directory: $dir -> $newdir"
    fi
done

# Rename files containing rcpu in name
find . -type f -name "*rcpu*" | while read file; do
    newfile=$(echo "$file" | sed 's/rcpu/rcpu/g')
    if [ "$file" != "$newfile" ]; then
        mv "$file" "$newfile"
        echo "Renamed file: $file -> $newfile"
    fi
done

echo "Batch replacement complete!"
echo "Please review changes with: git diff"
echo "Then commit with: git add -A && git commit -m 'Replace rcpu with RCPU' && git push"
