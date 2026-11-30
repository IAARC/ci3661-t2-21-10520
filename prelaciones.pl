% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Andres Ramirez
%  Carnet: 21-10520
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B): verdadero si la materia A es prelación directa o indirecta de la materia B.
prelacion_total(A, B) :- prela(A, B).
prelacion_total(A, B) :-
    prela(A, C),
    prelacion_total(C, B).

% cadena(+A, ?B, ?Camino): verdadero si Camino es una secuencia de materias que forma un camino válido de prelaciones directas desde A hasta B.
cadena(A, B, [A,B]) :- prela(A,B).
cadena(A, B, [A | Resto]) :-
    prela(A,X),
    cadena(X, B, Resto).

% no_miembro(+X, +Lista): verdadero si el átomo X no es ningún elemento de Lista.
no_miembro(_, []).
no_miembro(X, [H | T]) :-
    X \== H,
    no_miembro(X, T).

% cadena_segura(+A, ?B, ?Camino): verdadero si Camino es un camino válido de prelaciones directas desde A hasta B sin repetir materias.
cadena_segura(A, B, Camino) :-
    cadena_segura(A, B, [A], Camino).

% cadena_segura(+A, ?B, +Visitadas, ?Camino): verdadero si Camino es un camino válido de prelaciones directas desde A hasta B sin pasar por ninguna materia en Visitadas (salvo la inicial A).
cadena_segura(A, B, Visitadas, [A, B]) :-
    prela(A, B),
    no_miembro(B, Visitadas).
    
cadena_segura(A, B, Visitadas, [A | Resto]) :-
    prela(A, X),
    no_miembro(X, Visitadas),
    cadena_segura(X, B, [X | Visitadas], Resto).
