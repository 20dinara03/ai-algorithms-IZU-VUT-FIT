len([],0) :- !.
len([_|T], X) :- len(T, Y) , X is Y + 1.

valueOnIndex([H|_],0,H) :- !.
valueOnIndex([_|T], OutIndex, Value) :- InnerIndex is OutIndex - 1, valueOnIndex(T, InnerIndex, Value).

median([Num], Num).
median(L,Out) :- len(L, Y), Index is Y div 2, valueOnIndex(L, Index, ValueOut), Out is ValueOut.

% median(L,Out) :- len(L, Y), Index is Y // 2, valueOnIndex(L, Index, Out).

member(H, [H|_]) :-!.
member(Item, [_|T]) :- member(Item, T).

union(U,[],U) :- !.
union([H|T], [F|S], O) :- H =:= F, union(T,[F|S], O).
union([H|T], [F|S], O) :- member(H,S), !, union(T,[F|S], O).
union([H|T], [F|S],[H|O]) :- union(T,[F|S],O), !.
union([],[F|S],[F|O]) :- union([],S,O).

% intersect(_,[],[]).
% intersect([H|T], [H|S], [H|O]) :- intersect(T,S,O).
% intersect([H|T], S1, [H|O]) :- member(H,S1), intersect(T,S1,O).
% intersect([_|T], S1, O) :- intersect(T,S1,O).

intersect(_,[],[]) :- !.
intersect([H|T], S1, O) :- \+ member(H,S1), !, intersect(T,S1,O).
intersect([H|T], S1, [H|O]) :- member(H,S1), !, intersect(T,S1,O).

kladne(N) :- N > 0.
zaporne(N) :- N < 0.
zero(0).

divpn([],[],[]) :- !.
divpn([H|T],[H|L2], L1) :- zaporne(H), !, divpn(T, L2, L1).
divpn([H|T],L2, [H|L1]) :- kladne(H), !, divpn(T, L2, L1).
divpn([H|T], L2, L1) :- zero(H), !, divpn(T, L2, L1).

%insmin
find_min([X], X).
find_min([H|T], X) :-find_min(T, M),(H < M -> X = H ; X = M).
append_tail([], X, [X]) :- !.
append_tail([H|T], X, [H|T2]) :- append_tail(T, X, T2).
insmin(L1, L2) :- find_min(L1, MIN), !, append_tail(L1, MIN, L2).