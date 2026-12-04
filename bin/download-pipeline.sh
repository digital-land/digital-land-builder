#!/bin/sh

github="https://raw.githubusercontent.com/digital-land/"

csvcut -c collection specification/collection.csv | tail -n +2 |
while read collection
do
    # top-level config, not per collection
    path=var/pipeline/dataset-config.csv
    if [ ! -f $path ] ; then
        mkdir -p var/pipeline
        set -x
        wget -q -O $path "$github/config/main/pipeline/dataset-config.csv"
        set +x
    fi
    for file in column.csv combine.csv concat.csv convert.csv default.csv default-value.csv patch.csv plugins.py skip.csv transform.csv filter.csv lookup.csv
    do
        dir=var/pipeline/$collection
        path=var/pipeline/$collection/$file
        if [ ! -f $path ] ; then
            mkdir -p $dir
            set -x
            wget -q -O $path "$github/config/main/pipeline/$collection/$file"
            set +x
        fi
    done
done

