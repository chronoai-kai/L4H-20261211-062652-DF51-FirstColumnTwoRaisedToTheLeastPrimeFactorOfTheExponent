import Mathlib

-- Source eq. (works): m is admissible for (n,k) when k^x m^y = c^n with c ≥ 1, 1 ≤ x,y < n.
def kageyAdm (n k m : ℕ) : Prop :=
  ∃ x y c : ℕ, 1 ≤ x ∧ x < n ∧ 1 ≤ y ∧ y < n ∧ 1 ≤ c ∧ k ^ x * m ^ y = c ^ n

-- Source definition of T(n,k): the least integer m > k admissible for (n,k) (A343881).
noncomputable def kageyT (n k : ℕ) : ℕ :=
  sInf {m : ℕ | k < m ∧ kageyAdm n k m}

-- Proposition (first column): T(n,1) = 2^ℓ with ℓ the least prime divisor of n ≥ 2.
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → kageyT n 1 = 2 ^ n.minFac
