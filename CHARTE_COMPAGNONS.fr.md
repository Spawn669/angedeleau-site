# Charte des Compagnons

[English: `CHARTE_COMPAGNONS.md`]

Une page, pour savoir où l'on met les pieds. Les règles détaillées sont dans `CONTRIBUTING.fr.md` et `SECURITY.fr.md` ; en cas d'écart, ce sont elles qui font foi.

## Ce qu'est un Compagnon
Un Compagnon est une personne qui aide à vérifier et à améliorer la Citadelle, c'est-à-dire le site angedeleau.com et, plus tard, le noyau du projet. Un compte GitHub gratuit, sous pseudonyme, suffit. Le projet ne demande ni nom, ni courriel, ni formulaire.

## Ce que vous pouvez faire aujourd'hui
1. **Vérifier** : recalculer les empreintes des fichiers du site sur votre propre machine (`sha256sum -c`, ou le vérificateur de `outils/`) et lancer le banc hors réseau.
2. **Signaler** un défaut réel, qu'on peut rejouer sur la version figée : en ticket public pour un défaut ordinaire, en **signalement privé** pour tout ce qui touche à la sécurité.
3. **Proposer un correctif** par une pull request.

Les étapes suivantes du parcours (brancher votre IA, copie d'exercice, tests sur cette copie) sont annoncées sur le site comme « Ensuite » : elles ne sont pas encore ouvertes.

## Ce que vous ne pouvez pas faire
- **Aucun test actif contre un système en ligne** : ni angedeleau.com, ni son hébergeur, ni la caisse, ni aucun autre système. Pas de scanner, pas de fuzzing, pas de test de charge, pas de tentative d'intrusion. Lire le site dans un navigateur reste permis.
- **Aucun accès aux secrets** : le projet ne vous demandera jamais une clé, une graine, un mot de passe ou un code, et ne vous en donnera jamais. Quiconque vous en demande au nom du projet ne parle pas pour lui.
- **Aucun accès à la caisse** ni à l'argent du projet.

## Comment un signalement est jugé
Le laboratoire du projet rejoue chaque signalement sur la version figée, un second relecteur indépendant le contrôle, et le propriétaire décide en dernier. Un refus est expliqué en une ou deux lignes. La gravité que vous annoncez et la gravité vérifiée sont toutes deux affichées.

## Comment le statut se perd
Le statut de Compagnon se perd, après une explication écrite, en cas de :
- test actif contre un système en ligne ;
- signalement de sécurité rendu public avant sa correction ;
- tromperie : défaut inventé, preuve truquée, comptes multiples pour peser plus ;
- demande de secret ou d'argent à quiconque au nom du projet ;
- harcèlement d'un autre participant.

## Ni argent, ni avance
**Aucun argent. Jamais de clé, de graine ni de mot de passe.** Contribuer ne donne aucune prime, aucun gain et **aucune avance dans la chasse au trésor du livre**. Ce qu'ouvre une contribution validée est annoncé sur le site ; rien n'est promis.

## Délai de réponse
Le projet est petit et son temps est compté. **Objectif : une première réponse sous 72 heures ouvrées** pour un ticket ou une pull request, et un accusé de réception sous 72 heures pour un signalement privé. C'est un objectif, pas une garantie.

Tout est vérifiable. Rien n'est promis.
