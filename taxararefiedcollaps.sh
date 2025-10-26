#!/bin/bash

# Create output directory
mkdir -p collapsed_tables

# Collapse and export at multiple levels
for level in 2 3 4 5 6 7; do
  echo "Processing level $level"

  # Collapse table
  qiime taxa collapse \
    --i-table rarefied_table.qza \
    --i-taxonomy taxonomy.qza \
    --p-level $level \
    --o-collapsed-table collapsed_rarefiedtables/table-level-${level}.qza

  # Export to BIOM
  qiime tools export \
    --input-path collapsed_tables/table-level-${level}.qza \
    --output-path collapsed_tables/level-${level}

  # Convert BIOM to TSV (optional)
  biom convert \
    -i collapsed_tables/level-${level}/feature-table.biom \
    -o collapsed_tables/level-${level}/feature-table.tsv \
    --to-tsv
done
