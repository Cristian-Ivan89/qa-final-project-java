# qa-final-project-java





## Configurare (config/app.yaml)

Fișierul `config/app.yaml` conține setările aplicației testate:

- `env`: mediul în care rulează testele
- `service.baseUrl`: `https://apps.qualiadept.eu/hapifyme`
- `timeouts`: valorile de timeout folosite de teste

## Test API 

Fișierul `src/test/java/com/yourname/tests/ApiTest.txt` descrie în pseudocod
logica testului API, deoarece încă nu avem cod de test Java:

1. Trimite un request GET la `https://jsonplaceholder.typicode.com/todos/1`.
2. Verifică faptul că statusul răspunsului este 200.
3. Verifică faptul că răspunsul conține câmpul `title`.

## Cum rulezi testele local


```bash
git clone https://github.com/Cristian-Ivan89/qa-final-project-java.git
cd qa-final-project-java
mvn test


Comanda rulează cu succes, dar nu execută teste, deoarece nu există încă
cod de test Java. Scopul este validarea pipeline-ului.

## Cum folosești Docker

Dockerfile-ul de la rădăcina proiectului folosește imaginea de bază
`maven:3.8.4-openjdk-17`.

Construiește imaginea:

```bash
docker build -t qa-final-project-java .
```

Rulează containerul:

```bash
docker run --rm qa-final-project-java
```

Imaginea se publică automat pe Docker Hub la fiecare push pe `main`:

```bash
docker pull DOCKERHUB_USERNAME/qa-final-project-java:latest
```

## Pipeline CI/CD (GitHub Actions)

Fișierul `.github/workflows/ci.yml` pornește la fiecare push pe branch-ul
`main` și conține două job-uri:

- `test`: face checkout, instalează Java 17 și rulează `mvn test`.
- `build-and-push`: se loghează în Docker Hub, construiește imaginea și o
  publică. Rulează doar dacă job-ul `test` a trecut (`needs: test`).

Secretele necesare, setate în Settings, apoi Secrets and variables, apoi Actions:

| Secret | Descriere |
|---|---|
| `DOCKERHUB_USERNAME` | Username-ul contului Docker Hub |
| `DOCKERHUB_TOKEN` | Access token generat în Docker Hub |