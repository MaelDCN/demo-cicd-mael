# ---- Étage 1 : build (JDK + Maven, jeté à la fin) ----
FROM maven:3.9-eclipse-temurin-25 AS build
WORKDIR /app

# pom.xml seul d'abord : tant qu'il ne change pas, la couche des dépendances reste en cache
COPY pom.xml .
RUN mvn -B dependency:go-offline

# Le code source ensuite : une modif de src/ ne reconstruit qu'à partir d'ici
COPY src ./src
RUN mvn -B clean package -DskipTests

# ---- Étage 2 : image finale (JRE seul) ----
FROM eclipse-temurin:25-jre-noble
WORKDIR /app

# Le jar autonome (shadé), pas original-demo-cicd-*.jar
COPY --from=build /app/target/demo-cicd-*.jar app.jar

# Ne pas tourner en root
USER 1000:1000

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
