# Independent check: 43 has the property (23/12/2026)

Claim checked: Bitmatico, Zenodo 10.5281/zenodo.25569132 (23 December 2026, 14:00 UTC): for 3 ≤ n ≤ 120 the property t_k(n!) < t_(k−1)(n!) − 1 for all 2 ≤ k < n holds exactly for n = 3, 4, 5, 7, 9–13 and 43.

- `indep43.py` (written by us without reading their programs): for each prime p ≤ n, the good x = m − 1 satisfy v_p((x+k)!/x!) ≥ v_p(n!). For p^i > k the indicators [x mod p^i ≥ p^i − k] are nested, so the good x form a disjoint union of classes: full classes mod p^(L−1), or at most k classes just below a multiple of a power of p. The least m is found by a depth-first search over the Chinese remainder combinations, pruned by the fact that a lift of res mod Q is ≥ res. Run: `python3 indep43.py 43` (about 50 s), output `all43.txt` (k, t_k(43!), number of combinations).
- Result: the 41 values t_2(43!), …, t_42(43!) are equal to Bitmatico's, each is in the set (divisibility checked with integers), and t_k + 1 never works for k − 1, so 43 does not fail at any k. Tightest step: t_36 = 238, t_35 = 240.
- `prop.py`: the same program gives the list 3, 4, 5, 7, 9–13 for 3 ≤ n ≤ 30 (agreeing with Martini's Lean results up to 17).
- Not checked by us: n from 44 to 120, Bitmatico's density bounds and theorems. No Lean proof, no human review.
