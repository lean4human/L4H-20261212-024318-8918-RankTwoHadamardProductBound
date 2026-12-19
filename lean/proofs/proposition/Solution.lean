import Target
import UnitaryNorm

open Matrix ZhangLiRankTwo
open scoped Matrix.Norms.L2Operator Matrix

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  dsimp only at h
  have hh := h (fun _ A => ‖A‖)
  have hnorm : ∀ n : ℕ, 1 ≤ n →
      (∀ A : Matrix (Fin n) (Fin n) ℂ, 0 ≤ ‖A‖ ∧ (‖A‖ = 0 ↔ A = 0) ∧
        (A.rank = 1 → ‖A‖ = frozenSpectral A)) ∧
      (∀ A B : Matrix (Fin n) (Fin n) ℂ, ‖A+B‖ ≤ ‖A‖+‖B‖) ∧
      (∀ (z : ℂ) (A : Matrix (Fin n) (Fin n) ℂ), ‖z • A‖ = ‖z‖ * ‖A‖) ∧
      (∀ U V A : Matrix (Fin n) (Fin n) ℂ, Uᴴ*U=1 →
        Vᴴ*V=1 → ‖U*A*V‖=‖A‖) := by
    intro n _
    exact ⟨fun A => ⟨norm_nonneg A,norm_eq_zero,fun _ => (frozenSpectral_eq A).symm⟩,
      norm_add_le,norm_smul,unitary_norm_mul⟩
  obtain ⟨c,hc,hcAll⟩ := hh hnorm
  have hcpos : 0 < c := by linarith
  obtain ⟨n,hn,W,G,hW₁,_,hG,_,hsmall,hperm⟩ := counterexample_fin c⁻¹ (by positivity)
  obtain ⟨σ,_,hσ⟩ := hcAll n hn G hG
  have hl := hperm σ
  have hu := hσ W (unitary_det W hW₁)
  change ‖σ.permMatrix ℂ ⊙ G‖ ≤ c * (frozenSpectral W⁻¹ * ‖W ⊙ G‖) at hu
  have : Nonempty (Fin n) := ⟨⟨0,hn⟩⟩
  rw [frozenSpectral_eq,unitary_inverse_norm W hW₁,one_mul] at hu
  have hlt := mul_lt_mul_of_pos_left hsmall hcpos
  rw [mul_inv_cancel₀ hcpos.ne'] at hlt
  linarith
