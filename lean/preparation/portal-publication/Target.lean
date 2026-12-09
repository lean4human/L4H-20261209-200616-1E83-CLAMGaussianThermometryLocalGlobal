import Mathlib.Analysis.SpecialFunctions.Artanh
import Mathlib.Analysis.Matrix.Order
import Mathlib.LinearAlgebra.SymplecticGroup

open scoped ComplexOrder MatrixOrder

/-- Hyperbolic cotangent in the thermal covariance formula. -/
noncomputable def GaussianThermometry.thermalCoth (x : ℝ) : ℝ :=
  Real.cosh x / Real.sinh x

/-- The temperature derivative ν' = (ω / 2T²)(ν² − 1). -/
noncomputable def GaussianThermometry.thermalNuDeriv (ω T : ℝ) : ℝ := (ω / (2 * T ^ 2)) * (GaussianThermometry.thermalCoth (ω / (2 * T)) ^ 2 - 1)

/-- The block-diagonal covariance σ = ⊕ νₖ I₂. -/
noncomputable def GaussianThermometry.thermalCov {m : ℕ} (ω : Fin m → ℝ) (T : ℝ) : Matrix (Fin (2 * m)) (Fin (2 * m)) ℝ :=
  fun i j => if i = j then GaussianThermometry.thermalCoth (ω ((Fin.cast (Nat.mul_comm 2 m) i).divNat) / (2 * T)) else 0

/-- The derivative ∂Tσ = ⊕ νₖ' I₂. -/
noncomputable def GaussianThermometry.thermalCovDeriv {m : ℕ} (ω : Fin m → ℝ) (T : ℝ) : Matrix (Fin (2 * m)) (Fin (2 * m)) ℝ :=
  fun i j => if i = j then GaussianThermometry.thermalNuDeriv (ω ((Fin.cast (Nat.mul_comm 2 m) i).divNat)) T else 0

/-- A Gaussian measurement covariance obeys σᴹ + iΩ ⪰ 0. -/
def GaussianThermometry.IsGaussianMeasurementCov {m : ℕ}
    (σM : Matrix (Fin (2 * m)) (Fin (2 * m)) ℝ) : Prop :=
  σM.IsSymm ∧ ((σM.map Complex.ofReal) + Complex.I • ((-Matrix.J (Fin m) ℂ).submatrix
    (fun i : Fin (2 * m) => if i.val % 2 = 0 then
      Sum.inl ((Fin.cast (Nat.mul_comm 2 m) i).divNat)
    else Sum.inr ((Fin.cast (Nat.mul_comm 2 m) i).divNat))
    (fun i : Fin (2 * m) => if i.val % 2 = 0 then
      Sum.inl ((Fin.cast (Nat.mul_comm 2 m) i).divNat)
    else Sum.inr ((Fin.cast (Nat.mul_comm 2 m) i).divNat)))).PosSemidef

/-- The covariance Fisher information, Eq. (36) with zero displacement. -/
noncomputable def GaussianThermometry.fisherC {n : ℕ}
    (σ d σM : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  (1 / 2) * Matrix.trace (((σ + σM)⁻¹ * d) ^ 2)

/-- The direct sum of arbitrary single-mode measurement covariances. -/
noncomputable def GaussianThermometry.localCov {m : ℕ} (M : Fin m → Matrix (Fin 2) (Fin 2) ℝ) :
    Matrix (Fin (2 * m)) (Fin (2 * m)) ℝ :=
  fun i j => if (Fin.cast (Nat.mul_comm 2 m) i).divNat =
      (Fin.cast (Nat.mul_comm 2 m) j).divNat then
    M ((Fin.cast (Nat.mul_comm 2 m) i).divNat)
      ⟨i.val % 2, Nat.mod_lt _ (by decide)⟩ ⟨j.val % 2, Nat.mod_lt _ (by decide)⟩
  else 0

/-- The supremum over block-diagonal covariances with physical single-mode blocks. -/
noncomputable def GaussianThermometry.localFisher {m : ℕ} (ω : Fin m → ℝ) (T : ℝ) : ℝ :=
  sSup {f | ∃ M : Fin m → Matrix (Fin 2) (Fin 2) ℝ,
    (∀ k, GaussianThermometry.IsGaussianMeasurementCov (m := 1) (M k)) ∧
      f = GaussianThermometry.fisherC (GaussianThermometry.thermalCov ω T) (GaussianThermometry.thermalCovDeriv ω T) (GaussianThermometry.localCov M)}

/-- The local upper bound in Eq. (47) of arXiv:2110.02098v4. -/
def wishpool_target_prop : Prop :=
  ∀ m (ω : Fin m → ℝ) (T : ℝ), (∀ k, 0 < ω k) → 0 < T →
    ∀ σM : Matrix (Fin (2 * m)) (Fin (2 * m)) ℝ, GaussianThermometry.IsGaussianMeasurementCov σM →
      GaussianThermometry.fisherC (GaussianThermometry.thermalCov ω T) (GaussianThermometry.thermalCovDeriv ω T) σM ≤ GaussianThermometry.localFisher ω T
