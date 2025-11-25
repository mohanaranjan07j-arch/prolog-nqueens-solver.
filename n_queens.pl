% ==============================================================================
% N-Queens Solver in Prolog
% ==============================================================================
%
% This program finds a solution to place N queens on an NxN chessboard
% such that no two queens attack each other.
%
% Usage:
% 1. Load the file: ?- [n_queens].
% 2. Run query:     ?- queens(8, Solution).
% ==============================================================================

% Main predicate: queens(N, Solution)
% N is the size of the board. Solution is a list representing the row positions.
queens(N, Queens) :-
    length(Queens, N),             % Create a list of length N
    board(Queens, N, N),           % Constrain values to be between 1 and N
    safe_queens(Queens).           % Ensure no queens attack each other

% Helper: board(Queens, N, Domain)
% Ensures every Queen is placed in a row within the board limits (1 to N)
board([], _, _).
board([Q|Qs], N, Domain) :-
    board(Qs, N, Domain),
    between(1, Domain, Q),         % Built-in predicate: 1 <= Q <= Domain
    \+ member(Q, Qs).              % Ensure all rows are distinct (no horizontal attacks)

% Helper: safe_queens(Queens)
% Checks if the placement is safe from diagonal attacks.
safe_queens([]).
safe_queens([Q|Qs]) :-
    safe_queens(Qs, Q, 1),
    safe_queens(Qs).

% Helper: safe_queens(List, Queen, Distance)
% Checks if 'Queen' attacks any queen in 'List' diagonally.
safe_queens([], _, _).
safe_queens([Y|Ys], X, Dist) :-
    abs(X - Y) =\= Dist,           % Ensure they are not on the same diagonal
    Dist1 is Dist + 1,
    safe_queens(Ys, X, Dist1).

% Utility: print_board(Solution)
% Prints the solution in a readable grid format.
print_board([]).
print_board([Row|Rest]) :-
    length(Rest, L),
    N is L + 1,                    % Infer board size (simplified logic for printing)
    print_row(Row, N),
    nl,
    print_board(Rest).

print_row(_, 0).
print_row(Q, N) :-
    (Q =:= N -> write('[Q]') ; write('[ ]')),
    N1 is N - 1,
    print_row(Q, N1).
