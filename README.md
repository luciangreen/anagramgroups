# anagramgroups

Anagram class grouping

Groups words into anagram classes, meaning words with the same letters in a different order. Each group is sorted and the groups themselves are sorted. Grammar Logic uses these classes as a word-play operator.

Based on: Grammar Logic, Computational English

## Usage

```prolog
?- consult('anagramgroups.pl').

?- run([rat], Out).
Out = [[rat]].

?- run([rat,tar], Out).
Out = [[rat,tar]].

?- run([logic,rat], Out).
Out = [[logic],[rat]].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `anagramgroups.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
