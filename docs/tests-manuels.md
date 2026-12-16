# Journal de tests manuels

## 1. Informations du projet

- Projet : BiblioTech
- Base de données : mediatheque
- SGBD : PostgreSQL
- Environnement : Docker

## 2. Liste des tests

| ID | Test | Statut |
|---|---|---|
| T01 | Unicité des emails | À confirmer |
| T02 | Unicité des ISBN | À confirmer |
| T03 | Suppression RESTRICT | À confirmer |
| T04 | Valeurs DEFAULT | Réussi |
| T05 | Contraintes CHECK | À confirmer |
| T06 | Insertion invalide | Réussi |

## 3. Détails des tests

### T04 - Valeurs DEFAULT

- Objectif : Vérifier le statut par défaut.
- Action : Ajouter un adhérent sans statut.
- Résultat attendu : Le statut est actif.
- Résultat obtenu : Le statut est actif.
- Statut : Réussi.

![Test DEFAULT](screenshots/test-default.png)

### T06 - Insertion invalide

- Objectif : Vérifier la contrainte UNIQUE.
- Action : Ajouter deux adhérents avec le même email.
- Résultat attendu : Refuser le deuxième email.
- Résultat obtenu : PostgreSQL refuse l'insertion.
- Statut : Réussi.

**Message d'erreur :**

ERROR: duplicate key value violates unique constraint
"adherent_email_key"

![Test UNIQUE](screenshots/test-insertion-invalide.png)

## 4. Conclusion

Les contraintes DEFAULT et UNIQUE fonctionnent.
Les autres tests restent à confirmer.