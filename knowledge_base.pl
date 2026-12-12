
% ==========================================
% FARM ANIMAL HEALTH EXPERT SYSTEM
% ==========================================

% ANIMAL SPECIES
animal(goat).
animal(sheep).

% ANIMAL NAMES AND SPECIES
animal_type(mabrouka, goat).
animal_type(zehi, sheep).

% MABROUKA'S SYMPTOMS
has_symptom(mabrouka, coughing).
has_symptom(mabrouka, fever).
has_symptom(mabrouka, loss_of_appetite).
has_symptom(mabrouka, difficulty_breathing).
has_symptom(mabrouka, diarrhea).

% ZEHI'S SYMPTOMS
has_symptom(zehi, excessive_scratching).
has_symptom(zehi, weakness).
has_symptom(zehi, lameness).

% RELATIONSHIPS FOR RECURSION
related(goat, farm).
related(sheep, farm).
related(mabrouka, goat).
related(zehi, sheep).

% ==========================================
% INFERENCE RULES
% ==========================================

% Respiratory infection
possible_condition(Animal, respiratory_infection) :-
    has_symptom(Animal, coughing),
    has_symptom(Animal, difficulty_breathing).

% Digestive disorder
possible_condition(Animal, digestive_disorder) :-
    once((has_symptom(Animal, diarrhea);
          has_symptom(Animal, loss_of_appetite))).

% Parasitic infestation
possible_condition(Animal, parasitic_infestation) :-
    has_symptom(Animal, excessive_scratching),
    has_symptom(Animal, weakness).

% Skin condition
possible_condition(Animal, skin_condition) :-
    has_symptom(Animal, excessive_scratching).

% Hoof-related problem
possible_condition(Animal, hoof_related_problem) :-
    has_symptom(Animal, lameness).

% General illness
possible_condition(Animal, general_illness) :-
    has_symptom(Animal, fever),
    has_symptom(Animal, weakness).

% Negation as failure
no_cough(Animal) :-
    animal_type(Animal, _),
    \+ has_symptom(Animal, coughing).

% ==========================================
% RECURSIVE RULES
% ==========================================

% Base case
connected(X, Y) :-
    related(X, Y).

% Recursive case
connected(X, Y) :-
    related(X, Z),
    connected(Z, Y).
