Feature: Calcul de l'âge d'un étudiant
  En tant qu'utilisateur
  Je veux calculer l'âge d'un étudiant à partir de sa date de naissance
  Afin de connaître son âge actuel

  Background:
    Soit la date courante fixée au "2025-04-07"

  Scenario: Étudiant né il y a exactement 22 ans
    Given un étudiant avec la date de naissance "2003-04-07"
    When on calcule son âge
    Then l'âge retourné doit être 22

  Scenario: Étudiant né il y a 22 ans moins un jour
    Given un étudiant avec la date de naissance "2003-04-08"
    When on calcule son âge
    Then l'âge retourné doit être 21

  Scenario: Étudiant né il y a 22 ans plus un jour
    Given un étudiant avec la date de naissance "2003-04-06"
    When on calcule son âge
    Then l'âge retourné doit être 22

  Scenario: Étudiant né le 29 février (année bissextile)
    Given un étudiant avec la date de naissance "2000-02-29"
    When on calcule son âge
    Then l'âge retourné doit être 25

  Scenario: Étudiant qui vient de naître
    Given un étudiant avec la date de naissance "2025-04-07"
    When on calcule son âge
    Then l'âge retourné doit être 0

  Scenario Outline: Étudiant avec différents âges
    Given un étudiant avec la date de naissance "<dateNaissance>"
    When on calcule son âge
    Then l'âge retourné doit être "<ageAttendu>"

    Examples:
      | dateNaissance | ageAttendu |
      | 1990-01-01    | 35         |
      | 1995-12-31    | 29         |
      | 2000-06-15    | 24         |
      | 2010-03-20    | 15         |
      | 2020-11-11    | 4          |
      | 2024-12-25    | 0          |