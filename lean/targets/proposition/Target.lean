import Mathlib

open scoped BigOperators

universe u

def Sahas2015.wordFactor {α : Type u} (w : ℕ → α) (n i : ℕ) : Fin n → α :=
  fun j => w (i + j)

/-- Every finite source word occurs as a contiguous factor. -/
def Sahas2015.UniversalInput {α : Type u} (w : ℕ → α) : Prop :=
  ∀ v : List α, ∃ i : ℕ, List.ofFn (Sahas2015.wordFactor w v.length i) = v

/-- Concatenation of finite codewords with unbounded cumulative lengths. -/
def Sahas2015.IsMorphicImage {α : Type u} (w : ℕ → α) (φ : α → List ℤ)
    (y : ℕ → ℤ) : Prop :=
  ∃ b : ℕ → ℕ,
    b 0 = 0 ∧
    Monotone b ∧
    (∀ i : ℕ, b (i + 1) = b i + (φ (w i)).length) ∧
    (∀ N : ℕ, ∃ i : ℕ, N < b i) ∧
    (∀ (i j : ℕ) (h : j < (φ (w i)).length),
      y (b i + j) = (φ (w i)).get ⟨j, h⟩)

def Sahas2015.factorSum (y : ℕ → ℤ) (n i : ℕ) : ℤ :=
  ∑ j : Fin n, y (i + j)

def Sahas2015.sumSet (y : ℕ → ℤ) (n : ℕ) : Set ℤ :=
  {z | ∃ i : ℕ, Sahas2015.factorSum y n i = z}

noncomputable def Sahas2015.additiveComplexity (y : ℕ → ℤ) (n : ℕ) : ℕ :=
  (Sahas2015.sumSet y n).ncard

/-- The first further question in A30, in the universal-input morphism formulation. -/
def wishpool_target_prop : Prop :=
  ∃ (α : Type u) (_ : Fintype α) (_ : Nonempty α)
    (w : ℕ → α) (φ : α → List ℤ) (y : ℕ → ℤ),
    Sahas2015.UniversalInput w ∧
    Sahas2015.IsMorphicImage w φ y ∧
    ∃ k : ℕ, 0 < k ∧ ∀ n : ℕ, 0 < n → Sahas2015.additiveComplexity y n = 2 * k
