# Description fonctionnelle

## Ce que la base doit permettre

## Entités et règles métier

## CINEMA

- Chaque cinéma a son propre nom
- chaque cinéma a des salles
- un cinéma peut ne pas avoir de séance


## FILM

- Chaque film a son genre, sa durée et son titre qui lui est propre
- chaque film peut être projeté dans plusieurs cinéma

## SEANCE

- Une séance ne projette qu'un seul film
- chaque séance à un prix qui est fixe et qui ne peut pas être négatif
- une séance à une date et une heure qui lui est propre
- on garde les séances passées et les futures (historique)

## SALLE

- Une salle appartient à un cinéma
- Deux salle dans un même ciné ne peuvent pas avoir le même nom
- Deux salle de cinéma différents peuvent avoir le même nom
- Chaque salle a sa capacité qui lui est propre



## Hypothèses

- une séance ne projette qu'un seul film. Les doubles programmes sont hors suje

- plusieurs salles d'un même cinéma peuvent proposé le même film. Les horaires sont différée

- plusieurs film différents peuvent être projeté dans un même cinéma.Les séances ne sont pas des doubles programme

- une séance se lance quand même que la salle soit vide ou pleine 

- un cinéma ne peut pas proposé un film qui n'est plus à l'affiche

- une salle ne peut pas vendre plus de place qu'elle n'en possède

- le prix d'une place est fixe, il ne peux pas être négatif

- une salle à un nombre limités de place

- un nombre limités de séances par jour



## Limites connues

- les promotions type semaine du cinéma.

- les places gratuites

- un seul prix par séance


