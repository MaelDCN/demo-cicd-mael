## TP 07

    | Run     | Heure | Durée | Lien du run |
   | ------- | ----- | ----- | ----------- |
   | prévu   | 13h59 | 1min  |             |
   | 1er run | 13h59 | 26 sec |  https://github.com/MaelDCN/projet-starter/actions/runs/48065382414/attempts/1 |
   | 2e run  | 13h59 | 18 sec |  https://github.com/MaelDCN/projet-starter/actions/runs/48065382414/attempts/2 |

Deuxième run plus rapide car il y a du cache.

5.
Run 1 : maven cache is not found 
Run 2 : Cache hit for: setup-java-Linux-x64-maven-d487742443d557c93d7fb93a80484cbf4450c57ce808688bc68ea41629cddc6f

6. introduction matrix + version de java avec variable matrix.java, nom du build noté explicitement mais cela ne fait que ce que fait github par défaut

7. la version 25 compile, pas la version 21
Message d'erreur de la 21 : Error: Process completed with exit code 1.

8. 2 push car erreur sur le premier : if placé au mauvais endroit + faute de frappe

9. {"version":"0.1.0-SNAPSHOT"}

10. build (25)
No files were found with the provided path: faux-dossier/demo-cicd-*.jar. No artifacts will be uploaded.

## TP 08
1.
    | Moment  | Tests | Couverture `Version` | Couverture `App` |
   | ------- | ----- | -------------------- | ---------------- |
   | étape 2 |   4   |        72 %          |       0%         |
   | étape 6 |   7   |        75 %          |       0%         |
   | étape 8 |   8   |        84 %          |       0%         |

3.
Rouge : 
[INFO] Results:
[INFO]
[ERROR] Errors:
[ERROR]   VersionTest.next_major_resets_minor_and_patch:48  Unresolved compilation problem:
        The method nextMajor() is undefined for the type Version

[INFO]
[ERROR] Tests run: 5, Failures: 0, Errors: 1, Skipped: 0

4.
Vert :
 T E S T S
[INFO] -------------------------------------------------------
[INFO] Running org.sebsy.cicd.VersionTest
[INFO] Tests run: 5, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.128 s -- in org.sebsy.cicd.VersionTest
[INFO] 
[INFO] Results:
[INFO]
[INFO] Tests run: 5, Failures: 0, Errors: 0, Skipped: 

5.
new version se répète mais un refactor avec un switch case ne font pas gagner de code

7.
Prédiction : le build va échouer car on n'est qu'à 75%
R2sultat :
[INFO] --- jacoco:0.8.15:check (check) @ demo-cicd ---
[INFO] Loading execution data file C:\Users\Moi\Documents\Projets dev\Cours\Cours CI - CD\tp-07-premier-workflow\projet-starter\target\jacoco.exec
[INFO] Analyzed bundle 'demo-cicd' with 2 classes
[WARNING] Rule violated for class org.sebsy.cicd.Version: instructions covered ratio is 0.75, but expected minimum is 0.80

8.
d'après le rapport, nextPatch n'est pas couvert

10.
[INFO] You have 0 Checkstyle violations.

11. 
Avant de créer une erreur :
[INFO] --- spotbugs:4.10.4.1:check (spotbugs-check) @ demo-cicd ---
[INFO] BugInstance size is 0
[INFO] Error size is 0
[INFO] No errors/warnings found

12.
[ERROR] High: Comparison of String parameter using == or != in org.sebsy.cicd.Version.parse(String) [org.sebsy.cicd.Version] At Version.java:[line 22] ES_COMPARING_PARAMETER_STRING_WITH_EQ

https://github.com/MaelDCN/demo-cicd-mael/actions/runs/48268654650/job/148180474719

13.
[ERROR] High: Comparison of String parameter using == or != in org.sebsy.cicd.Version.parse(String) [org.sebsy.cicd.Version] At Version.java:[line 22] ES_COMPARING_PARAMETER_STRING_WITH_EQ

