for INPUT in stmt_cccash*
do
    echo $INPUT;
    docker exec -it firefly_iii_importer php artisan importer:import /import/import_cash_config.json /import/$INPUT
done

