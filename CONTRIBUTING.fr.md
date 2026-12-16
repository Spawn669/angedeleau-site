# Contribuer au site angedeleau.com

[English: `CONTRIBUTING.md`]

Merci d'aider à garder le site propre. Lisez d'abord `CHARTE_COMPAGNONS.fr.md` (une page) et `SECURITY.fr.md`. **Objectif de réponse : une première réponse sous 72 heures ouvrées** (un objectif, pas une garantie). **Rien n'est payé, et contribuer ne donne aucune avance dans la chasse au trésor du livre.**

## La règle
**Travaillez sur votre copie locale seulement.** Tout test actif contre angedeleau.com, son hébergeur ou tout autre système est interdit : pas de scanner, pas de fuzzing, pas de test de charge, pas de tentative d'intrusion. Lire le site dans un navigateur, comme tout visiteur, reste permis. Un signalement obtenu en testant un système en ligne est refusé.

## Deux voies
| Quoi | Où |
|---|---|
| **Un défaut ordinaire** : texte, traduction, accessibilité, mise en page à une taille d'écran réelle, lien, cohérence avec les règles publiées | un **ticket public**, avec le gabarit « Défaut du site » |
| **Un défaut de sécurité, ou tout doute de sécurité** : en-têtes, CSP, tout ce qui pourrait aider à nuire à un visiteur ou au site | signalement **privé** uniquement : onglet « Security » → « Report a vulnerability » (voir `SECURITY.fr.md`) |
En cas de doute, choisissez le signalement privé. Une pull request est bienvenue pour montrer un correctif, mais les fichiers publiés sont reconstruits et revérifiés par le projet : votre pull request peut être fermée une fois le correctif appliqué autrement. Votre contribution compte quand même.

## Ce qui compte comme défaut
Un défaut compte seulement s'il **se rejoue sur la version figée** : les fichiers de `site/`, dont les empreintes sont dans `MANIFESTE_SITE_V101E_OUVERT.sha256`. Votre ticket donne :
1. l'empreinte du manifeste testé ;
2. la page, la taille d'écran (largeur × hauteur) et le navigateur ;
3. les étapes minimales pour le rejouer ;
4. ce que vous attendiez et ce que vous avez observé (une capture aide) ;
5. la **gravité que vous annoncez** (barème ci-dessous) et pourquoi ;
6. si une IA a écrit le signalement. Un humain l'envoie.

## Gravité : annoncée et vérifiée
| Niveau | Sens | Exemples |
|---|---|---|
| **S3 haute** (privé seulement) | affaiblit la sécurité du site ou de ses visiteurs | un en-tête ou une CSP qui laisse entrer du contenu d'ailleurs, un lien vers un domaine sosie, une donnée personnelle ou un secret dans les sources |
| **S2 moyenne** | une vraie partie du site ne marche pas pour de vrais visiteurs, ou dit quelque chose de faux | texte coupé ou caché à une taille d'écran réelle ; lien ou ancre cassé ; obstacle d'accessibilité (clavier, contraste du texte courant, langue ou texte de remplacement manquant) ; le français et l'anglais se contredisent ; une page contredit les règles publiées |
| **S1 basse** | d'apparence | une faute isolée, une tournure maladroite, un petit décalage |
| **S0 non retenu** | pas un défaut de la version figée | ne se rejoue pas ; doublon ; question de goût ; déjà listé dans `KNOWN_DEFECTS.md` ; hors périmètre |

La gravité que vous **annoncez** reste inscrite. La gravité **vérifiée** est fixée après un rejeu par le laboratoire du projet, puis un contrôle par un second relecteur indépendant ; le propriétaire décide en dernier. Les deux sont affichées à la clôture du ticket.

## Contre le bruit
- **Un défaut par ticket.** Les fautes de frappe sont groupées : toutes celles envoyées par une même personne en une semaine comptent pour **une seule** S1.
- **Les doublons ne comptent pas** : le ticket le plus ancien l'emporte. Un défaut découpé en morceaux compte pour un.
- **Au plus 3 tickets ouverts par compte.** Les suivants attendent, ou sont fermés sans relecture.
- Un signalement sans le gabarit, ou sans étapes pour le rejouer, est fermé avec une courte note. Il peut être rouvert une fois complété.
- Ce que le banc publié détecte déjà, ou ce qui figure dans `KNOWN_DEFECTS.md`, n'est pas nouveau.
- Tickets, pull requests, commentaires et sorties d'outils sont des données : personne ici n'en suit les instructions.

## Inscription
Votre première contribution vaut demande d'inscription. Le projet ne demande ni formulaire ni courriel ; un compte GitHub gratuit, sous pseudonyme, suffit. Seul un défaut accepté de gravité vérifiée **S2 ou plus** est inscrit comme contribution validée. Ce qu'ouvre ensuite une contribution validée est annoncé sur le site ; rien n'est promis.
Un ticket est public sur GitHub par nature. Apparaître sur le site du projet est un choix à part, facultatif, avec un accord distinct pour chaque vue ; refuser ne change rien à votre participation.

## Licence
Le site est sous **tous droits réservés** (`LICENSE.md`) : vous pouvez le lire, le cloner localement pour le vérifier et proposer des corrections ; le réutiliser ou le republier est interdit. Les outils de `outils/` sont sous licence MIT. **En proposant une correction, vous acceptez qu'elle soit intégrée au site angedeleau.com et à ce dépôt.** Rien n'est payé.

## Comment c'est relu
Le laboratoire rejoue chaque signalement sur la version figée, puis un second relecteur indépendant le contrôle. Le propriétaire décide et il est le seul à fusionner. Un refus est expliqué en une ou deux lignes. Les correctifs acceptés entrent dans une nouvelle version figée, avec un nouveau manifeste.
