import Mathlib

open Filter
open scoped Topology

/-!
The integral and kernel definitions follow TrureTuring (Apache-2.0),
`D5/S3/Analytic/Fourier/ChorgeCosineRefutation.lean` at
`837f9c718ae0607cf45876459311ba4677717d22`.
-/

/-- The sum of the improper cosine integrals, indexed by the frequency number `n + 1`. -/
private noncomputable def cosineIntegralSeries (f : ℝ → ℂ) : ℂ :=
  ∑' n : ℕ, limUnder atTop (fun T : ℝ ↦
    ∫ t in (0 : ℝ)..T, f t * (Real.cos ((2 * Real.pi) * ((n : ℝ) + 1) * t) : ℂ))

/-- The power kernel in the series differentiated in (5.8). -/
private noncomputable def powerPair (w z : ℂ) (t : ℝ) : ℂ :=
  1 / ((t : ℂ) - Complex.I * w) ^ (2 * z + 1) +
    1 / ((t : ℂ) + Complex.I * w) ^ (2 * z + 1)

/-- The logarithmic kernel on the right-hand side of (5.8). -/
private noncomputable def logPair (k : ℕ) (w : ℂ) (t : ℝ) : ℂ :=
  Complex.log ((t : ℂ) - Complex.I * w) ^ k / ((t : ℂ) - Complex.I * w) +
    Complex.log ((t : ℂ) + Complex.I * w) ^ k / ((t : ℂ) + Complex.I * w)

/-- The final addend of (5.8), including its integer exponent at orders zero and one. -/
private noncomputable def printedAddend (k : ℕ) (w : ℂ) : ℂ :=
  (-2 : ℂ) ^ ((k : ℤ) - 2) / (Complex.I * w) *
    (Complex.log (-(Complex.I * w)) ^ k - Complex.log (Complex.I * w) ^ k)

/-- The right-half-plane extension of the printed identity proposed in §10(1). -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (w : ℂ), 0 < w.re →
    Tendsto (iteratedDeriv k (fun z ↦ cosineIntegralSeries (powerPair w z)))
      (𝓝[≠] (0 : ℂ))
      (𝓝 ((-2 : ℂ) ^ k * cosineIntegralSeries (logPair k w) + printedAddend k w))
