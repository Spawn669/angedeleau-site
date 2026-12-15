# Politique de sécurité (site angedeleau.com)

[English: `SECURITY.md`]

Ce dépôt contient les sources figées du site angedeleau.com : pages statiques, une feuille de style, des images et le fichier `_headers`. Rien dans ce fichier n'est une promesse de paiement.

## Périmètre
- **Dans le périmètre :** les fichiers de ce dépôt (`site/`, `_headers`, le banc et le vérificateur de `outils/`), testés **uniquement sur votre copie locale**.
- **Hors périmètre, et interdit de test :** le site en ligne angedeleau.com et ses sous-domaines, son hébergeur, la caisse, le courriel, tout système tiers, les autres contributeurs. Ni scanner, ni fuzzing, ni test de charge, ni tentative d'intrusion contre un système en ligne. Lire le site dans un navigateur, comme tout visiteur, reste permis.
- GodGift Core n'est pas dans ce dépôt ni dans ce périmètre.
- Les défauts connus sont listés dans `KNOWN_DEFECTS.md`. Ce ne sont pas des trouvailles nouvelles.

## Signaler un défaut de sécurité
1. **Toujours en privé.** Onglet « Security » de ce dépôt → « Report a vulnerability » (signalement privé de GitHub). Jamais de ticket, de pull request ni de commentaire public. Un ticket déjà public est traité comme divulgué.
2. Du texte seulement : l'empreinte du manifeste testé, ce que vous avez fait, ce que vous attendiez, ce que vous avez observé, et la **gravité que vous annoncez** (barème dans `CONTRIBUTING.fr.md`).
3. Aucun secret ni donnée personnelle dans le signalement. Dites si une IA a écrit le brouillon ; c'est un humain qui l'envoie.

## Ensuite
- **Accusé de réception :** objectif de 72 heures. C'est un objectif, pas une garantie.
- **Gravité annoncée et gravité vérifiée sont distinctes.** La gravité que vous annoncez reste inscrite. La gravité vérifiée n'est fixée qu'après un rejeu privé sur la version figée et un contrôle par un second relecteur indépendant. Le propriétaire décide en dernier.
- Un défaut compte seulement s'il se rejoue sur la version figée.
- **Publication** seulement quand le correctif est en ligne et vérifié, ou l'absence d'impact confirmée, et avec l'autorisation écrite du propriétaire. Alors, un court avis, sans indices.

## Ce que cela ne donne pas
- **Aucune prime, aucun paiement, aucune récompense.** Rien n'est payé.
- **Aucune avance dans la chasse au trésor du livre.** L'accès à la chasse est le même pour tous.
- Aucun accès à un serveur, à un compte, ni droit de fusion.

## Essais de bonne foi
Dans la limite de ses droits, le projet autorise les essais de bonne foi sur votre seule copie locale de ce dépôt. Il ne vous poursuivra pas pour le seul fait de ces essais conformes. Aucun accès à un système distant ou tiers n'est autorisé. Cette déclaration ne lie ni les tiers ni les autorités.

## Votre première contribution
Un signalement privé est aussi une contribution, et votre première contribution vaut demande d'inscription (voir `CONTRIBUTING.fr.md`). Un compte GitHub sous pseudonyme suffit.
