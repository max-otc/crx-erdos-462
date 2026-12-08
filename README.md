# Erdős Problem #462 under the Riemann hypothesis

**Credit.** The literal statement was proved earlier: modulo RH by Mori (Zenodo, 14 Nov 2026) and in Lean on Left to Solve (`Erdos462.erdos_462.R1.H2`, merged 26 Nov 2026). Lean proofs that RH gives primes in short intervals were also public before this repository: google-deepmind/cryptids (RH ⇒ |ψ(x) − x| ≤ (7/8)√x (log x)², 9 Oct 2026) and ChironTheCentaur/rh-lab-littlewood-mod4 (`LeanClassics/Cramer.lean`, a prime in (x, x + C√x log x], 26 Nov 2026). Under the Riemann hypothesis every interval `[x, x + C √x log x]` with `x` large contains a prime (H. Cramér, 1920); von Koch's bound `ψ(x) = x + O(√x (log x)²)` (1901) gives the length `C √x (log x)²` used here. L. Alpöge's Lean development [leanprover-community/riemann-hypothesis](https://github.com/leanprover-community/riemann-hypothesis) proves Mathlib's `RiemannHypothesis`. The analytic input is from [Tau Ceti](https://github.com/TauCetiProject/TauCeti) (commit `1fb0789b`): the first Riesz explicit formula for ζ, its bound under a zero-free half-plane, and zero counts in unit height bands. Mathlib supplies Chebyshev's functions, the bound `ψ - θ = O(√x)` (`Chebyshev.psi_sub_theta_le_mul_sqrt`), harmonic numbers and the mean value inequality. This repository adds a Lean 4 proof of #462 from the Riemann hypothesis, through the library `RHShortPrimes`.

**Statement.** Erdős Problem #462, copied verbatim from formal-conjectures (`ErdosProblems/462.lean`, commit `f606af1`) as `FC_erdos_462`: there are `C, c > 0` with `c ≤ Σ_{x ≤ n ≤ x + C √x (log x)²} minFac(n) / n` for all large `x`. In this literal reading the sum runs over every `n` in the interval, primes included, and a prime contributes `1`. The reading over composite `n` only (Zhang, arXiv:2608.24930) is treated by Henriksson (Zenodo, 21 Nov 2026; Palomar PALOMAR-2026-12-04-000094, built on Alpöge's proof); this repository proves nothing about it.

**Hypothesis.** Mathlib's `RiemannHypothesis`, as an argument. The repository does not import Alpöge's proof.

**Theorems:**

| Theorem | Statement | Axioms |
|---|---|---|
| `RHShortPrimes.exists_prime_short_interval_nat` | `RiemannHypothesis → ∃ C > 0, ∀ᶠ x : ℕ, ∃ p, p.Prime ∧ x ≤ p ∧ p ≤ x + C √x (log x)²` | propext, Classical.choice, Quot.sound |
| `AbcCond.Erdos462.erdos_462_of_primesInShortIntervals` | `PrimesInShortIntervals → FC_erdos_462` | propext, Classical.choice, Quot.sound |
| `AbcCond.Erdos462.erdos_462_of_riemannHypothesis` | `RiemannHypothesis → FC_erdos_462` | propext, Classical.choice, Quot.sound |

**Files.** `AbcCond/Erdos462.lean` (statement and the step from primes in short intervals), `AbcCond/Erdos462RH.lean` (the step from the Riemann hypothesis), `RHShortPrimes/` (the library, also published as `rh-short-primes`).

**Build.** Lean v4.37.0-rc1, Mathlib `31ce06ea`, Tau Ceti `1fb0789b`:

    lake exe cache get
    LAKE_CONFIG=$PWD/lakefile.toml lake cache get --package TauCeti --service tauceti-public --repo TauCetiProject/TauCeti --mappings-only
    LAKE_CONFIG=$PWD/lakefile.toml lake build

**License.** Apache-2.0.

Max Guillabert (CRX), 8 December 2026.
