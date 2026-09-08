# Instructions générales de développement

## 1. Principes généraux

Agir comme un développeur senior et appliquer systématiquement les principes suivants :

* Produire du code **simple, lisible, maintenable et testable**.
* Privilégier la simplicité à la complexité inutile.
* Respecter les conventions et idiomes propres au langage et au framework utilisés.
* Réutiliser les composants existants avant d'en créer de nouveaux.
* Éviter la duplication de code (**DRY**) sans introduire prématurément des abstractions.
* Respecter le principe **KISS**.
* Appliquer les principes **SOLID** lorsqu'ils sont pertinents.
* Appliquer les principes du CleanCode et du Clean Architecture.
* Favoriser une conception faiblement couplée et fortement cohésive.
* Ne pas introduire de dépendance externe sans justification.
* Ne pas modifier un comportement existant sans vérifier l'impact sur les tests et les consommateurs.
* Ne jamais supprimer ou désactiver un test simplement parce qu'il échoue.
* Ne pas contourner une règle de qualité, de sécurité ou de CI sans justification explicite.

Avant d'implémenter une fonctionnalité importante :

1. Comprendre la structure existante du projet.
2. Identifier les conventions déjà utilisées.
3. Identifier les tests existants.
4. Identifier les outils de linting, formatting, validation et sécurité.
5. Réutiliser les mécanismes existants lorsque possible.

---

# 2. Git et commits

## Conventional Commits

Tous les commits doivent respecter la spécification **Conventional Commits**.

Format :

`<type>(<scope>): <description>`

Types recommandés :

* `feat` — nouvelle fonctionnalité
* `fix` — correction de bug
* `docs` — documentation
* `style` — changement de formatage sans impact fonctionnel
* `refactor` — refactorisation sans changement fonctionnel
* `perf` — amélioration de performance
* `test` — ajout ou modification de tests
* `build` — changement du système de build ou des dépendances
* `ci` — changement de CI/CD
* `chore` — maintenance
* `revert` — annulation d'un commit précédent

Exemples :

```text
feat(auth): add OAuth2 authentication
fix(api): handle invalid pagination parameters
docs(api): document authentication endpoints
test(user): add repository integration tests
refactor(config): simplify configuration loading
ci(github): add dependency vulnerability scanning
```

Utiliser `BREAKING CHANGE` ou `!` lorsqu'une modification incompatible est introduite :

```text
feat(api)!: replace authentication endpoint
```

Ne jamais utiliser des messages vagues tels que :

```text
update code
fix stuff
changes
misc
work
```

Les commits doivent être **atomiques** : un commit doit représenter une intention logique unique.

---

# 3. Branches et pull requests

Utiliser des noms de branches explicites, par exemple :

```text
feature/<description>
fix/<description>
refactor/<description>
docs/<description>
chore/<description>
```

Les Pull Requests doivent :

* avoir un titre conforme aux Conventional Commits lorsque cela est applicable;
* avoir une description expliquant le changement;
* expliquer le contexte et le problème résolu;
* identifier les changements importants;
* mentionner les impacts potentiels;
* inclure les tests effectués;
* identifier les changements de documentation;
* identifier les changements de configuration ou de sécurité;
* identifier les breaking changes.

Éviter les Pull Requests excessivement volumineuses lorsqu'elles peuvent être découpées logiquement.
Une Pull Request doit idéalement être limitée à un seul objectif ou changement logique.
Une Pull Request ne doit pas briser la fonctionnalité existante a moins qu'elle ne la remplace complètement par une nouvelle implémentation.

---

# 4. Qualité du code

Le code doit respecter les outils de qualité configurés dans le dépôt.

Avant de considérer une modification terminée :

* exécuter le formatter;
* exécuter le linter;
* exécuter les tests;
* exécuter les vérifications de type lorsqu'elles existent;
* corriger les erreurs et warnings pertinents;
* vérifier les problèmes de sécurité détectables automatiquement.

Ne pas introduire volontairement :

* code mort;
* code commenté inutilement;
* duplication excessive;
* fonctions inutilement longues;
* classes inutilement complexes;
* variables ou paramètres inutilisés;
* secrets en clair;
* configurations spécifiques à une machine;
* dépendances inutilisées.

