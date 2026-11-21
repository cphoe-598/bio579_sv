#!/usr/bin/env bash

#SBATCH -N 4             # nodes
#SBATCH -n 4             # tasks
#SBATCH -c 16            # cores per task
#SBATCH --mem=8GB      # memory
#SBATCH -t 0-00:15:00    # time
#SBATCH -p htc           # partition
#SBATCH -q class        # QOS
#SBATCH -A class_bio579fall2026
#SBATCH -o slurm_out/slurm.%j.out
#SBATCH -e slurm_out/slurm.%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=cphoebe@asu.edu
#SBATCH --export=NONE

# ----------------------------------------------------------------------------
# SETUP

set -euxo pipefail

cd /home/cphoebe/bio579_sv \
	&& mkdir data \
	&& cd data

module load aria2-1.36.0-gcc-12.1.0


# ----------------------------------------------------------------------------
# DOWNLOAD FILE LIST

aria2 \
	-d ./ \
	-x 16 \
	-j 16 \
	-i ./data_urls.txt

# wget -i ./data_urls.txt
