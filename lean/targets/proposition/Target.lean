import Mathlib

open scoped BigOperators Matrix

def wishpool_target_prop : Prop :=
  let spectralNorm := fun (n : ℕ) (A : Matrix (Fin n) (Fin n) ℂ) =>
    sSup {r : ℝ | ∃ x : Fin n → ℂ,
      (∑ i, ‖x i‖ ^ 2) ≤ 1 ∧
      r = Real.sqrt (∑ i : Fin n, ‖∑ j : Fin n, A i j * x j‖ ^ 2)}
  let IsUnitary := fun (n : ℕ) (U : Matrix (Fin n) (Fin n) ℂ) =>
    Uᴴ * U = 1
  ∀ N : (n : ℕ) → Matrix (Fin n) (Fin n) ℂ → ℝ,
    (∀ (n : ℕ), 1 ≤ n →
      (∀ A : Matrix (Fin n) (Fin n) ℂ,
        0 ≤ N n A ∧ (N n A = 0 ↔ A = 0) ∧
          (A.rank = 1 → N n A = spectralNorm n A)) ∧
      (∀ A B : Matrix (Fin n) (Fin n) ℂ, N n (A + B) ≤ N n A + N n B) ∧
      (∀ (z : ℂ) (A : Matrix (Fin n) (Fin n) ℂ), N n (z • A) = ‖z‖ * N n A) ∧
      (∀ U V A : Matrix (Fin n) (Fin n) ℂ,
        IsUnitary n U → IsUnitary n V → N n (U * A * V) = N n A)) →
    ∃ c : ℝ, 1 ≤ c ∧
      ∀ (n : ℕ), 1 ≤ n → ∀ G : Matrix (Fin n) (Fin n) ℂ, G.rank = 2 →
        ∃ σ : Equiv.Perm (Fin n),
          let cost := fun (W : Matrix (Fin n) (Fin n) ℂ) =>
            N n (fun i j => W i j * G i j)
          (∀ τ : Equiv.Perm (Fin n), cost (σ.permMatrix ℂ) ≤ cost (τ.permMatrix ℂ)) ∧
          (∀ W : Matrix (Fin n) (Fin n) ℂ, IsUnit W.det →
            cost (σ.permMatrix ℂ) ≤ c * (spectralNorm n (W⁻¹) * cost W))
