% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Andres Ramirez
%  Carnet: 21-10520
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida): verdadero si Comprimida es la codificación por longitud de corridas de la lista
comprimir([], []).
comprimir([X | Xs], Comprimida) :-
    comprimir_corrida(Xs, X, 1, Comprimida).

% comprimir_corrida(+Resto, +Elem, +Cont, ?Comprimida): acumula la cantidad de apariciones consecutivas de Elem en Resto.
comprimir_corrida([], Elem, N, [Elem-N]).
comprimir_corrida([X | Xs], Elem, N, Comprimida) :-
    X == Elem,
    N1 is N + 1,
    comprimir_corrida(Xs, Elem, N1, Comprimida).

comprimir_corrida([X | Xs], Elem, N, [Elem-N | Comprimida]) :-
    X \== Elem,
    comprimir_corrida(Xs, X, 1, Comprimida).

% expandir(+Comprimida, ?Lista): verdadero si la lista resulta de expandir cada par Elem-Cantidad.
expandir([], []).
expandir([Elem-N | Resto], Lista) :-
    integer(N),
    N > 0,
    expandir_elem(N, Elem, Resto, Lista).

% expandir_elem(+N, +Elem, +Resto, ?Lista): antepone N copias de Elem y continúa expandiendo Resto.
expandir_elem(0, _, Resto, Lista) :-
    expandir(Resto, Lista).

expandir_elem(N, Elem, Resto, [Elem | Cola]) :-
    N > 0,
    N1 is N - 1,
    expandir_elem(N1, Elem, Resto, Cola).
