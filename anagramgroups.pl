%% anagramgroups - Anagram class grouping
%% Based on: Grammar Logic, Computational English
%% Author: Lucian Green, with Claude (Opus 5.5)

run(Words, Groups) :-
    maplist(signature, Words, Keyed), keysort(Keyed, Sorted),
    group(Sorted, Gs0), maplist(msort, Gs0, Gs1), msort(Gs1, Groups).

signature(W, Sig-W) :- atom_chars(W, Cs), msort(Cs, S), atom_chars(Sig, S).

group([], []).
group([K-W|T], [[W|Ws]|Gs]) :- same_key(K, T, Ws, Rest), group(Rest, Gs).
same_key(K, [K1-W|T], [W|Ws], Rest) :- K1 == K, !, same_key(K, T, Ws, Rest).
same_key(_, Rest, [], Rest).
