# JSP-000949 / Erdős Problem #1144 — solution intake

Date: 2026-09-18

## Target statement

JSP-000949 in TheJustinSunPrize/awards currently asks whether, almost surely,

limsup as N -> infinity of  (sum_{m <= N} f(m)) / sqrt(N)  equals +infinity,

for a random completely multiplicative Rademacher function.

Canonical problem page:
https://www.erdosproblems.com/1144

Prize catalog entry:
https://github.com/TheJustinSunPrize/awards/blob/main/problems/catalog-0901-1000.md#JSP-000949

## Complete resolution

Haozhe Gou and Max Wenqiang Xu prove in

**Large fluctuations of extended Rademacher random multiplicative functions**,
arXiv:2609.12940 (2026),

that for every fixed deterministic function V(x) -> infinity, almost surely there are arbitrarily large x for which

sum_{n <= x} f(n) >= sqrt(x) * (log log x)^(1/4) / V(x).

Source:
https://arxiv.org/abs/2609.12940

Their abstract explicitly states that this gives an affirmative answer to Erdős Problem #1144.

The implication to the exact JSP statement is immediate. Choose

V(x) = (log log x)^(1/8).

Then V(x) -> infinity, so their theorem gives arbitrarily large x with

(sum_{n <= x} f(n)) / sqrt(x) >= (log log x)^(1/8).

The right-hand side tends to +infinity. Hence, almost surely,

limsup as x -> infinity of (sum_{n <= x} f(n)) / sqrt(x) = +infinity.

Therefore JSP-000949 is solved affirmatively.

## Suggested catalog change

- Current status: Solved
- Proof contributors: Haozhe Gou; Max Wenqiang Xu.
- Publication details: add arXiv:2609.12940, *Large fluctuations of extended Rademacher random multiplicative functions* (2026).
- Lean proof: unchanged (No) unless a formal proof is later supplied.
- Eligibility and award fields remain for maintainer review.

## Duplicate audit

Immediately before preparing this intake, public PR and issue searches in TheJustinSunPrize/awards returned no matches for any of:

- JSP-000949
- Erdos 1144
- Erdős 1144
- 2609.12940
- Large fluctuations of extended Rademacher
- Haozhe Gou
- Max Wenqiang Xu

Thus no matching publicly searchable submission was present in the prize repository at the time of this intake. This statement does not purport to rule out private drafts or unpublished work.

## Attribution

This intake does not claim mathematical priority. The mathematical result is attributed to Haozhe Gou and Max Wenqiang Xu. The submitting account prepared the prize-record correspondence, duplicate audit, and the direct deduction from their stronger theorem to the exact JSP-000949 limsup statement.
