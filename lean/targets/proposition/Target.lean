import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder Kronecker
open Kronecker Matrix

abbrev WassersteinComplexity.Mat (d : ℕ) := Matrix (Fin d) (Fin d) ℂ
abbrev WassersteinComplexity.Map (d : ℕ) := WassersteinComplexity.Mat d →ₗ[ℂ] WassersteinComplexity.Mat d

/-- The map Φ ⊗ id on matrices with joint index (system, auxiliary system). -/
noncomputable def WassersteinComplexity.amplify {d : ℕ} (Φ : WassersteinComplexity.Map d) (n : ℕ) :
    Matrix (Fin d × Fin n) (Fin d × Fin n) ℂ →ₗ[ℂ]
      Matrix (Fin d × Fin n) (Fin d × Fin n) ℂ :=
  let basis := Module.Basis.tensorProduct
    (Matrix.stdBasis ℂ (Fin d) (Fin d)) (Matrix.stdBasis ℂ (Fin n) (Fin n))
  let tensorMap := LinearMap.toMatrix basis basis
    (TensorProduct.map Φ (LinearMap.id : WassersteinComplexity.Map n))
  let reindex := Equiv.prodProdProdComm (Fin d) (Fin d) (Fin n) (Fin n)
  let jointBasis := Matrix.stdBasis ℂ (Fin d × Fin n) (Fin d × Fin n)
  Matrix.toLin jointBasis jointBasis (Matrix.reindex reindex reindex tensorMap)

/-- A quantum channel is completely positive and trace preserving. -/
def WassersteinComplexity.IsCPTP {d : ℕ} (Φ : WassersteinComplexity.Map d) : Prop :=
  (∀ n : ℕ, ∀ ⦃x : Matrix (Fin d × Fin n) (Fin d × Fin n) ℂ⦄,
      x.PosSemidef → (WassersteinComplexity.amplify Φ n x).PosSemidef) ∧
    ∀ x, (Φ x).trace = x.trace

def WassersteinComplexity.IsState {ι : Type} [Fintype ι] [DecidableEq ι]
    (ρ : Matrix ι ι ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- Couplings on the system and its dual, as in equation (7). -/
noncomputable def WassersteinComplexity.couplings {d : ℕ} (ρ ω : WassersteinComplexity.Mat d) :
    Set (Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) :=
  {π | WassersteinComplexity.IsState π ∧
    (fun i j => ∑ b, π (i, b) (j, b)) = ω ∧
    (fun i j => ∑ a, π (a, i) (a, j)) = ρ.transpose}

noncomputable def WassersteinComplexity.cost {d k : ℕ} (A : Fin k → WassersteinComplexity.Mat d)
    (π : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : ℝ :=
  ∑ j, let B := A j ⊗ₖ 1 - 1 ⊗ₖ (A j).transpose
       RCLike.re (B * π * B).trace

/-- The squared transport cost in equation (10). -/
noncomputable def WassersteinComplexity.D2 {d k : ℕ} (A : Fin k → WassersteinComplexity.Mat d)
    (ρ ω : WassersteinComplexity.Mat d) : ℝ :=
  sInf (WassersteinComplexity.cost A '' WassersteinComplexity.couplings ρ ω)

/-- The self-cost-corrected divergence in equation (13). -/
noncomputable def WassersteinComplexity.divergence {d k : ℕ} (A : Fin k → WassersteinComplexity.Mat d)
    (ρ ω : WassersteinComplexity.Mat d) : ℝ :=
  Real.sqrt (WassersteinComplexity.D2 A ρ ω -
    (WassersteinComplexity.D2 A ρ ρ + WassersteinComplexity.D2 A ω ω) / 2)

/-- The channel complexity from equation (37), expressed by a supremum. -/
noncomputable def WassersteinComplexity.CW {d k : ℕ}
    (A : Fin k → WassersteinComplexity.Mat d) (Φ : WassersteinComplexity.Map d) : ℝ :=
  sSup {x | ∃ ρ, WassersteinComplexity.IsState ρ ∧
    x = WassersteinComplexity.divergence A ρ (Φ ρ)}

/-- The convexity assertion posed in the last sentence of §5.1. -/
def wishpool_target_prop : Prop :=
  ∀ (d k : ℕ) (A : Fin k → WassersteinComplexity.Mat d),
    (∀ j, (A j).IsHermitian) →
    ∀ (Φ₁ Φ₂ : WassersteinComplexity.Map d),
      WassersteinComplexity.IsCPTP Φ₁ → WassersteinComplexity.IsCPTP Φ₂ →
      ∀ s : ℝ, 0 ≤ s → s ≤ 1 →
        WassersteinComplexity.CW A (s • Φ₁ + (1 - s) • Φ₂) ≤
          s * WassersteinComplexity.CW A Φ₁ + (1 - s) * WassersteinComplexity.CW A Φ₂
