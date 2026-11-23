#!/bin/bash
#SBATCH --job-name=b12_newstars
#SBATCH --account=gbesla
#SBATCH --partition=standard
#SBATCH --nodes=1 --ntasks=1 --cpus-per-task=1 --mem=16G
#SBATCH --time=01:00:00
#SBATCH --output=%x-%j.out
# legacy-gadget, not env/activate.sh: same reason as calc_b12_orbits.sh
module purge && module load python/3.14/3.14.2
source ~/.venvs/legacy-gadget/bin/activate
R=/rental/gbesla/mig2020/rsgrps/gbeslastudents/LegacySims/Besla2012/LS_MW
for g in lmc smc; do
    python ~/lmcsmcmw/scripts/b12_newstars.py "$R/Fid1/snapshot_069" --model 1 --galaxy "$g" --overwrite
done