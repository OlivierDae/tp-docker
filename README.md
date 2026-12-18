# tp-docker

Niveau 1 :

Installation de docker sur WSL (j'ai utilisé Debian au lieu de Ubuntu)

APrès hello world :

<img width="409" height="29" alt="image" src="https://github.com/user-attachments/assets/8d636473-981f-4a88-a736-f3429d3740fc" />

J'ai créé un dossier pour le TP tp-docker-2
Puis ce repository sur GitHub

Ensuite on créé un réseau pour que MySQL et Wordpress puissent communiquer

Et la commande du cours pour créer la base de données à laquelle on ajoute le -v qui rajoute le volume demandé et les mots de passe modifiés pour raison pratique

Enfin Wordpress : de même on ajoute un volume demandé, et on change la commande du cours qui contenait le port 8080 en 3000

<img width="476" height="168" alt="image" src="https://github.com/user-attachments/assets/9ccf1497-cf66-4e9f-a00d-9795a174c526" />

<img width="485" height="153" alt="image" src="https://github.com/user-attachments/assets/fe6ba7e7-d10b-4246-8a5d-31d846e15cad" />


Sur Firefox : sur localhost Wordpress répond bien sur le port 3000 

Installation de Wordpress puis création et publication d'un article 

<img width="500" height="421" alt="image" src="https://github.com/user-attachments/assets/2d4a46e9-775a-4bae-b345-314b029d5a38" />

On éteint et suppriem les 2 conteneurs : le wordpress et le MySQL

<img width="355" height="83" alt="image" src="https://github.com/user-attachments/assets/6979c438-7bca-4f3c-b4e2-ce87f9f17a41" />

Il faut utiliser le -a du cours pour voir les conteneurs arrêtés :

<img width="716" height="86" alt="image" src="https://github.com/user-attachments/assets/ec2909fe-c08d-4352-9661-1b77069decaa" />

Localhost ne répond plus :

<img width="753" height="249" alt="image" src="https://github.com/user-attachments/assets/4a42891f-bc19-4a6e-874a-e91a050131fd" />

On relance en relançant les 2 commandes RUN

Localhost refonctionne et on retrouve notre article

<img width="1280" height="413" alt="image" src="https://github.com/user-attachments/assets/5e3ef423-9cee-4bc1-a2b6-7dbddbcc24f9" />

Seul problème rencontré pendant l'étape 1 à la fin pour t'envoyer le lien de mon github : c'était un vieux github qui apparemment a été masqué, j'ai donc renvoyé le TP sur mon nouveau github

<img width="1365" height="874" alt="image" src="https://github.com/user-attachments/assets/85a2eef3-4946-4e85-aab2-4b3e83726e8d" />


Etape 2 :

On créé et on ouvre le Dockerfile avec nano Dockerfile

On y tape la commande pour créer une image Wordpress trouvée sur https://hub.docker.com/_/wordpress : FROM Wordpress

Le health check n'était pas dans le cours, j'ai repris l'exemple de la documentation Docker : HEALTHCHECK CMD curl -f http://localhost/ || exit 1

<img width="783" height="186" alt="image" src="https://github.com/user-attachments/assets/b5a7c036-6f3b-4890-9330-4912908be3e3" />

on enregistre et on construit l'image

<img width="2533" height="511" alt="image" src="https://github.com/user-attachments/assets/fc4ef28e-5edf-427f-850f-2d556a5c3a30" />


On tape ensuite la commande qu'on avait tapée au niveau 1 pour créer le conteur DB, avec les demandes ajoutées par le niveau 2 : 

la restart policy trouvée sur la documentation docker : --restart unless-stopped

le fichier .env contenant les mots de passe, on peut donc enlever les mots de passe notés sur la commande du niveau 1


<img width="960" height="322" alt="image" src="https://github.com/user-attachments/assets/8ae16ac2-c838-4a5b-845c-302a62b8dd75" />

J'avais oublié de créer le .env d'où l'erreur je le créé donc maintenant avec les 3 passwords utilisés au niveau 1 :

<img width="846" height="361" alt="image" src="https://github.com/user-attachments/assets/2b539d85-d325-4821-b45d-cb2606c24d36" />

<img width="2556" height="166" alt="image" src="https://github.com/user-attachments/assets/e92bda6c-268d-4ef6-91ed-d62b442893cf" />

Nouvelle erreur parceque j'ai utilisé les mêmes noms que les conteneurs du niveau 1 mais 2 conteneurs ne peuvent pas avoir le même nom

on peut donc supprimer les premiers conteneurs du niveau 1 qui de toute facon ne servent plus a rien :

<img width="687" height="162" alt="image" src="https://github.com/user-attachments/assets/7fc06edd-70b2-4f6e-90d9-8252c52afa7b" />

On relance la commande :

<img width="1185" height="231" alt="image" src="https://github.com/user-attachments/assets/82a17064-bbf9-4410-aa6a-fc351480477c" />


Cette fois ça fonctionne, on recrée ensuite de la meme manière le conteneur Wordpress mais avec en plus : 

limiter les ressources mémoire à 512 Mo : --memory 512m

sur le wordpress-olivier créé plus tôt

<img width="1222" height="310" alt="image" src="https://github.com/user-attachments/assets/489122f4-6ff1-47e0-a5ed-8a6c941d34bf" />

les 2 conteneurs sont lancés et healthy :

<img width="2202" height="117" alt="image" src="https://github.com/user-attachments/assets/6eadbc11-a346-4859-b695-c0ee30fe3be9" />

Pour finir : inspecter le réseau :

Commande du cours : docker network inspect app

<img width="1404" height="445" alt="image" src="https://github.com/user-attachments/assets/b3bf532f-7550-49a2-a425-f813a64c08cb" />

On relance le TP plus tard pour l'étape 3

<img width="2196" height="306" alt="image" src="https://github.com/user-attachments/assets/1e7a9b87-6c25-46a9-96fc-d9e1697857b7" />

Les conteneurs ont redémarré tout seul gràce au --restart unless-stopped

Ca marche !

On commence par supprimer les conteneurs déja créés puisqu'ils ne seront plus utiles et ça nous permet de garder le port 3000 dans le compose.

<img width="673" height="169" alt="image" src="https://github.com/user-attachments/assets/d96b2d8e-5f0f-4331-86d4-314d2a954b83" />

on créé le docker compose avec nano docker-compose.yml

On réutilise les commandes utilisées pour créer les conteneurs au niveau 2 SQL et Wordpress, adaptées au YAML

On rajoute phpmyadmin dont on trouve l'image et les réglages à nouveau sur dockerhub : https://hub.docker.com/_/phpmyadmin

<img width="612" height="991" alt="image" src="https://github.com/user-attachments/assets/c89d4de4-64b1-4927-b225-03fbcd3a186d" />

Docker Compose requiert de déclarer les volumes, on déclare donc les volumes des 2 conteneurs qu'on rajoute à la fin du docker compose :

<img width="168" height="153" alt="image" src="https://github.com/user-attachments/assets/837ddfdf-0a65-4293-985e-07e35d3690fb" />

<img width="2550" height="298" alt="image" src="https://github.com/user-attachments/assets/67b10939-19f6-4a85-86ea-815a56536c71" />

On lance le docker compose up -d

<img width="2547" height="304" alt="image" src="https://github.com/user-attachments/assets/6a620794-69cb-43ef-a125-1cb2ead15e9b" />

Il télécharge l'image phpmyadmin qui est la seule qu'il n'a pas encore

On vérifie que tout a fonctionné avec un docker compose ps

<img width="2356" height="235" alt="image" src="https://github.com/user-attachments/assets/69ed3474-0891-4831-9c69-b013cb3d2e5a" />

De meme pour le site Wordpress :

<img width="1138" height="597" alt="image" src="https://github.com/user-attachments/assets/ad5dd96d-0730-4f58-9ebd-4877ab4c2d1a" />

Le conteneur est nouveau il faut donc réinstaller Wordpress.

Sur le port 8081 on voit bien phpmyadmin :

<img width="1021" height="919" alt="image" src="https://github.com/user-attachments/assets/b24a260a-3e64-478f-afa4-3cb56db6e80a" />

On s'y connecte via wp :

<img width="1086" height="535" alt="image" src="https://github.com/user-attachments/assets/3fe08944-e6c3-4c0f-a9d3-9ab0085afed1" />

On retrouve bien la base wordpress à gauche.

<img width="739" height="219" alt="image" src="https://github.com/user-attachments/assets/5e29b513-222e-456c-951b-2868fb128262" />

docker compose down arrête et supprime les 3 conteneurs mais garde les volumes ce qui nous permettra de les relancer dans des conteneurs neufs au prochain docker compose up -d

Plus rien n'est en route :

<img width="1057" height="58" alt="image" src="https://github.com/user-attachments/assets/549fb00d-c945-4293-8f1c-0f8f9efd4020" />








