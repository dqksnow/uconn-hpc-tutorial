#!/bin/bash
# Submit the array, then the aggregation step, which waits until every
# array task has finished successfully.
# Run from the repo folder:  bash jobs/submit_all.sh

set -euo pipefail
mkdir -p logs results

array_id=$(sbatch --parsable jobs/02_array.sh)
echo "Submitted array job $array_id"

agg_id=$(sbatch --parsable --dependency=afterok:"$array_id" \
  jobs/03_aggregate.sh)
echo "Submitted aggregate job $agg_id (runs after $array_id)"
