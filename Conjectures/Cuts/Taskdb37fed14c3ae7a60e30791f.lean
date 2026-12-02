import Mathlib
import Main
import Conjectures.Goldbach.RhSchoenfeldPsi
import Conjectures.Goldbach.ExplicitPsiSubTheta
import Conjectures.Cuts.Task6a8e353356cd9be8910d6a57

namespace ExplicitMertensExp100

private theorem zeta_half_plane :
    ∀ s : ℂ, 1 / 2 < s.re → s ≠ 1 → riemannZeta s ≠ 0 := by
  intro s hs h₁ hz
  have hn : ¬ ∃ n : ℕ, s = -2 * (n + 1) := by
    rintro ⟨n, hn⟩
    have hr : s.re = -2 * ((n : ℝ) + 1) := by rw [hn]; norm_num [Complex.mul_re]
    linarith only [hr, hs, Nat.cast_nonneg (α := ℝ) n]
  exact hs.ne' (riemannHypothesis s hz hn h₁)

open Real

private theorem decay_at_one_hundred {x : ℝ} (hx : 0 < x) (hL : 100 ≤ log x) :
    2 * (log x) ^ 5 ≤ 0.001 * sqrt x := by
  let L := log x
  have hl : 0 ≤ L := (by norm_num : (0 : ℝ) ≤ 100).trans hL
  have hpower := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 100) hL 10
  let c : ℝ := 0.001 / (2 ^ 15 * (Nat.factorial 15 : ℝ))
  have hc : 0 ≤ c := by norm_num [c, Nat.factorial]
  have hcoef : (2 : ℝ) ≤ c * 100 ^ 10 := by norm_num [c, Nat.factorial]
  have hcoef' : (2 : ℝ) ≤ c * L ^ 10 :=
    hcoef.trans (mul_le_mul_of_nonneg_left hpower hc)
  have hseries := Real.pow_div_factorial_le_exp (L / 2) (div_nonneg hl (by norm_num)) 15
  have he : exp (L / 2) = sqrt x := by
    rw [Real.exp_half, show Real.exp L = x from Real.exp_log hx]
  rw [he] at hseries
  calc
    2 * L ^ 5 ≤ (c * L ^ 10) * L ^ 5 :=
      mul_le_mul_of_nonneg_right hcoef' (pow_nonneg hl 5)
    _ = 0.001 * ((L / 2) ^ 15 / (Nat.factorial 15 : ℝ)) := by
      dsimp only [c]
      norm_num [Nat.factorial]; ring
    _ ≤ 0.001 * sqrt x := mul_le_mul_of_nonneg_left hseries (by norm_num)

/-- The Schoenfeld bound and the prime-power contribution give the cubic theta
estimate already at the closed endpoint `exp 100`. -/
theorem theta_cubic_strong
    {x : ℝ} (hx : exp 100 ≤ x) :
    |Chebyshev.theta x - x| ≤ 0.001 * x / (log x) ^ 3 := by
  have hx₀ := (exp_pos (100 : ℝ)).trans_le hx
  have hx₁ : 101 ≤ x :=
    (show (101 : ℝ) ≤ exp 100 by linarith only [Real.add_one_le_exp (100 : ℝ)]).trans hx
  have hL := (Real.le_log_iff_exp_le hx₀).mpr hx
  have hl : 0 < log x := (by norm_num : (0 : ℝ) < 100).trans_le hL
  have hψ := Conjectures.Goldbach.RhSchoenfeldPsi zeta_half_plane x (by linarith only [hx₁])
  rw [Conjectures.Goldbach.ExplicitPsiSubTheta_aux.psi_sum_eq_chebyshev] at hψ
  have hψ' : |Chebyshev.psi x - x| ≤ sqrt x * (log x) ^ 2 :=
    hψ.trans (div_le_self (by positivity) (by linarith only [Real.pi_gt_three]))
  obtain ⟨hpower₀, hpower⟩ :=
    Conjectures.Goldbach.ExplicitPsiSubTheta_aux.bound (x := x) (by linarith only [hx₁])
  have hroot : x ^ (1 / 3 : ℝ) ≤ sqrt x := by
    rw [Real.sqrt_eq_rpow]
    exact Real.rpow_le_rpow_of_exponent_le (by linarith only [hx₁]) (by norm_num)
  have hlog4 : log 4 ≤ 3 := by
    linarith only [Real.log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 4)]
  have htri : |Chebyshev.theta x - Chebyshev.psi x| ≤ sqrt x * (log x) ^ 2 := by
    rw [abs_sub_comm, abs_of_nonneg hpower₀]
    calc
      _ ≤ _ := hpower
      _ ≤ 3 * sqrt x + (2 * sqrt x) * log x := by
        exact add_le_add (mul_le_mul_of_nonneg_right hlog4 (sqrt_nonneg x))
          (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hroot (by norm_num)) hl.le)
      _ = sqrt x * (3 + 2 * log x) := by ring
      _ ≤ sqrt x * (log x) ^ 2 := mul_le_mul_of_nonneg_left
        (by nlinarith only [hL, sq_nonneg (log x - 2)]) (sqrt_nonneg x)
  have hθ := (abs_sub_le (Chebyshev.theta x) (Chebyshev.psi x) x).trans
    (add_le_add htri hψ')
  apply (le_div_iff₀ (pow_pos hl 3)).mpr
  calc
    _ ≤ (sqrt x * (log x) ^ 2 + sqrt x * (log x) ^ 2) * (log x) ^ 3 :=
      mul_le_mul_of_nonneg_right hθ (pow_nonneg hl.le 3)
    _ = sqrt x * (2 * (log x) ^ 5) := by ring
    _ ≤ sqrt x * (0.001 * sqrt x) :=
      mul_le_mul_of_nonneg_left (decay_at_one_hundred hx₀ hL) (sqrt_nonneg x)
    _ = 0.001 * x := by
      rw [show sqrt x * (0.001 * sqrt x) = 0.001 * (sqrt x) ^ 2 by ring, Real.sq_sqrt hx₀.le]

theorem theta_cubic
    {x : ℝ} (hx : exp 100 ≤ x) :
    |Chebyshev.theta x - x| ≤ 0.085 * x / (log x) ^ 3 := by
  have hx₀ := (exp_pos (100 : ℝ)).trans_le hx
  have hL := (Real.le_log_iff_exp_le hx₀).mpr hx
  exact (theta_cubic_strong hx).trans
    (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right (by norm_num) hx₀.le)
      (pow_nonneg ((by norm_num : (0 : ℝ) ≤ 100).trans hL) 3))

