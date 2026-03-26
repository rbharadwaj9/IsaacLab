#!/usr/bin/env bash

# in the case you need to load specific modules on the cluster, add them here
# e.g., `module load eth_proxy`

# create job script with compute demands
# Seems like we get RTX 5080 as the default GPU
### MODIFY HERE FOR YOUR JOB ###
cat <<EOT > job.sh
#!/bin/bash

#SBATCH -n 1
#SBATCH --account=3dv
#SBATCH --time=00:05:00
#SBATCH --gpus=1
#SBATCH --mem-per-cpu=4048
#SBATCH --mail-type=END
#SBATCH --mail-user=name@mail
#SBATCH --job-name="training-$(date +"%Y-%m-%dT%H:%M")"
#SBATCH --output=slurm.out

. /etc/profile.d/modules.sh
module add cuda/13.0

# Pass the container profile first to run_singularity.sh, then all arguments intended for the executed script
bash "$1/IsaacLab/docker/cluster/run_singularity.sh" "$1" "$2" "${@:3}"
EOT

sbatch < job.sh
rm job.sh
