# Lab 10 : Migration, import/export et projet complet

Ce projet regroupe les livrables du Lab 10 sur la migration et la synchronisation de bases de donnees MySQL (`universite_dev` vers `universite_prod`).

## Contenu du dossier
- `lab10_migration.sql` : Script MySQL complet sans commentaires (creation des bases, tables, et donnees d'exemple).
- `screenshots/` : Dossier destine a recevoir vos captures d'ecran.
- `README.md` : Guide simple du projet et comparaison des outils.

### 5. Clonage avec MySQL Shell
```javascript
\connect root@localhost
dba.cloneDatabase('root@localhost:3306/universite_dev', 'root@localhost:3306/universite_prod', { threads: 4 });
```

### 6. Synchronisation incrementale
```bash
mysqldump -u root -p universite_dev INSCRIPTION --where="date_inscription > '2025-01-01'" > recent_ins.sql
mysql -u root -p universite_prod < recent_ins.sql
```

## Comparaison des methodes
- **mysqldump** : Simple, universel et fiable pour les petites/moyennes bases, mais mono-thread (plus lent sur les gros volumes).
- **mysqlpump** : Plus rapide grace au parallelisme multi-thread, mais deprecie dans les versions recentes de MySQL.
- **MySQL Shell** : Tres rapide, moderne et recommande pour la production et les gros volumes.
- **MySQL Workbench** : Interface graphique intuitive (Migration Wizard), mais moins adaptee a l'automatisation par scripts.

## screenshots :
![](screenshots/action.png)
![](screenshots/result1.png)