open Real ExplicitReciprocalTail

private theorem endpoint_reciprocal {x : ℝ} (hx : 0 < x) (hL : 100 ≤ log x) :
    1 / x ≤ 2e-6 / log x := by
  have hp : 0 < log x := (by norm_num : (0 : ℝ) < 100).trans_le hL
  have h₄ := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 100) hL 4
  have hc : (500000 : ℝ) ≤ (log x) ^ 4 / 120 := by linarith only [h₄]
  have he := pow_div_factorial_le_exp (log x) hp.le 5
  rw [exp_log hx] at he
  have hd : (500000 : ℝ) * log x ≤ x := calc
    _ ≤ (log x) ^ 4 / 120 * log x := mul_le_mul_of_nonneg_right hc hp.le
    _ = (log x) ^ 5 / (Nat.factorial 5 : ℝ) := by norm_num [Nat.factorial]; ring
    _ ≤ x := he
  apply (div_le_div_iff₀ hx hp).2
  linarith only [hd]

theorem strict_bounds
    {x : ℝ} (hx : exp 100 < x) :
    log (log x) + mertensConstant - 2964e-9 / log x ≤ strictSum x ∧
    strictSum x ≤ log (log x) + mertensConstant + 6836e-9 / log x := by
  have hx₀ := (exp_pos (100 : ℝ)).trans hx
  have hL := (lt_log_iff_exp_lt hx₀).mpr hx
  have hp : 0 < log x := (by norm_num : (0 : ℝ) ≤ 100).trans_lt hL
  have hθ (t : ℝ) (ht : x ≤ t) :
      |Chebyshev.theta t - t| ≤ 1e-7 * t / log t := by
    have ht₀ := hx₀.trans_le ht
    have hLt := hL.le.trans (log_le_log hx₀ ht)
    have hpos : 0 < log t := (by norm_num : (0 : ℝ) < 100).trans_le hLt
    have hcoef : 0.001 ≤ 1e-7 * (log t)^2 := by
      linarith only [pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 100) hLt 2]
    calc
      _ ≤ 0.001 * t / (log t)^3 := theta_cubic_strong (hx.le.trans ht)
      _ ≤ (1e-7 * (log t)^2) * t / (log t)^3 :=
        div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hcoef ht₀.le) (pow_nonneg hpos.le 3)
      _ = 1e-7 * t / log t := by field_simp [hpos.ne']
  have hx₂ : (2 : ℝ) ≤ x := by linarith only [add_one_le_exp (100 : ℝ), hx]
  have htr := strict_transfer x 1e-7 hx₂ (by linarith only [hL]) (by norm_num) hθ
  have hmid : 3 * (1e-7 : ℝ) / (2 * (log x)^2) ≤ 1e-7 / log x := by
    apply (div_le_div_iff₀ (by positivity) hp).2
    nlinarith only [sq_nonneg (log x - 1), hL]
  have hbudget : (1e-7 : ℝ) / log x + 1e-7 / log x + 2e-6 / log x ≤
      2964e-9 / log x := by
    rw [← add_div, ← add_div]
    exact div_le_div_of_nonneg_right (by norm_num) hp.le
  have hlr := abs_le.mp (htr.trans ((add_le_add (add_le_add le_rfl hmid)
    (endpoint_reciprocal hx₀ hL.le)).trans hbudget))
  have hupper : (2964e-9 : ℝ) / log x ≤ 6836e-9 / log x :=
    div_le_div_of_nonneg_right (by norm_num) hp.le
  constructor <;> linarith only [hlr.1, hlr.2, hupper]

end ExplicitMertensExp100

theorem Conjectures.Cuts.Taskdb37fed14c3ae7a60e30791f :
    ∀ (x1 : ℝ), Real.exp (100 : ℝ) < x1 → Real.log (Real.log x1) + (Real.eulerMascheroniConstant + ∑' (x3 : Nat.Primes), (Real.log ((1 : ℝ) - (1 : ℝ) / (↑(↑x3 : ℕ) : ℝ)) + (1 : ℝ) / (↑(↑x3 : ℕ) : ℝ))) - 2964e-9 / Real.log x1 ≤ ∑ x3 ∈ Finset.range ⌈x1⌉₊ with Nat.Prime x3, (1 : ℝ) / (↑x3 : ℝ) ∧ ∑ x3 ∈ Finset.range ⌈x1⌉₊ with Nat.Prime x3, (1 : ℝ) / (↑x3 : ℝ) ≤ Real.log (Real.log x1) + (Real.eulerMascheroniConstant + ∑' (x3 : Nat.Primes), (Real.log ((1 : ℝ) - (1 : ℝ) / (↑(↑x3 : ℕ) : ℝ)) + (1 : ℝ) / (↑(↑x3 : ℕ) : ℝ))) + 6836e-9 / Real.log x1 := by
  intro x hx
  exact ExplicitMertensExp100.strict_bounds hx
