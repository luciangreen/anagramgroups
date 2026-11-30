# Proof: anagramgroups

## Specification

`run(Ws, Gs)`: Gs is the partition of Ws by the relation 'has the same sorted letters', with each class sorted and the list of classes sorted.

## Proof

**Correctness.** Two words are anagrams exactly when their sorted letters are equal, so the signature is a complete invariant. keysort brings words with the same signature together, and `group/2` cuts the sorted list into maximal runs of equal keys, so each run is one equivalence class.

**Theorems.** The groups partition the input. Every group consists of anagrams of each other, and words in different groups are never anagrams. All three are checked as lemmas.

**Determinism.** Functional steps; same_key is cut.

## Lemmas (machine-checked on all 200 pairs)

- `partition`
- `groups_are_anagrams`
- `groups_maximal`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
