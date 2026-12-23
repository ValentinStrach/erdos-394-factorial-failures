# Lean: failures of Erdős 394 (n! variant) read modulo M!

Built on N. F. Martini's library `Erdos394Gap` (https://github.com/rolottr/erdos-394-factorial-gap, commit 8550ea4, Apache 2.0, Lean 4.37.0, Mathlib v4.37.0). Martini's files are not copied here.

- `Cert.lean`: general certificate (pair `(j, s)` at a residue modulo `M!`), soundness `fails_of_cert`, lower density from a count `many_failures`, kernel-friendly counter `cnt`.
- `Six.lean`: 87 certified residues modulo 6! (Martini's 29/240 recovered).
- `Eight.lean`, `Main.lean`: 7416 residues modulo 8!, 40 kernel blocks of 1024; `failures_density_103_560`.
- `Nine.lean`, `MainNine.lean`: 76022 residues modulo 9!, 355 blocks of 1024; `failures_density_38011_181440`: for every x there is a set F of failures below x with 38011·x ≤ 181440·|F| + 38011·2·9!.
- `mk.py`, `gen.py`: generators of the block files (`python3 mk.py 9 1024 nine`).
- `Axioms.lean`, `Axioms9.lean`: `#print axioms`; result propext, Classical.choice, Quot.sound only. `nine_build.log`: build log (1435 s on 4 cores).

Reproduce: clone Martini's repository at 8550ea4, copy these `.lean` files into a folder `Pem394/`, add `[[lean_lib]] name = "Pem394"` to `lakefile.toml`, run `lake exe cache get`, `lake build Pem394.MainNine` and `lake env lean Axioms9.lean`.

Limit: the kernel decides about 40 000 residues in 95 s, so 10! would take hours; larger moduli need a verified version of the prime-by-prime count, not written.
