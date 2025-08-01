

#!/bin/bash
# このスクリプトは /var/www/iyo-shimizuya.com/l12_2025ehime ディレクトリの所有権とパーミッションを設定します
# root権限で実行してください

 # 開発環境用: 所有者をwww-data:www-dataに、パーミッションを777（フルアクセス）に設定
chown -R www-data:www-data /var/www/iyo-shimizuya.com/l12_2025ehime
find /var/www/iyo-shimizuya.com/l12_2025ehime -type d -exec chmod 777 {} \;
find /var/www/iyo-shimizuya.com/l12_2025ehime -type f -exec chmod 777 {} \;

# Laravelのストレージ公開と、storage・public/storage配下のパーミッション・所有権を正しく設定します。


# php artisan storage:link

chown -R www-data:www-data storage public/storage
find storage -type d -exec chmod 777 {} \;
find storage -type f -exec chmod 777 {} \;
find public/storage -type d -exec chmod 777 {} \;
find public/storage -type f -exec chmod 777 {} \;



echo "[DEV] Permissions and ownership have been set for /var/www/iyo-shimizuya.com/l12_2025ehime (full access for www-data)"
