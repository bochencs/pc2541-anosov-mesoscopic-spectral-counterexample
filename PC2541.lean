import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-! One fixed test from moving tests. The sample space may change with the index.
The maps can be the energy-centered traces. No independence is used. -/

open Filter Topology MeasureTheory

namespace FixedTest

variable {E : Type*} [AddCommGroup E] [TopologicalSpace E]
variable {Ω : Type*} [MeasurableSpace Ω]

/-- Select an inverse semiclassical parameter from the two averaged bounds. -/
theorem selectParameter (μ : Measure Ω) [IsProbabilityMeasure μ]
    (M H : Ω → ℝ) (D : ℝ) (hd : 0 < D)
    (im : Integrable M μ) (ih : Integrable H μ) (hp : ∀ w, 0 ≤ H w)
    (hm : D ≤ ∫ w, M w ∂μ) (hh : (∫ w, H w ∂μ) ≤ 3*D) :
    ∃ w, D/2 ≤ M w ∧ H w ≤ 8*M w := by
  have good : ∃ w, 4*D ≤ 8*M w - H w := by
    by_contra! hn
    have q := integral_mono ((im.const_mul 8).sub ih)
      (integrable_const (μ := μ) (4*D)) (fun w => (hn w).le)
    change (∫ x, 8 * M x - H x ∂μ) ≤ ∫ _ : Ω, 4 * D ∂μ at q
    rw [integral_sub (im.const_mul 8) ih, integral_const_mul, integral_const,
      probReal_univ, one_smul] at q
    linarith
  obtain ⟨w, hw⟩ := good
  exact ⟨w, by linarith [hp w], by linarith⟩

/-- A bounded ratio between the supremum and mean square gives positive
energy mass above half the mean square. -/
theorem positiveMass (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Y : Ω → ℝ) (M K : ℝ) (hm : 0 < M) (hk : 0 < K)
    (iy : Integrable Y μ) (avg : (∫ w, Y w ∂μ) = M) (ub : ∀ w, Y w ≤ K^2*M)
    (hs : MeasurableSet {w | M/2 ≤ Y w}) :
    1/(2*K^2) ≤ μ.real {w | M/2 ≤ Y w} := by
  let A := {w | M/2 ≤ Y w}
  let c := fun _ : Ω => K^2*M
  have ic : Integrable (A.indicator c) μ := (integrable_const _).indicator hs
  have im := integrable_const (μ := μ) (M/2)
  have b : Y ≤ fun w => M/2 + A.indicator c w := by
    intro w
    change Y w ≤ M/2 + A.indicator c w
    by_cases h : w ∈ A
    · rw [Set.indicator_of_mem h]
      exact (ub w).trans (le_add_of_nonneg_left (by positivity))
    · rw [Set.indicator_of_notMem h, add_zero]
      exact le_of_not_ge h
  have q := integral_mono iy (im.add ic) b
  change (∫ x, Y x ∂μ) ≤ ∫ x, M/2 + A.indicator c x ∂μ at q
  rw [avg, integral_add im ic, integral_const, probReal_univ, one_smul,
    integral_indicator_const _ hs, smul_eq_mul] at q
  apply (div_le_iff₀ (by positivity : (0 : ℝ) < 2*K^2)).mpr
  apply le_of_mul_le_mul_right _ hm
  linarith

