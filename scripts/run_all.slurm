#!/usr/bin/env bash

#SBATCH -N 4             # nodes
#SBATCH -n 4             # tasks
#SBATCH -c 16            # cores per task
#SBATCH --mem=128GB      # memory
#SBATCH -t 0-00:30:00    # time
#SBATCH -p htc           # partition
#SBATCH -q public        # QOS
#SBATCH -A grp_pjiang18
#SBATCH -o slurm_out/slurm.%j.out
#SBATCH -e slurm_out/slurm.%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=cphoebe@asu.edu
#SBATCH --export=NONE

# ----------------------------------------------------------------------------
# SETUP

module load r-4.6.1-gcc-12.1.0

# cd /home/cphoebe/bio579_sv

Rscript ./import_and_trim.R
