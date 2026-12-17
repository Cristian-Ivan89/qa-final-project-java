# Imagine de baza cu Maven si Java 17
FROM maven:3.8.4-openjdk-17

# Directorul de lucru din container
WORKDIR /app

# Copiem intai pom.xml si descarcam dependintele (se pastreaza in cache)
COPY pom.xml .
RUN mvn -B dependency:go-offline

# Copiem restul proiectului
COPY src ./src
COPY config ./config
COPY data ./data

# Comanda rulata la pornirea containerului
CMD ["mvn", "-B", "test"]