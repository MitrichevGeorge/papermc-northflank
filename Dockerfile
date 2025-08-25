FROM eclipse-temurin:17-jdk

WORKDIR /server

# Скачиваем PaperMC (можно менять версию и билд)
ADD https://api.papermc.io/v2/projects/paper/versions/1.21/builds/101/downloads/paper-1.21-101.jar /server/paper.jar

# Принимаем EULA
RUN echo "eula=true" > eula.txt

# Копируем настройки сервера
COPY server.properties /server/server.properties

EXPOSE 25565

CMD ["java", "-Xms512M", "-Xmx512M", "-jar", "paper.jar", "--nogui"]
