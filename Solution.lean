module

public import Mathlib
public import AbcCond.Erdos462RH

/-!
# Proof of the theorem of `Challenge.lean`

`AbcCond.Erdos462.erdos_462_of_riemannHypothesis`, through the library `RHShortPrimes`.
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
  AbcCond.Erdos462.erdos_462_of_riemannHypothesis hRH

end Erdos462