Même règle, même ligne, même verdict en local et en CI : pas de différence d'environnement.

18.
prediction : build fail car seuil de 80 % ne sera pas atteint, le bouton de fusion ne sera pas actif

résultat : [ERROR] Failed to execute goal org.jacoco:jacoco-maven-plugin:0.8.15:check (check) on project demo-cicd: Coverage checks have not been met. See log for details. -> [Help 1]

Le bouton de merge n'est pas actif.

##TP09

2.
{"status":"UP"}
{"version":"0.1.0-SNAPSHOT"}

3.
    | Mesure                                        | Valeur |
   | --------------------------------------------- | ------ |
   | taille de `demo-cicd:local` (étape 3)         | 109 Mo |
   | taille de `maven:3.9-eclipse-temurin-25`      | 181 Mo |
   | contexte avant `.dockerignore` (étape 5)      | 13.95 Ko |
   | contexte après `.dockerignore`                | 613 o  |
   | premier build en CI (étape 7)                 | 1min 24 |
   | second build en CI                            | 36 sec |
   | visibilité du paquet à sa création (étape 12) | Public |

4.
Prédiction : en modifiant une ligne pom.xml ça relancera tout le build car cela concerne la première commande du dockerfile

Si on modifie App.java, le build ne se fera qu'à partir de la deuxième commande (ligne 10)


Résultat : première ligne non CACHED après modif de App.java :
 => [build 5/6] COPY src ./src  

 après modif de POM.xml :
 => [build 1/6] FROM docker.io/library/maven:3.9-eclipse-temurin-25@sha256:93b8…   0.1s
=> CACHED [build 2/6] WORKDIR /app                                                0.0s
=> [build 3/6] COPY pom.xml .                                                     0.0s
=> [build 4/6] RUN mvn -B dependency:go-offline                                  55.5s
=> [build 5/6] COPY src ./src                                                     0.1s
=> [build 6/6] RUN mvn -B clean package -DskipTests                               6.4s

8.
Run docker run -d --name app -p 8080:8080 "$IMAGE:ci"
3e3bceb22efc4846332c6d87ba82d7f3c1ace5976161a906bec09cfe0fccec9e
{"status":"UP"}app

9.
Run docker run -d --name app -e HEALTH=down -p 8080:8080 "$IMAGE:ci"
2f40e3dad589529947edb34d05ed3f7375e745dac9caff02532f6c7ef81317dd
curl: (22) The requested URL returned error: 503
Error: /health KO
Error: Process completed with exit code 1.

11.
Tags : sha-b73f543, main
sha-b73f543 : désigne un commit précis donc une image précise et restera sur cette image après la prochaine fusion
main : suit la branche main, sera donc déplacé sur la nouvelle image

12.
Moi@SPC MINGW64 ~/Documents/Projets dev/Cours/Cours CI - CD/tp-07-premier-workflow/projet-starter (tp09-publish)
$ curl localhost:8080/health
{"status":"UP"}
Moi@SPC MINGW64 ~/Documents/Projets dev/Cours/Cours CI - CD/tp-07-premier-workflow/projet-starter (tp09-publish)
$ curl localhost:8080/version
{"version":"0.1.0-SNAPSHOT"}

##TP10
1.
a9c7b0f06e461e9d4b4d1711f154ee024b8d7ab8        refs/tags/v0.36.0
ed142fd0673e97e23eac54620cfb913e5ce36c25        refs/tags/v0.36.0^{} => commit

2.
Total: 3 (HIGH: 1, CRITICAL: 2)

La plus grave : 
│ org.apache.logging.log4j:log4j-core (app.jar) │ CVE-2021-44228 │ CRITICAL │ fixed  │ 2.14.1            │ 2.15.0, 2.3.1, 2.12.2 │ log4j-core: Remote code execution in Log4j 2.x when logs   │

