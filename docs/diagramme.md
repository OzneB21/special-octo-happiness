# Diagramme

<!-- Diagramme entité-relation en Mermaid (rendu par GitHub). -->

```mermaid
erDiagram
    CINEMA ||--|{ SALLE : "possède"
    SALLE ||--o{ SEANCE : "accueille"
    FILM ||--o{ SEANCE : "est projeté lors de"

    CINEMA {
        int id PK
        string nom UK "nom propre à chaque cinéma"
    }

    SALLE {
        int id PK
        int cinema_id FK
        string nom "unique au sein d'un même cinéma"
        int capacite
    }

    FILM {
        int id PK
        string titre UK "titre propre à chaque film"
        string genre
        int duree "en minutes"
    }

    SEANCE {
        int id PK
        int film_id FK "un seul film par séance"
        int salle_id FK
        datetime date_heure "passées et futures conservées"
        decimal prix "fixe, >= 0"
    }
```

## Cardinalités
<!-- Lisez chaque relation dans les deux sens, en français. -->
Relation	Côté A	Côté B
- CINEMA - SALLE (possède)	Un cinéma possède 1,N salles	Une salle appartient à 1,1 cinéma
- SALLE - SEANCE (accueille)	Une salle accueille 0,N séances	Une séance a lieu dans 1,1 salle
- FILM - SEANCE (est projeté)	Un film est projeté dans 0,N séances	Une séance projette 1,1 film