prunik([],_,[]).
prunik([X|S1], S2, [X|S]): - member(X,S2), ! , prunik(S1,S2,S).
%prunik([_|S1], S2, S) :- prunik(S1,S2,S).
prunik([X|S1],S2, S) :- \+member(X,S2), ! , prunik(S1,S2,S).