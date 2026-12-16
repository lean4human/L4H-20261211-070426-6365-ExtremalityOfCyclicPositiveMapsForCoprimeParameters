import Target

open Matrix
open scoped BigOperators ComplexOrder

private abbrev M3 := Matrix (Fin 3) (Fin 3) ℂ

private def shiftThree : M3 :=
  Matrix.of fun i j : Fin 3 => if i.val = (j.val+1)%3 then 1 else 0

private def diagThree : M3 →ₗ[ℂ] M3 :=
  (Matrix.diagonalLinearMap (Fin 3) ℂ ℂ) ∘ₗ (Matrix.diagLinearMap (Fin 3) ℂ ℂ)

private def tauThree : M3 →ₗ[ℂ] M3 :=
  ((3:ℂ)-(2:ℂ)) • diagThree +
    (∑ d ∈ Finset.Icc 1 (2:ℕ),
      diagThree ∘ₗ ((LinearMap.mulLeft ℂ (shiftThree^d)) ∘ₗ
        (LinearMap.mulRight ℂ ((shiftThree^d)ᴴ)))) - LinearMap.id

private def pairMatrix (a b : Fin 3) : M3 :=
  Matrix.of fun i j => if i=a ∧ j=b then 1 else if i=b ∧ j=a then -1 else 0

private def pairMap (a b : Fin 3) : M3 →ₗ[ℂ] M3 :=
  (LinearMap.mulLeft ℂ (pairMatrix a b)) ∘ₗ
  (LinearMap.mulRight ℂ ((pairMatrix a b)ᴴ)) ∘ₗ
  (Matrix.transposeLinearEquiv (Fin 3) (Fin 3) ℂ ℂ).toLinearMap

private theorem pairMap_apply (a b : Fin 3) (X : M3) :
    pairMap a b X = pairMatrix a b * Xᵀ * (pairMatrix a b)ᴴ := by
  change pairMatrix a b * (Xᵀ*(pairMatrix a b)ᴴ) = _
  exact (mul_assoc _ _ _).symm

private theorem pairMap_positive (a b : Fin 3) (X : M3) (hX : X.PosSemidef) :
    (pairMap a b X).PosSemidef := by
  rw [pairMap_apply]
  exact hX.transpose.mul_mul_conjTranspose_same _

private theorem shift_three_cube_powers (X : M3) :
    tauThree X = (Matrix.trace X) • (1:M3)-X := by
  have hd : Finset.Icc 1 (2:ℕ) = {1,2} := by decide
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [tauThree,hd,diagThree,shiftThree,pow_two,
      Matrix.mul_apply,Fin.sum_univ_three,Matrix.trace,Complex.ext_iff] <;> (try ring) <;> trivial

private theorem reduction_decomposition :
    pairMap 0 1 + (pairMap 0 2 + pairMap 1 2) = tauThree := by
  ext X i j
  rw [LinearMap.add_apply,LinearMap.add_apply,shift_three_cube_powers]
  simp only [Matrix.add_apply,pairMap_apply]
  fin_cases i <;> fin_cases j <;>
    simp [pairMatrix,Matrix.mul_apply,Fin.sum_univ_three,Matrix.trace] <;> ring

private def sampleThree : M3 := Matrix.of (fun i _ => if i=0 then 1 else 0)

private theorem pairMap_not_proportional (c : ℂ) : pairMap 0 1 ≠ c • tauThree := by
  intro he
  have h₁ := congrArg (fun L : M3 →ₗ[ℂ] M3 => L sampleThree 0 2) he
  simp [pairMap_apply,shift_three_cube_powers,sampleThree,pairMatrix,Matrix.mul_apply] at h₁
  subst c
  have h₂ := congrArg (fun L : M3 →ₗ[ℂ] M3 => L sampleThree 0 1) he
  simp [pairMap_apply,sampleThree,pairMatrix,Matrix.mul_apply] at h₂

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have H := h 3 2 (by decide) (by decide) (by decide)
  change tauThree ≠ 0 ∧ (∀ X : M3, X.PosSemidef → (tauThree X).PosSemidef) ∧ _ at H
  have hA : ∀ X : M3, X.PosSemidef → (pairMap 0 1 X).PosSemidef := pairMap_positive 0 1
  have hB : ∀ X : M3, X.PosSemidef → ((pairMap 0 2+pairMap 1 2) X).PosSemidef := by
    intro X hX
    rw [LinearMap.add_apply]
    exact (pairMap_positive 0 2 X hX).add (pairMap_positive 1 2 X hX)
  obtain ⟨a,b,ha,hb,hab,hbb⟩ := H.2.2 (pairMap 0 1) (pairMap 0 2 + pairMap 1 2)
    hA hB reduction_decomposition
  exact pairMap_not_proportional (a:ℂ) hab
