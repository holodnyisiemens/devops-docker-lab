FROM nginx:1.27

# копируем конфигурацию nginx
COPY conf/nginx-default.conf /etc/nginx/conf.d/default.conf

# копируем HTML файлы
COPY html/ /usr/share/nginx/html/

# открываем порт
EXPOSE 80

# запускаем nginx
CMD ["nginx", "-g", "daemon off;"]
