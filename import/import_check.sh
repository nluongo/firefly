for INPUT in stmt_check*
do
    echo $INPUT;
    docker exec -it firefly_iii_importer php artisan importer:import /import/import_check_config.json /import/$INPUT
done