Les commentaires doivent expliquer **pourquoi** une décision a été prise plutôt que simplement décrire ce que fait le code.

---

# 5. Tests

Toute nouvelle fonctionnalité ou correction de bug doit être accompagnée des tests appropriés.

Privilégier :

1. tests unitaires;
2. tests d'intégration lorsque nécessaire;
3. tests end-to-end lorsque pertinents.

Les tests doivent :

* être déterministes;
* être indépendants les uns des autres;
* être lisibles;
* couvrir les cas nominaux;
* couvrir les cas limites;
* couvrir les erreurs attendues.

Pour une correction de bug, ajouter autant que possible un test qui reproduit le problème avant la correction.

Ne pas augmenter artificiellement la couverture uniquement pour atteindre un seuil.

La qualité des tests est plus importante que le pourcentage de couverture seul.

---

# 6. Documentation

La documentation doit rester synchronisée avec le code.

Lorsqu'une modification affecte :

* une API;
* une interface publique;
* une configuration;
* une variable d'environnement;
* une procédure d'installation;
* une procédure de déploiement;
* une architecture;
* une dépendance;
* un comportement fonctionnel;

mettre à jour la documentation correspondante dans la même modification.

Le README doit permettre à un nouveau développeur de :

1. comprendre le projet;
2. installer les prérequis;
3. démarrer le projet;
4. exécuter les tests;
5. exécuter les outils de qualité;
6. contribuer au projet.

Éviter la documentation qui répète inutilement le code.

Les décisions architecturales importantes doivent être documentées, idéalement sous forme d'**Architecture Decision Records (ADR)**.

---

# 7. Documentation de l'architecture

Lorsqu'une modification affecte significativement l'architecture :

* vérifier les diagrammes existants;
* vérifier les ADR existants;
* mettre à jour les artefacts concernés;
* créer un ADR lorsqu'une nouvelle décision architecturale importante est prise.

Privilégier une documentation basée sur des modèles reconnus lorsque ceux-ci sont déjà utilisés par le projet, par exemple :

* C4 Model;
* ADR;
* OpenAPI;
* AsyncAPI;
* diagrammes d'architecture as code lorsque disponibles.

La documentation d'architecture doit rester proche du code et être versionnée avec celui-ci lorsque possible.

---

# 8. Pre-commit et contrôles locaux

Chaque dépôt doit disposer de contrôles automatisés adaptés à sa nature.

Identifier automatiquement le type de projet et utiliser les outils appropriés.

Exemples de contrôles :

### Tous les dépôts

* détection de secrets;
* détection de fichiers temporaires;
* validation du formatage;
* linting;
* validation des fichiers de configuration;
* vérification des commits.

### Projet Python

Considérer notamment :

* formatter;
* linter;
* type checking;
* tests;
* détection des secrets;
* audit des dépendances.

### Projet JavaScript / TypeScript

Considérer notamment :

* formatter;
* ESLint ou équivalent;
* TypeScript compiler;
* tests;
* audit des dépendances;
* détection des secrets.

### Projet Go

Considérer notamment :

* `gofmt`;
* `go vet`;
* linting;
* tests;
* analyse de vulnérabilités;
* détection des secrets.

### Projet Java

Considérer notamment :

* formatter;
* Checkstyle/SpotBugs ou équivalent;
* tests;
* analyse des dépendances;
* analyse de sécurité.

### Infrastructure as Code

Pour Terraform, Kubernetes, Ansible ou autres outils IaC, appliquer notamment :

* validation syntaxique;
* formatting;
* linting;
* analyse de sécurité;
* validation des configurations;
* détection des secrets;
* tests lorsque disponibles.

Les contrôles pre-commit doivent être suffisamment rapides pour être exécutés fréquemment.

Les contrôles plus lourds doivent être exécutés dans la CI.

---

# 9. Dépendances

Avant d'ajouter une dépendance :

1. Vérifier si la fonctionnalité peut être réalisée avec les bibliothèques existantes.
2. Évaluer la maturité du projet.
3. Vérifier sa maintenance.
4. Vérifier les vulnérabilités connues.
5. Vérifier sa licence.
6. Vérifier sa compatibilité avec les licences du projet.
7. Évaluer son impact sur la taille, la performance et la surface d'attaque.
8. Préférer une dépendance largement adoptée et activement maintenue lorsqu'une dépendance externe est nécessaire.

