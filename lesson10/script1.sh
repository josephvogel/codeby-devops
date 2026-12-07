#!/bin/bash
set -e
WORK_PATH=~/myfolder
#
[[ -d ${WORK_PATH} ]] || mkdir -p ${WORK_PATH}

openssl rand 20 > ${WORK_PATH}/random.string.20.txt

# 1 - имеет две строки: 1) приветствие, 2) текущее время и дата
echo "Hello World!!!" > ${WORK_PATH}/hellow.txt
echo $(date +%F-%H%M%S) >> ${WORK_PATH}/hellow.txt
# 2 - пустой файл с правами 777
EMPTY_FILE_NAME=empty_file_$(date +%F-%H%M%S).txt
touch ${WORK_PATH}/$EMPTY_FILE_NAME && chmod 777 ${WORK_PATH}/$EMPTY_FILE_NAME 
# 3 - одна строка длиной в 20 случайных символов
openssl rand 20 > ${WORK_PATH}/random.string.20.txt
# 4-5 пустые файлы
touch ${WORK_PATH}/$EMPTY_FILE_NAME.4.txt
touch ${WORK_PATH}/$EMPTY_FILE_NAME.5.txt
