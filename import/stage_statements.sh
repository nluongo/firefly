cp ~/bank_statements/stmt_* .

for INPUT in stmt_check_*;
do
    while [[ `head -n 1 $INPUT` != Date* && `head -n 1 $INPUT` != [0-9]* && -n `head -n 1 $INPUT` ]]; do
        sed -i "1d" $INPUT;
    done
    sed -i '/Beginning balance as of/d' $INPUT;
done

for INPUT in stmt_save_*;
do
    while [[ `head -n 1 $INPUT` != Date* && `head -n 1 $INPUT` != [0-9]* && -n `head -n 1 $INPUT` ]]; do
        sed -i "1d" $INPUT;
    done
    sed -i '/Beginning balance as of/d' $INPUT;
done
