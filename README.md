# OEIS A113010: fixed points of length raised to digit sum below length 10, and a reduction to finite checks

Formal verification overview: https://alchemist2014.github.io/verification.html (no manuscript page yet)

For a(n) = (number of decimal digits of n)^(digit sum of n) (OEIS A113010), Lean 4 proofs of:

- `small_length`: for n with fewer than 10 decimal digits, a(n) = n only for n = 1 and n = 32.
- `fixed_iff_candidate`: for d >= 10 and n of length d, a(n) = n iff n = d^(candidateExponent d)
  and the digit sum of n is candidateExponent d, where candidateExponent d = log_d (10^d - 1).
- `unique_at_length`: at each length d >= 10 there is at most one fixed point.
- `question_iff_lengths`: a fixed point other than 1 and 32 exists iff some d >= 10 passes the
  check of `fixed_iff_candidate`.

Whether any d >= 10 passes it stays open (no witness is known; searches in this project cover d <= 100000, desk reports reach two million digits).

## Prior work

The sequence and the question are from OEIS A113010. Computational searches were made by
Chai Wah Wu (10^1000, 2019), @rleshner (10^5 digits) and @jknollm (two million digits);
none of these is a proof.

## Files

- `Challenge.lean` - definitions (a, candidateExponent) and the four statements (with deliberate `sorry`).
- `Solution.lean` - the proofs.
- `comparator.json`, `formalization.yaml`, `lean-toolchain`, `lakefile.toml`,
  `lake-manifest.json`, `LICENSE` (Apache-2.0).

## How to check

    lake build Challenge Solution

`#print axioms` reports only `propext`, `Classical.choice`, `Quot.sound`.

## Authorship and disclosure

The proofs and their Lean formalization were produced by OpenAI Codex, directed by
Jamar Johnson (GitHub alchemist2014), on 2026-11-29.
The author directed the work; the Lean build and the axioms were checked by automated tools.
Correctness rests on the Lean kernel check, not on the model.