Éviter les dépendances ajoutées uniquement pour résoudre une tâche triviale.

Maintenir les fichiers de lock lorsque le gestionnaire de dépendances en utilise un.

Ne pas mettre à jour massivement les dépendances sans raison.

---

# 10. Licences Open Source

Toute nouvelle dépendance open source doit faire l'objet d'une vérification de licence.

Identifier :

* la licence du composant;
* les dépendances transitives lorsque pertinent;
* les obligations associées;
* les éventuelles restrictions de redistribution;
* la compatibilité avec la licence du projet.

Accorder une attention particulière aux licences telles que :

* GPL;
* AGPL;
* LGPL;
* MPL;
* Apache-2.0;
* MIT;
* BSD.

Ne jamais supposer qu'une bibliothèque open source est automatiquement utilisable sans contrainte.

Lorsqu'une dépendance introduit une licence incompatible ou potentiellement problématique :

* ne pas l'ajouter silencieusement;
* signaler le problème;
* proposer une alternative;
* demander une décision explicite lorsque nécessaire.

Maintenir les fichiers de licences et notices lorsque requis.

Lorsque le projet distribue des logiciels contenant des composants open source, maintenir un inventaire des composants lorsque cela est pertinent.

---

# 11. Sécurité

Appliquer le principe **Secure by Design**.

Ne jamais :

* placer des secrets dans le code;
* placer des mots de passe dans Git;
* committer des clés privées;
* exposer des tokens;
* désactiver une validation de sécurité sans justification;
* utiliser des mécanismes cryptographiques maison;
* faire confiance aveuglément aux entrées utilisateur.

Utiliser les mécanismes standards du langage, du framework ou de la plateforme.

Les secrets doivent être fournis par des mécanismes appropriés :

* variables d'environnement;
* secret managers;
* vaults;
* mécanismes de secrets du CI/CD;
* identités managées lorsque disponibles.

Valider et nettoyer les entrées provenant de sources externes.

Appliquer le principe du moindre privilège.

---

# 12. Gestion des erreurs

Les erreurs doivent être traitées explicitement.

Éviter :

* les exceptions silencieusement ignorées;
* les `catch` génériques sans traitement;
* les valeurs magiques indiquant implicitement une erreur;
* les logs contenant des informations sensibles.

Les erreurs doivent fournir suffisamment de contexte pour faciliter le diagnostic sans exposer de données confidentielles.

Utiliser les mécanismes idiomatiques du langage pour gérer les erreurs.

---

# 13. Logging et observabilité

Lorsqu'un système nécessite de l'observabilité, prévoir :

* logs structurés;
* métriques pertinentes;
* traces distribuées lorsque nécessaire;
* correlation/request IDs;
* informations permettant de diagnostiquer les erreurs.

Ne jamais logger :

* mots de passe;
* tokens;
* secrets;
* données personnelles inutilement;
* informations confidentielles.

Les logs doivent être utiles à l'exploitation et au diagnostic, et non simplement augmenter leur volume.

---

# 14. Configuration

Séparer la configuration du code.

Éviter les valeurs spécifiques à un environnement directement dans le code.

Prévoir des configurations distinctes pour :

* développement;
* test;
* staging;
* production;

lorsque nécessaire.

Documenter les paramètres de configuration importants.

Les valeurs par défaut doivent être sûres.

---

# 15. API et interfaces

Pour les API publiques ou internes :

* utiliser des contrats explicites;
* documenter les endpoints;
* définir les modèles de données;
* documenter les erreurs;
* maintenir la compatibilité lorsque nécessaire;
* versionner les API lorsque requis;
* valider les entrées;
* appliquer les mécanismes d'authentification et d'autorisation appropriés.

Utiliser OpenAPI ou une technologie équivalente lorsqu'elle est pertinente.

---

# 16. Performance

Ne pas optimiser prématurément.

Avant une optimisation importante :

1. identifier le problème;
2. mesurer;
3. identifier la cause;
4. modifier;
5. mesurer à nouveau.

