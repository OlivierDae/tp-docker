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

Seul problème rencontré pendant l'étape 1 à la fin pour t'envoyer le lien de mon github : c'était un vieux github qui apparemment a été masqué, j'ai donc passé le TP sur mon nouveau github

<img width="1365" height="874" alt="image" src="https://github.com/user-attachments/assets/85a2eef3-4946-4e85-aab2-4b3e83726e8d" />


