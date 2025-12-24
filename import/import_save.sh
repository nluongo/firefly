for INPUT in stmt_save*
do
    echo $INPUT;
    docker exec -it firefly_iii_importer php artisan importer:import /import/import_save_config.json /import/$INPUT
done

