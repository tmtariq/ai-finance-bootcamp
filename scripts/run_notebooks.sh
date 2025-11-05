#!/bin/bash

# This script runs all Jupyter notebooks in the notebooks directory

for notebook in notebooks/*.ipynb; do
    echo "Running $notebook..."
    jupyter nbconvert --to notebook --execute "$notebook" --output-dir=notebooks/runs
done

echo "All notebooks have been executed."