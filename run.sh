#!/bin/bash

# Define the list of datasets
# Note: Ensure you have downloaded the data or that the script can auto-download it (ImageNet usually requires manual download).
datasets=("MNIST" "FashionMNIST" "SVHN" "CIFAR10" "CIFAR100" "ImageNet")


for dataset in "${datasets[@]}"
do
    echo "Processing dataset: $dataset"
    
    # Special handling for ImageNet to prevent OOM (Out Of Memory)
    # Run the python script and save output to a log file
    # We use '2>&1 | tee' to see output on screen AND save it to file
    python main_DM.py \
        --dataset "$dataset" \
        --Iteration 3000

    
    echo "--------------------------------------------------"
done

echo "All experiments completed."