omit [TopologicalSpace E] in
theorem chooseIncrement (μ : Measure Ω) [IsProbabilityMeasure μ]
    (X : Ω → E →+ ℝ) (p g : E) (t δ : ℝ)
    (h : 2 * δ ≤ μ.real {w | t < |X w g|}) :
    ∃ q : E, (q = p + g ∨ q = p - g) ∧ δ ≤ μ.real {w | t < |X w q|} := by
  let A := {w | t < |X w (p + g)|}
  let B := {w | t < |X w (p - g)|}
  have inc : {w | t < |X w g|} ⊆ A ∪ B := by
    intro w hw
    change t < |X w g| at hw
    change t < |X w (p + g)| ∨ t < |X w (p - g)|
    rw [map_add, map_sub]
    by_contra! hn
    rcases lt_abs.mp hw with hp | hp
    · linarith [(abs_le.mp hn.1).2, (abs_le.mp hn.2).1]
    · linarith [(abs_le.mp hn.1).1, (abs_le.mp hn.2).2]
  have hb : 2 * δ ≤ μ.real A + μ.real B :=
    h.trans ((measureReal_mono inc).trans (measureReal_union_le A B))
  by_cases ha : δ ≤ μ.real A
  · exact ⟨_, Or.inl rfl, ha⟩
  · exact ⟨p - g, Or.inr rfl, show δ ≤ μ.real B by linarith⟩

theorem fixedTest {S : ℕ → Type*} [∀ n, MeasurableSpace (S n)]
    (μ : ∀ n, Measure (S n)) [∀ n, IsProbabilityMeasure (μ n)]
    (X : ∀ n, S n → E →+ ℝ) (hc : ∀ n w, Continuous (X n w))
    (g : ℕ → E) (d : ℕ → ℝ) (δ : ℝ)
    (hd : ∀ n, 0 ≤ d n ∧ d (n+1) ≤ 1)
    (big : ∀ n, 2 * δ ≤ (μ n).real {w | (n : ℝ) + 1 < |X n w (g n)|})
    (small : ∀ n k, n < k → ∀ w, |X n w (g k)| ≤ d k - d (k+1))
    (complete : ∀ u : ℕ → E, u 0 = 0 →
      (∀ k, u (k+1) = u k + g k ∨ u (k+1) = u k - g k) →
      ∃ f, Tendsto u atTop (𝓝 f)) :
    ∃ f : E, ∀ n, δ ≤ (μ n).real {w | (n : ℝ) < |X n w f|} := by
  choose step hs using fun n p =>
    chooseIncrement (μ n) (X n) p (g n) (n + 1) δ (big n)
  let u : ℕ → E := Nat.rec 0 step
  have rule (k : ℕ) : u (k+1) = u k + g k ∨ u (k+1) = u k - g k :=
    (hs k (u k)).1
  obtain ⟨f, hf⟩ := complete u rfl rule
  refine ⟨f, fun n => ?_⟩
  have good : δ ≤ (μ n).real {w | (n : ℝ) + 1 < |X n w (u (n+1))|} :=
    (hs n (u n)).2
  refine good.trans (measureReal_mono ?_)
  intro w hw
  change (n : ℝ) + 1 < |X n w (u (n+1))| at hw
  change (n : ℝ) < |X n w f|
  let a (k : ℕ) := |X n w (u k)|
  have bound (k : ℕ) (hk : n+1 ≤ k) : a (n+1) ≤ a k + (d (n+1) - d k) := by
    induction k, hk using Nat.le_induction with
    | base => simp
    | succ k hk ih =>
      have diff : |X n w (u k) - X n w (u (k+1))| ≤ d k - d (k+1) := by
        rcases rule k with h | h
        · simpa [h, map_add] using small n k hk w
        · simpa [h, map_sub] using small n k hk w
      have dec : a k - a (k+1) ≤ d k - d (k+1) :=
        (abs_sub_abs_le_abs_sub _ _).trans diff
      linarith
  have lim : Tendsto a atTop (𝓝 |X n w f|) := ((hc n w).continuousAt.tendsto.comp hf).abs
  have low : a (n+1) - 1 ≤ |X n w f| := by
    apply ge_of_tendsto lim
    filter_upwards [eventually_ge_atTop (n+1)] with k hk
    linarith [bound k hk, (hd n).2, (hd k).1]
  change (n : ℝ) + 1 < a (n+1) at hw
  linarith

#print axioms selectParameter
#print axioms positiveMass
#print axioms chooseIncrement
#print axioms fixedTest

end FixedTest
