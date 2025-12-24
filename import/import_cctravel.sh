for INPUT in stmt_cctravel*
do
    echo $INPUT;
    docker exec -it firefly_iii_importer php artisan importer:import /import/import_travel_config.json /import/$INPUT
done
