import Mathlib

open Matrix Filter
open scoped BigOperators ComplexOrder MatrixOrder Topology

/-- The tensor power in the basis of words of length `n`. -/
noncomputable def GroupInvariantPsi.tensorPower {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ) (n : ℕ) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ :=
  fun x y => ∏ j, A (x j) (y j)

/-- The uniform Haar average of tensor-power conjugates in Eq. (2.1). -/
noncomputable def GroupInvariantPsi.twirlPower {d : ℕ} {G : Type*} [Group G] [Fintype G]
    (u : G →* unitary (Matrix (Fin d) (Fin d) ℂ))
    (ρ : Matrix (Fin d) (Fin d) ℂ) (n : ℕ) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ :=
  (Fintype.card G : ℂ)⁻¹ • ∑ g : G,
    GroupInvariantPsi.tensorPower (u g : Matrix (Fin d) (Fin d) ℂ) n *
      GroupInvariantPsi.tensorPower ρ n *
      (GroupInvariantPsi.tensorPower (u g : Matrix (Fin d) (Fin d) ℂ) n).conjTranspose

/-- Real powers of positive definite matrices by spectral functional calculus. -/
noncomputable def GroupInvariantPsi.matrixPower {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℂ) (s : ℝ) : Matrix ι ι ℂ :=
  cfc (fun t : ℝ => t ^ s) A

/-- The finite-copy logarithmic trace overlap in §3. -/
noncomputable def GroupInvariantPsi.psiN {d : ℕ} {G : Type*} [Group G] [Fintype G]
    (u : G →* unitary (Matrix (Fin d) (Fin d) ℂ))
    (ρ₀ ρ₁ : Matrix (Fin d) (Fin d) ℂ) (n : ℕ) (s : ℝ) : ℝ :=
  Real.log (Matrix.trace
    (GroupInvariantPsi.matrixPower (GroupInvariantPsi.twirlPower u ρ₀ n) s *
      GroupInvariantPsi.matrixPower (GroupInvariantPsi.twirlPower u ρ₁ n) (1 - s))).re

/-- The limit in Eq. (3.1), with convergence required in the target. -/
noncomputable def GroupInvariantPsi.psi {d : ℕ} {G : Type*} [Group G] [Fintype G]
    (u : G →* unitary (Matrix (Fin d) (Fin d) ℂ))
    (ρ₀ ρ₁ : Matrix (Fin d) (Fin d) ℂ) (s : ℝ) : ℝ :=
  limUnder atTop (fun n : ℕ => GroupInvariantPsi.psiN u ρ₀ ρ₁ n s / (n : ℝ))

/-- The §7 differentiability assertion for finite groups and faithful states. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (G : Type) [Group G] [Fintype G]
    (u : G →* unitary (Matrix (Fin d) (Fin d) ℂ))
    (ρ₀ ρ₁ : Matrix (Fin d) (Fin d) ℂ),
    ρ₀.PosDef → Matrix.trace ρ₀ = 1 →
    ρ₁.PosDef → Matrix.trace ρ₁ = 1 →
    (∀ s ∈ Set.Ioo (0 : ℝ) 1,
      Tendsto (fun n : ℕ => GroupInvariantPsi.psiN u ρ₀ ρ₁ n s / (n : ℝ)) atTop
        (𝓝 (GroupInvariantPsi.psi u ρ₀ ρ₁ s))) →
    DifferentiableOn ℝ (GroupInvariantPsi.psi u ρ₀ ρ₁) (Set.Ioo 0 1)
