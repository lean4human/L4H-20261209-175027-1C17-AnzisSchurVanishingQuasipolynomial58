import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.Fintype.Pi
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

universe u

def AnzisSchur58.coefficient {F : Type u} [Field F] {m : ℕ}
    (values : Fin m → F) (j : ℤ) : F :=
  if j = 0 then 1
  else if hj : 0 < j ∧ j.toNat - 1 < m then
    values ⟨j.toNat - 1, hj.2⟩
  else 0

noncomputable def AnzisSchur58.jacobiTrudiDet {F : Type u} [Field F] {r m : ℕ}
    (parts : Fin r → ℕ) (values : Fin m → F) : F :=
  Matrix.det (Matrix.of fun i j : Fin r =>
    AnzisSchur58.coefficient values ((parts i : ℤ) - (i.val : ℤ) + (j.val : ℤ)))

noncomputable def AnzisSchur58.zeroCount (F : Type u) [Field F] [Fintype F]
    {r : ℕ} (parts : Fin r → ℕ) (m : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter fun values : Fin m → F =>
    AnzisSchur58.jacobiTrudiDet parts values = 0).card

def wishpool_target_prop : Prop :=
  ∀ (r : ℕ) (hr : 0 < r) (parts : Fin r → ℕ),
    (∀ i, 0 < parts i) → Antitone parts →
    ∃ (k period : ℕ) (hperiod : 0 < period) (pieces : Fin period → Polynomial ℤ),
      0 < k ∧
        ∀ (F : Type u) [Field F] [Fintype F],
          let q := Fintype.card F
          let m := parts ⟨0, hr⟩ + r - 1
          let residue : Fin period := ⟨q % period, Nat.mod_lt q hperiod⟩
          (AnzisSchur58.zeroCount F parts m : ℤ) * (q : ℤ) ^ k =
            (pieces residue).eval (q : ℤ) * (q : ℤ) ^ m