5.
Prédiction : ça ne repassera pas au vert car il reste une CVE HIGH

================================================
Total: 3 (HIGH: 3, CRITICAL: 0)

┌──────────┬─────────────────┬──────────┬────────┬───────────────────┬──────────────────┬──────────────────────────────────────────────────────────────┐
│ Library  │  Vulnerability  │ Severity │ Status │ Installed Version │  Fixed Version   │                            Title                             │
├──────────┼─────────────────┼──────────┼────────┼───────────────────┼──────────────────┼──────────────────────────────────────────────────────────────┤
│ libc-bin │ CVE-2026-136270 │ HIGH     │ fixed  │ 2.39-0ubuntu8.12  │ 2.39-0ubuntu8.13 │ The OUTPUT_CHARSET environment variable is not sanitized and │

📣 Notices:
  - Version 0.77.0 of Trivy is now available, current version is 0.70.0

To suppress version checks, run Trivy scans with the --skip-version-check flag

│          │                 │          │        │                   │                  │ is passed ...                                                │
│          │                 │          │        │                   │                  │ https://avd.aquasec.com/nvd/cve-2026-136270                  │
├──────────┤                 │          │        │                   │                  │                                                              │
│ libc6    │                 │          │        │                   │                  │                                                              │
│          │                 │          │        │                   │                  │                                                              │
│          │                 │          │        │                   │                  │                                                              │
├──────────┤                 │          │        │                   │                  │                                                              │
│ locales  │                 │          │        │                   │                  │                                                              │
│          │                 │          │        │                   │                  │                                                              │
│          │                 │          │        │                   │                  │                                                              │
└──────────┴─────────────────┴──────────┴────────┴───────────────────┴──────────────────┴──────────────────────────────────────────────────────────────┘

Résultat : il reste bien des failles mais pas sur nos dépendances donc on ne peut pas les corriger

9.
Dependabot : 5 PR ouvertes

10.
$ grep -n 'uses:' .github/workflows/*.yml
.github/workflows/ci.yml:23:      - uses: actions/checkout@v7 
.github/workflows/ci.yml:24:      - uses: actions/setup-java@v6
.github/workflows/ci.yml:34:        uses: dorny/test-reporter@d1b5dff021aa968b288b02285a8bf47471c5928a  # v3.2.0
.github/workflows/ci.yml:42:        uses: actions/upload-artifact@v7
.github/workflows/image.yml:18:      - uses: actions/checkout@v7
.github/workflows/image.yml:24:      - uses: docker/setup-buildx-action@f87e5991a6d7451dcb8d9637bfbc97413f497069  # v4.4.1
.github/workflows/image.yml:28:        uses: docker/build-push-action@c3c9e263c25d99ce0380d002d59b67737d91b0dc  # v7.4.0
.github/workflows/image.yml:47:        uses: aquasecurity/trivy-action@ed142fd0673e97e23eac54620cfb913e5ce36c25  # v0.36.0
.github/workflows/image.yml:58:        uses: github/codeql-action/upload-sarif@v4
.github/workflows/image.yml:64:        uses: aquasecurity/trivy-action@ed142fd0673e97e23eac54620cfb913e5ce36c25  # v0.36.0
.github/workflows/image.yml:74:        uses: docker/login-action@8aa5831fb8d48d8f76594c7ddde61ae58019f550  # v4.8.0
.github/workflows/image.yml:83:        uses: docker/metadata-action@dc802804100637a589fabce1cb79ff13a1411302  # v6.2.0
.github/workflows/image.yml:93:        uses: docker/build-push-action@c3c9e263c25d99ce0380d002d59b67737d91b0dc  # v7.4.0

les versions sont bien gardées uniquement pour actions/ et github/

12.
"name" : "log4j-core",
      "version" : "2.26.1",

13.
"purl" : "pkg:maven/org.apache.logging.log4j/log4j-core@2.26.1?type=jar",

2 composants

JUnit est écarté par le scope test
