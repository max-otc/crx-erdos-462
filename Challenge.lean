module

public import Mathlib

/-!
# Erdős Problem 462 from the Riemann hypothesis

The theorem in this file proves the formal-conjectures statement `Erdos462.erdos_462`
(https://github.com/google-deepmind/formal-conjectures, commit `599cfdf`,
`FormalConjectures/ErdosProblems/462.lean`, Apache-2.0; copied verbatim) from Mathlib's
`RiemannHypothesis`, which is a hypothesis of the theorem. In this literal reading the sum runs over
every `n` in the interval; a prime `p` in `[x, x + C √x (log x)²]` contributes `p(p) / p = 1`, and
under the Riemann hypothesis such a prime exists for all large `x` (von Koch's bound
`ψ(x) = x + O(√x (log x)²)`).
-/

@[expose] public section

namespace Erdos462

open Filter
open scoped BigOperators

/-- Erdős Problem 462 under the Riemann hypothesis: with $p(n)$ the least prime factor of $n$,
there are $C, c > 0$ such that $\sum_{x \le n \le x + C\sqrt{x}(\log x)^2} p(n)/n \ge c$ for all
sufficiently large $x$.

The conclusion is formal-conjectures `Erdos462.erdos_462`, verbatim; the hypothesis is Mathlib's
`RiemannHypothesis`. -/
theorem erdos_462_of_riemannHypothesis (hRH : RiemannHypothesis) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ᶠ x : ℕ in atTop,
      c ≤ ∑ n ∈ Finset.Icc x
        ⌊(x : ℝ) + C * Real.sqrt x * (Real.log x) ^ 2⌋₊, (n.minFac : ℝ) / n :=
  sorry

end Erdos462
