_This project has been created as part of the curriculum by fdedieu_

# Description
Inception est un projet dans lequel nous devons monter une machine virtuelle dans laquelle nous avons installe Docker. Grace a docker, nous pouvons compartimenter en trois conteneur notre projet:

    -   Un docker Mariadb 
    -   Un docker WordPress
    -   Un docker Nginx

L'ensemble des docker sont connectes via un Network (directement via docker). **On utilise Docker Network et pas host Network** car il permet une isolation reseau, le conteneur possede sa propre adresse IP et fonctionne aussi bien sur Linux mac et windows. Il empeche egalement les conflits de ports. En revanche, cette methode entraine une legere diminution des performances a cause de la couche de virtualisation et du NAT.

Il sera a notre charge de creer les dockers images via un DockerFile, de creer des volumes persistants, et de saisir un Makefile pouvant creer et lancer les dockers.

**On utilisera Docker Volume plutot que les bind mounts car cela permet une meilleure portabilite et de meilleures performances** De plus les Docker volumes sont directement geres par Docker tandis que les binds mounts dependent directement de la structure des dossiers de notre machine.

Dans ce projet, nous avons egalement utilise un fichier **.env** pour y entrer des variables qui peuvent etre partagees entre les differents dockers. **En revanche pour des questions de securites, les variables contenant les informations sensibles ne sont pas transmises tels que les mots de passes**.

## Docker c'est quoi ?
Docker est une plateforme logicielle qui permet de creer, deployer et executer des applications dans des conteneurs. Un conteneur est une unite isolee qui regroupe une app et tout ce dont elle a besoin pour fonctionner:

    -   Code source
    -   bibliotheque
    -   fichiers de configurations
    -   etc...

**La difference avec une machine virtuelle** c'est qu'il ne transporte pas de systeme d'exploitation, il partage le noyau de la machine hote.

Un docker image c'est le modele fige, le plan de constuction, le conteneur en lui-meme c'est l'image executee.

## NGINX c'est quoi ?
NGINX est un logiciel open source permettant la destination du contenu sur internet et la gestion du traffic. Dans docker, cela est souvent utlise comme porte d'entree de l'architecture.

## MariaDB c'est quoi ?
MariaDB est un systeme de gestion de base de donnees derive de MySQL.

## WordPress c'est quoi ?
C'est un systeme de gestion de contenu gratuit et open source qui permet la creation et la gestion des site web sans avoir a ecrire de code.

# Instructions

Une fois la VM lancee, vous pouvez vous connecter dessus directement via le terminal via la commande suivante:

```Bash
ssh fdedieu@localhost -p 4241
```

Puis rentrer le mot de passe.

Lorsque vous etes dans la VM, il faudra aller dans le dossier Inception via:

```Bash
cd Inception/
```

a partir de la un Makefile vous aidera pour plusieurs commandes:

    -   make ou make run: creer les images et initialise les conteneurs
    -   make down: eteindre et supprime les conteneurs
    -   make clean: eteint les conteneurs et supprime les images.
    -   make rm_volume: supprime les volumes.

il est egalement possible de rentrer dans un des docker grace a la commande ci-dessous:

```Bash
docker exec -it nom_du_docker bash
```

# Resources
Les ressources suivantes ont ete utilisees:

*   Qu'est ce que Docker ? | Gitlab: https://about.gitlab.com/fr-fr/blog/what-is-docker-comprehensive-guide/
*   Qu'est ce que MariaDB ? | Everpure: https://www.everpuredata.com/fr/knowledge/what-is-mariadb.html
*   Qu'est ce que WordPress ? | OVHcloud: https://www.ovhcloud.com/fr/learn/what-is-wordpress/
*   Writing a DockerFile | Dockerdocs: https://docs.docker.com/get-started/docker-concepts/building-images/writing-a-dockerfile/
*   Docker ENTRYPOINT Expliqué : Utilisation, syntaxe et bonnes pratiques | https://www.datacamp.com/fr/tutorial/docker-entrypoint
*   Qu'est ce que NGINX | OVHcloud: https://www.ovhcloud.com/fr/learn/what-is-nginx/
*   Comprendre les variables d'environnement d'un Dockerfile | LabEx: https://labex.io/fr/tutorials/docker-understanding-and-configuring-dockerfile-environment-variables-413803


**Déclaration d'utilisation de l'IA :**

Des outils d'IA (Grands Modèles de Langage) ont été utilisés au cours de ce projet en respectant strictement les directives de l'école. Aucune logique principale n'a été copiée-collée aveuglément ; toutes les fonctionnalités assistées par l'IA ont été testées en profondeur et sont parfaitement comprises par l'auteur.
