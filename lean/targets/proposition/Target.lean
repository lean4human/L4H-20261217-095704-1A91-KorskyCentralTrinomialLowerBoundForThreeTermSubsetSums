import Mathlib

/-- Three subset sums in arithmetic progression must have the same value.
The subsets may be empty. -/
def erdosSarkozySubsetSumsThreeAPFree (A : Finset ℕ) : Prop :=
  ∀ S T U : Finset ℕ,
    S ⊆ A → T ⊆ A → U ⊆ A →
    S.sum id + U.sum id = 2 * T.sum id →
    S.sum id = T.sum id ∧ T.sum id = U.sum id

/-- The least upper endpoint allowing an admissible set of size `n`. -/
noncomputable def erdosSarkozyThreeAPThreshold (n : ℕ) : ℕ :=
  sInf {N : ℕ | ∃ A : Finset ℕ,
    A.card = n ∧ A ⊆ Finset.Icc 1 N ∧ erdosSarkozySubsetSumsThreeAPFree A}

/-- The coefficient of degree `j` in the `j`th power of the trinomial. -/
noncomputable def korskyCentralTrinomialCoefficient (j : ℕ) : ℕ :=
  ((1 + Polynomial.X + Polynomial.X ^ 2 : Polynomial ℕ) ^ j).coeff j

/-- Samuel Korsky, arXiv:2606.24139v1, Theorem 1.1, inequality (1.3). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (korskyCentralTrinomialCoefficient n - 1) / 2 +
        Finset.sum (Finset.range n) korskyCentralTrinomialCoefficient ≤
      erdosSarkozyThreeAPThreshold n
