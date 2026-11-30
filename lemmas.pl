% Machine-checked lemmas for anagramgroups: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(partition).
lemma_name(groups_are_anagrams).
lemma_name(groups_maximal).

lemma(partition, Ws, Gs) :- append(Gs, All), msort(All, A), msort(Ws, A).
lemma(groups_are_anagrams, _, Gs) :- forall(member([G|Rest], Gs), (signature(G, S-_), forall(member(X, Rest), signature(X, S-_)))).
lemma(groups_maximal, _, Gs) :- forall((select(G1, Gs, Others), member(G2, Others)), (G1 = [A|_], G2 = [B|_], signature(A, SA-_), signature(B, SB-_), SA \== SB)).
