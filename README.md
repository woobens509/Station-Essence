# ProjetWeb — Gestion de Station Service

Application web Java EE (JSP + JDBC, sans framework) pour la gestion d'une
station-service : suivi des stocks (Gasoline / Diesel), commandes de
réapprovisionnement et ventes au comptoir.

## Identifiants par défaut

| Champ | Valeur |
|---|---|
| Nom d'utilisateur | `Admin` |
| Mot de passe | `1234` |

L'authentification est codée en dur dans [`web/login.jsp`](web/login.jsp) —
il n'y a qu'un seul compte, aucune gestion multi-utilisateur.
**À changer avant toute mise en production réelle** (voir section
Limites connues ci-dessous).

## Stack technique

- Java EE (JSP 2.x, `javax.servlet` — pas `jakarta.servlet`), Java 17
- MySQL / MariaDB via JDBC (`mysql-connector-java-8.0.20`)
- Apache Tomcat 9.x (namespace `javax.servlet`, incompatible avec Tomcat 10+)
- Build via Apache Ant (projet NetBeans "Web Application")
- Aucun framework front-end : HTML/CSS/JS vanilla

## Prérequis

- JDK 17+
- Apache Tomcat 9.x
- MySQL/MariaDB en local (`localhost:3306`)
- Apache Ant (fourni avec NetBeans : `<install>/extide/ant/bin/ant.bat`)
- Le jar `mysql-connector-java-8.0.20.jar`, référencé dans
  `nbproject/project.properties` via `file.reference.mysql-connector-java-8.0.20.jar`
  — ajuster ce chemin s'il ne correspond pas à votre poste.

## Mise en place de la base de données

```bash
mysql -u root < setup/station.sql
```

Cela crée la base `station` avec les tables `Station`, `Commande`, `Vente`
et une station de démonstration ("Petion-Ville").

La chaîne de connexion (`jdbc:mysql://localhost:3306/station`, utilisateur
`root`, sans mot de passe) est codée en dur dans
[`src/java/DBConnection/DBConnection.java`](src/java/DBConnection/DBConnection.java) —
à adapter selon votre environnement.

## Build

```bash
ant clean dist
```

Génère `dist/ProjetWeb.war`. Si Ant se plaint de
`libs.CopyLibs.classpath`, fournir le jar `org-netbeans-modules-java-j2seproject-copylibstask.jar`
(livré avec NetBeans, dans `<install>/java/ant/extra/`) via
`-Dlibs.CopyLibs.classpath=...` ou un fichier de propriétés NetBeans.

## Déploiement

Copier `dist/ProjetWeb.war` dans `webapps/` de Tomcat 9, puis démarrer le
serveur. L'application est accessible sur `http://localhost:8080/ProjetWeb/`.

## Fonctionnalités

- **Connexion** (`login.jsp`) — accès protégé par mot de passe unique.
- **Stations** — enregistrement, modification des capacités, recherche.
- **Commandes** — génération automatique d'une commande de
  réapprovisionnement (110% du manque en Gasoline, 125% pour le Diesel),
  validation qui remplit les stocks des stations, corbeille listant les
  commandes non traitées.
- **Ventes** — vente au comptoir avec décrément automatique du stock
  (conversion : 250 gourdes/gallon Gasoline, 353 gourdes/gallon Diesel),
  recherche.

## Structure

```
src/java/
  Model/        POJOs (StationModel, CommandeModel, VenteModel)
  DAO/          Accès JDBC (ServiceDAO<T> générique)
  DBConnection/ Connexion MySQL
web/
  login.jsp, index.jsp          Pages racine
  Controlleur/                  JSP faisant office de contrôleurs (INSERT/UPDATE puis redirect)
  View/                         Pages d'affichage (Stations, Commandes, Ventes)
setup/station.sql               Script de création + données de démo
```

## Limites connues

- Authentification à un seul compte codé en dur, sans hachage de mot de
  passe ni protection CSRF.
- Toutes les dates sont stockées en `VARCHAR` au format `yyyy/MM/dd`
  (pas de type `DATE` SQL).
- Pas de tests automatisés.
