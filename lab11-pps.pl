% Lab11

% Ex1.1: search2(Elem, List)
% Looks for two consecutive occurrences of Elem 
% Es: search2(a,[b,c,a,a,d,e])
search2(E, [E, E|_]).
search2(E, [_|T]) :- search2(E, T).

% Ex1.2: search_two(Elem, List)
% Looks for two occurrences of Elem with any element in between
% Es: search_two(a,[b,c,a,d,a,d,e])
search_two(E, [E, _, E|_]).
search_two(E, [_|T]) :- search_two(E, T).

% Ex1.3: count(List, E, N)
% N is the number of times E appears in List 
count([], _, 0).
count([E|T], E, N) :- count(T, E, N1), N is N1 + 1, !.
count([_|T], E, N) :- count(T, E, N).

% Ex1.4: avg(List, Avg)
% avg ([2 ,4 ,6] , X) = yes, X /4
sum ([] , 0) .
sum ([ H| T], S) :- sum (T , N ) , S is H + N.
size (L , N) :- var (L) , !, generate (L , N).
size (L , N) :- length (L , N ).
avg([], 0).
avg(L, N) :- sum(L, R), size(L, R2), N is R/R2.

% Ex1.5: 
% max (List ,Max , Min)
% Max is the biggest element in List
% Min is the smallest element in List
% Suppose the list has at least one element
max([E|[]], E, E).
max([E|T], Max, Min) :- max(T, E, E, Max, Min).
max([], CMax, CMin, CMax, CMin).
max([E|T], CMax, CMin, Max, Min) :- E > CMax, max(T, E, CMin, Max, Min), !.
max([E|T], CMax, CMin, Max, Min) :- E < CMin, max(T, CMax, E, Max, Min), !.
max([E|T], CMax, CMin, Max, Min) :- max(T, CMax, CMin, Max, Min).

% Ex1.6:
% split (List1 , Elements , SubList1 , SubList2 )
% Splits a list into two sublists based on a given set of elements .
% example : split ([10 ,20 ,30 ,40 ,50] ,2 ,L1 ,L2). -> L1 /[10 ,20] L2 /[30 ,40 ,50]
split([], _, [], []).
split(L, 0, [], L).
split([H|T], E, [H |T1], Sub2) :- E1 is E - 1, split(T, E1, T1, Sub2), !.

% Ex1.7:
% rotate (List , RotatedList )
% Rotate a list , namely move the first element to the end of the list .
% example : rotate ([10 ,20 ,30 ,40] , L). -> L /[20 ,30 ,40 ,10]
rotate([H|T], O) :- append(T, [H], O).

% Ex1.8:
% dice (X)
% Generates all possible outcomes of throwing a dice .
% example : dice (X): X /1; X/2; ... X/6
dice(X) :- member(X, [1,2,3,4,5,6]).
% In teoria potevo anche scrivere 6 volte "dice(n)", dove n numero tra 1 e 6?

% Ex1.9:
% three_dice (L).
% Generates all possible outcomus of throwing three dices
% example : three_dice (L). -> L/[1 ,1 ,3]; L /[1 ,2 ,2];...; L/[3 ,1 ,1]
three_dice([N1, N2, N3]) :- dice(N1), dice(N2), dice(N3).

% Ex2.1:
% distinct (List , DistinctList )
% DistinctList contains all distinct elements from List .
% example : distinct ([1 ,2 ,3 ,2 ,4 ,1] ,L). -> L/[1 ,2 ,3 ,4]
distinct(L, O) :- distinct(L, [], O).
distinct([], _, []).
distinct([H|T], Seen, O) :- member(H, Seen), !, distinct(T, Seen, O).
distinct([H|T], Seen, [H|T2]) :- distinct(T, [H|Seen], T2).

% Ex2.2: 
% dropAny(?Elem,?List,?OutList)
dropAny(X, [X|T], T).
dropAny(X, [H|Xs], [H|L]) :- dropAny(X, Xs, L).

% 2.3:
dropFirst(X, L, O) :- dropAny(X, L, O), !.
dropAnyMirrored(X, [H|Xs], [H|L]) :- dropAny(X, Xs, L).
dropAnyMirrored(X, [X|T], T).
dropLast(X, L, O) :- dropAnyMirrored(X, L, O), !.
dropAll(_, [], []).
dropAll(X, [X|T], L) :- !, dropAll(X, T, L).
dropAll(X, [H|T], [H|T2]) :- dropAll(X, T, T2).

% 3.1:
% fromList (+ List ,- Graph )
fromList([_], []). % Una lista senza coda (quindi una lista di un solo elemento)
% crea un grafico vuoto 
fromList([H1,H2|T], [e(H1,H2)|L]) :- fromList([H2|T], L).

% 3.2:
% outDegree (+ Graph , +Node , -Deg )
% Deg is the number of edges which start from Node
% Es: outDegree([e(1,2), e(1,3), e(3,2)], 3, 1)
outDegree([], _, 0).
outDegree([e(N,_)|L], N, O) :- !, outDegree(L, N, O2), O is O2 + 1.
outDegree([_|L], N, O) :- outDegree(L, N, O).

% 3.3:
% reaching (+ Graph , +Node , -List )
% all the nodes that can be reached in 1 step from Node
% possibly use findall , looking for e(Node ,_) combined
% with member (? Elem ,? List )
% Without findall:
reaching([], _, []).
reaching([e(N,E)|L], N, [E|T]) :- !, reaching(L, N, T).
reaching([_|L], N, O) :- reaching(L, N, O).
% With findall:
reaching2(Graph, N, O) :- findall(E, member(e(N,E), Graph), O).

% 3.4:
% nodes (+ Graph , -Nodes )
% craate a list of all nodes (no duplicates ) in the graph ( inverse of fromList )
nodes([], []).
nodes([e(E1,E2)|L], O) :- nodes(L, T), distinct([E1, E2|T], O).

% 3.5:
% anypath (+ Graph , +Node1 , +Node2 , -ListPath )
% a path from Node1 to Node2
% if there are many path , they are showed 1-by -1
% Funziona ma solo per grafi non circolari
% Es: anypath([e(1,2),e(1,3),e(1,4),e(2,5),e(3,4),e(4,5)],1,5,L)
anypath(_, N2, N2, []).
anypath(Graph, N1, N2, [e(N1,Next)|T]) :- member(e(N1,Next), Graph), anypath(Graph, Next, N2, T).

% 3.6:
% allreaching (+ Graph , +Node , -List )
% all the nodes that can be reached from Node
% Suppose the graph is NOT circular !
% Use findall and anyPath !
% Es: allreaching([e(1,2),e(1,3),e(1,4),e(2,5),e(3,4),e(4,5)],1,L)
allreaching(Graph, N, O) :- findall(N2, (anypath(Graph, N, N2, _), N2 \= N), W), distinct(W, O).


