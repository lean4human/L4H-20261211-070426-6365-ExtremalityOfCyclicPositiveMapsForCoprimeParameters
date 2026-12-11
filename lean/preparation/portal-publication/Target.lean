import Mathlib

open Matrix
open scoped BigOperators ComplexOrder

def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, 1 ≤ k → k < n → Nat.gcd n k = 1 →
    let M := Matrix (Fin n) (Fin n) ℂ
    let diagProjection : M →ₗ[ℂ] M :=
      (Matrix.diagonalLinearMap (Fin n) ℂ ℂ) ∘ₗ
        (Matrix.diagLinearMap (Fin n) ℂ ℂ)
    let shift : M :=
      Matrix.of fun i j : Fin n => if i.val = (j.val + 1) % n then 1 else 0
    let tau : M →ₗ[ℂ] M :=
      ((n : ℂ) - (k : ℂ)) • diagProjection +
        (∑ d ∈ Finset.Icc 1 k,
          diagProjection ∘ₗ
            ((LinearMap.mulLeft ℂ (shift ^ d)) ∘ₗ
              (LinearMap.mulRight ℂ ((shift ^ d)ᴴ)))) -
        LinearMap.id
    let isPositive : (M →ₗ[ℂ] M) → Prop :=
      fun map => ∀ X : M, X.PosSemidef → (map X).PosSemidef
    tau ≠ 0 ∧ isPositive tau ∧
      ∀ B C : M →ₗ[ℂ] M, isPositive B → isPositive C → B + C = tau →
        ∃ b c : ℝ, 0 ≤ b ∧ 0 ≤ c ∧
          B = (b : ℂ) • tau ∧ C = (c : ℂ) • tau
