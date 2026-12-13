#!/bin/bash
########################################################################
#
# Рефакторинг скриптов из задания № 9
##
########################################################################
set -e

WORK_PATH=~/myfolder
#
#Не возвращает ошибку при наличии директории
mkdir -p ${WORK_PATH}

openssl rand 20 > ${WORK_PATH}/random.string.20.txt

# Создание файла с двумя строками: 1) приветствие, 2) текущее время и дата
echo "Hello World!!!" > ${WORK_PATH}/hellow.txt
echo "$(date +%F-%H%M%S)" >> ${WORK_PATH}/hellow.txt
# 2 - пустой файл с правами 777
# Сокращен код 
EMPF=${WORK_PATH}/empty_file_$(date +%F-%H%M%S).txt
touch "$EMPF" && chmod 777 "$EMPF" 
# Создаем файл с одной строкой длиной в 20 случайных символов и закодироум из в base64 
openssl rand -base64 20 > ${WORK_PATH}/random.string.20.txt
# 4-5 пустые файлы
touch "$EMPF".4.txt
touch "$EMPF".5.txt
exit 0