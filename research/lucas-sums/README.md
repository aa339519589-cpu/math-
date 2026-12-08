# The complete Lucas-sum permutation uniqueness locus

A Lucas-sum permutation of [n] is a permutation p such that i+p(i) is a
Lucas number for every i, including L_0=2 in the allowed set. For positive n,
there is exactly one such permutation if and only if
`n=1` or `n=w_j` for `j>=3`, where `w_3=3`, `w_4=5`, and
`w_j=L_j-1-w_{j-2}`. Equivalently, `w_j=F_{j+1}-e_j`, with `e_j=1` for
`j = 1,2 mod 4` and `e_j=0` otherwise.

This answers the second of the three questions in §6 of
[Tyler B. Hughes, Unique Fibonacci-Sum Permutations](https://hexagonmath.org/pdf/2612.00280v1#page=10).
The reflection construction is standard; the proof transfers and strengthens
the detour argument from Hughes's Fibonacci setting. The key Lucas step is
a necessary **and** sufficient criterion: on a one-sum scale, the shorter
prefix must be unique and must avoid the next forbidden Lucas sum. If it
uses that sum, swapping two images produces a second permutation. If it
avoids it, every cross-block detour is impossible.

- [Proof.md](Proof.md): complete written proof (Chinese), including the closed form.
- [Proof.lean](Proof.lean): complete recurrence classification and existence in Lean.
  The declaration `LucasSum.lucas_sum_permutation_unique_iff` covers every
  positive n. The functions p,q in `Good` preserve [1,n] and are mutually
  inverse on it. Outside [1,n] their values are ignored, and uniqueness is
  pointwise within [1,n].
- Replay with Lean 4.33.1, no Mathlib needed:
  `lean -DwarningAsError=true Proof.lean`. The file prints the axiom audit.
- [MIT license](LICENSE) applies to this folder.

Verified Proof.lean SHA-256: `39814ce3d3dd14a53f9e191d271633cb4a12ac2db2e590f4c8507aee12610d63`.
