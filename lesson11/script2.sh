#!/bin/bash
########################################################################
#
# Рефакторинг скриптов из задания № 9
#
########################################################################s
set -e
WORK_PATH=~/myfolder
#
FILE_COUNT=$(find $WORK_PATH -type f | wc -l)
echo "Count of created files: $FILE_COUNT"
#• Исправляет права второго файла с 777 на 664
find $WORK_PATH -perm 777 -exec chmod 644 {} \;
## • Определяет пустые файлы и удаляет их - сделаем это с помощью find
find ${WORK_PATH} -type f -empty -exec rm -f {} \;
#
# В оставшихся файлах -- Удаляет все строки кроме первой в остальных файлах
find $WORK_PATH -type f -exec sed -i '1!d' {} \;
exit 0