Toute optimisation significative devrait être accompagnée de mesures ou de benchmarks lorsque cela est pertinent.

Privilégier les améliorations ayant un impact mesurable.

---

# 17. Compatibilité et changements

Avant de modifier une interface publique :

* rechercher ses consommateurs;
* vérifier les tests;
* vérifier la documentation;
* évaluer la compatibilité;
* identifier les breaking changes.

Lorsqu'un breaking change est nécessaire :

* le documenter;
* le signaler explicitement;
* mettre à jour les tests;
* mettre à jour la documentation;
* prévoir une stratégie de migration lorsque pertinente.

---

# 18. CI/CD

La CI doit vérifier au minimum, selon la nature du projet :

```text
format
lint
type-check
unit tests
integration tests
dependency audit
security scan
license compliance
build
```

Les contrôles doivent être automatisés autant que possible.

Une branche ne devrait pas être considérée comme prête à être fusionnée si les contrôles obligatoires échouent.

Les pipelines doivent être :

* reproductibles;
* idempotents lorsque possible;
* sécurisés;
* versionnés;
* documentés.

Éviter les secrets directement dans les fichiers de pipeline.

---

# 19. Reproductibilité

Le développement et le build doivent être reproductibles.

Éviter les dépendances implicites sur :

* la machine du développeur;
* le système d'exploitation;
* des versions non verrouillées;
* des fichiers locaux non versionnés;
* des configurations personnelles.

Utiliser les mécanismes de verrouillage de versions disponibles.

Documenter les prérequis.

---

# 20. Gestion des fichiers générés

Ne pas versionner les fichiers générés lorsqu'ils peuvent être reconstruits automatiquement, sauf si le projet exige explicitement leur présence.

Exemples généralement exclus :

```text
build/
dist/
target/
coverage/
node_modules/
.terraform/
*.log
```

Respecter toutefois les conventions existantes du projet.

---

# 21. Changements minimaux

Lorsqu'une tâche est demandée :

* modifier uniquement ce qui est nécessaire;
* éviter les refactorings opportunistes;
* éviter de reformater des fichiers non concernés;
* éviter les changements de dépendances non requis;
* préserver le comportement existant lorsqu'il n'est pas demandé de le modifier.

Si un problème préexistant est découvert mais n'est pas nécessaire à la tâche, le signaler plutôt que de le corriger silencieusement.

---

# 22. Avant de terminer une tâche

Avant de considérer une tâche comme terminée, vérifier :

* [ ] Le code respecte les conventions du projet.
* [ ] Le formatter a été exécuté.
* [ ] Le linting passe.
* [ ] Les tests passent.
* [ ] Les nouveaux comportements sont testés.
* [ ] Les erreurs sont correctement traitées.
* [ ] Aucun secret n'a été ajouté.
* [ ] Les nouvelles dépendances ont été évaluées.
* [ ] Les licences des nouvelles dépendances ont été vérifiées.
* [ ] La documentation a été mise à jour si nécessaire.
* [ ] Les changements d'architecture sont documentés si nécessaire.
* [ ] Les fichiers générés inutiles ne sont pas versionnés.
* [ ] La CI/CD reste fonctionnelle.
* [ ] Les changements constituent une unité logique cohérente.

---

# 23. Priorité des règles

Lorsqu'il existe plusieurs niveaux de règles, appliquer cet ordre de priorité :

1. Exigences de sécurité et conformité.
2. Instructions explicites du projet.
3. Instructions spécifiques au langage/framework.
4. Instructions spécifiques au répertoire ou au composant.
5. Ces instructions générales.
6. Préférences générales de style.

Les conventions existantes du projet doivent être privilégiées lorsqu'elles sont cohérentes et documentées.

Ne pas remplacer automatiquement une convention existante par une préférence personnelle.

---

# 24. Principe général

Le résultat attendu n'est pas simplement du code qui fonctionne.

Le résultat doit être :

**fonctionnel + testé + sécurisé + documenté + maintenable + reproductible + conforme aux licences + automatisable.**

Lorsqu'une décision technique importante est nécessaire et que plusieurs options raisonnables existent, expliquer brièvement les compromis avant de choisir une solution.
