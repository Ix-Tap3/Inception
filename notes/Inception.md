# Inception

> Creer une petite infrastructure comprenant plusieurs ***services***. Le projet doit être réalisé dans une ***VM*** et doit utiliser
> ***Docker Compose***.

## Regles

### Generales

- Chaque ***Docker Image*** doit avoir le meme nom que le service correspondant.
- Chaque *service* doit tourner dans son propre ***Container***
- Les *containers* doivent être build a partir de la pénultieme version de ***Debian*** ou ***Alpine***
- Chaque service doit avoir sa propre image docker (***dockerfile***)
- Les *Dockerfiles* doivent être appelées dans un ***docker-compose.yml*** par le Makefile
- Les *Dockers* doivent redemarrer en cas de crash
- Les mots passes et autres informations confidentielle doivent etre stocker dans un dossier *secrets/*
ignoré par git

### Services mandatory

- Un *Docker* contenant ***NGINX*** avec ***TLSv1.2*** ou ***TLSv1.3***
- Un *Docker* contenant ***Wordpress*** et ***php-fpm***
- Un *Docker* contenant ***MariaDB***
- un ***Volume*** contenant la base de donné *Wordpress*
- un ***Volume*** contenant le site *Wordpress*
- Un *Docker* nommé **Volumes*** pour ces deux stockage
- Un ***docker-network*** pour connecter les dockers entre eux
> *Les __Bind Mount__ sont interdit ! Les datas de ces volumes doivent se retrouver dans /home/login/data*

### Services bonus

- ***Redis cache*** pour le site Wordpress
- Un ***serveur FTP*** pointant sur le volume de Wordpress
- Un ***Site Statique*** (tout sauf en PHP)
- Set up ***Adminer***
- Un *Service* au choix !

## Specifications

### Wordpress

La base de données Wordpress doit contenir deux users dont 1 administrateur dont le *mdp* et le *username* ne conient pas 
**admin**, **administrator**, etc...

### IP et nom de dommaine

Il faut configurer un *nom de dommaine* sous la forme suivante: ***login.42.fr***. Ce dernier doit renvoyer sur l'**IP** locale de la
machine faisant tourner les dockers.

## Documentation

Un README est obligatoire et doit contenir les sections suivantes:
*Description*, *Instructions*, *Ressources*, *Project Description* ( voir sujet ).
Il est également demander de fournir une documentation pour les *utilisateurs* décrivant les differents services tournant,
et une documentation pour les *developpeurs* expliquant plus en détail la stack technique.
