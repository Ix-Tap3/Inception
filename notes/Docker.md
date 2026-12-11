# Docker

> *Un __Docker__ est un outil permettant d'empaqueter une application et ses dépendances dans un __conteneur__ isolé
> et utilisable dans n'importe quel environnement

## Docker vs VMS

Les Dockers, contrairement aux VMS ne boot pas leur propre OS, il le partage avec la machine hote. Chacune des deux solutions permette a des services de tourner, mais comme la VM doit boot, c'est beaucoup plus rapide que les VM. Par contre une VM est mieux securisée qu'un container. En effet, la VM est séparée du pc par un hyperviseur qui simule une machine physique, alors que les dockers sont separer du pc hote par le kernel. -> les Dockers sont des processus.

## Fonctionnement

### Docker image

Les images dockers sont des packages comprenant tout ce dont le container a besoin pour fonctionner. Les images sont immuable: une fois build elles ne changent jamais. Elles sont
composées de plusieurs couches. Une image peut etre partagee par plusieurs conteneur.

### Dockerfiles

Le Dockerfile permet de build l'image du container

## Commandes de bases:

```bash
docker build .
```
```bash
docker build -t name .
```
```bash
docker rmi image:version
```
```bash
docker rm container
```
```bash
docker ps -a
```
