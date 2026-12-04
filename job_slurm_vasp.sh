#!/bin/sh
# job name:

#SBATCH --job-name=FPd22ff

# write output and errors to files:
#SBATCH --output=test.out
#SBATCH --error=test.err

# requested wall clock time in HH:MM:SS:
#SBATCH --time=200:00:00

# requested memory per process in MB:
#SBATCH --mem-per-cpu=1900

# requested partition:
#SBATCH --partition=general1

# requested number of nodes and processes per node:         
#SBATCH --nodes=1
#SBATCH --tasks-per-node=40




module load comp/intel/2019.0.117 lib/mkl/2019.0.117 mpi/intel/2019.0.117


 WD=`pwd`
 cd $WD;



echo ' '
echo " Environment variables of the Job: "
echo "   HOSTNAME = "$HOSTNAME
echo "   LOGNAME  = "$LOGNAME
echo "   PWD      = "$PWD
echo "  "
echo "   SLURM_JOB_NAME  = "$SLURM_JOB_NAME
echo "   SLURM_JOBID     = "$SLURM_JOBID
echo "   SLURM_MEM_PER_CPU = "$SLURM_MEM_PER_CPU
echo "   SLURM_NNODES         = "$SLURM_NNODES
echo "   SLURM_TASKS_PER_NODE = "$SLURM_TASKS_PER_NODE
echo "   SLURM_NTASKS         = "$SLURM_NTASKS
echo "   SLURM_NPROCS         = "$SLURM_NPROCS
echo "   SLURMD_NODENAME = "$SLURMD_NODENAME
echo "   SLURM_NODELIST  = "$SLURM_NODELIST
echo "   SLURM_CPUS_ON_NODE = "$SLURM_CPUS_ON_NODE
echo ' '
echo " Job started on "`hostname`" on "`date`
echo " Present Working Directory: "`pwd`
echo ' '

for  f in 0.7 0.5 0.3 0.1 0.08 0.06 0.04 0.02 step{1..4} nonSOC SOC  ; do
 
 cp ${WD}/INCAR_$f  ${WD}/INCAR
 
 mpirun /scratch/nanostruct/jang/VASP/vasp_5.4.4_bulknc_intel2019.0.117
 
# cp ${WD}/test.out  ${WD}/testout_$f
# cp ${WD}/CONTCAR  ${WD}/CONTCAR_$f
 cp ${WD}/OUTCAR  ${WD}/outcar_$f
# cp $WD/CONTCAR   ${WD}/POSCAR
 cp $WD/OSZICAR   ${WD}/OSZICAR_$f
# ee=`grep EENTRO OUTCAR | tail -1 | awk '{ print ($1*-10000) }' `
#
# if [[ $ee < 1 ]];then
#       break
# fi
 
 done

echo " " 
echo " Job completed on "`date`
