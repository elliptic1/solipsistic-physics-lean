import SolipsisticPhysics.Axioms
import Mathlib.Analysis.Calculus.Deriv.Abs
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open scoped BigOperators Topology

noncomputable section

namespace SolipsisticPhysics

-- C07 sphericalLineElement
/-- Chart expression evaluated on a tangent vector with the indicated components. -/
def sphericalLineElement (A B c r θ dt dr dθ dφ : ℝ) : ℝ :=
  -A * c ^ 2 * dt ^ 2 + B * dr ^ 2 + r ^ 2 * (dθ ^ 2 + Real.sin θ ^ 2 * dφ ^ 2)

-- C08 flat_metric_translation,translation_moves_marked_origin
/-- Constant spatial metric coefficients are translation-invariant even
when one spatial position is marked. -/
theorem flat_metric_translation (metric : Fin 3 → Fin 3 → ℝ)
    (x shift : Fin 3 → ℝ) :
    (fun _ : Fin 3 → ℝ => metric) (x + shift) =
      (fun _ : Fin 3 → ℝ => metric) x := rfl

theorem translation_moves_marked_origin (shift : Fin 3 → ℝ) (h : shift ≠ 0) :
    0 + shift ≠ (0 : Fin 3 → ℝ) := by simpa using h

-- C09 schwarzschildRadius
def schwarzschildRadius (G M c : ℝ) : ℝ := 2 * G * M / c ^ 2

-- C10 schwarzschildFactor_zero
def schwarzschildFactor (rs r : ℝ) : ℝ := 1 - rs / r

theorem schwarzschildFactor_zero (rs r : ℝ) (hr : r ≠ 0) :
    schwarzschildFactor rs r = 0 ↔ r = rs := by
  unfold schwarzschildFactor
  rw [sub_eq_zero, eq_comm, div_eq_iff hr, one_mul]
  exact eq_comm

-- C11a ingoing_radial_change,ingoing_radial_determinant
/-- Substitution dt = dv − dr/F in the radial part of the line element,
in units with light speed one. -/
theorem ingoing_radial_change (F dv dr : ℝ) (hF : F ≠ 0) :
    -F * (dv - dr / F) ^ 2 + F⁻¹ * dr ^ 2 = -F * dv ^ 2 + 2 * dv * dr := by
  field_simp
  ring

theorem ingoing_radial_determinant (F : ℝ) :
    (-F) * 0 - (1 : ℝ) * 1 = -1 := by ring

-- C11b kretschmann_profile_diverges
/-- The Schwarzschild Kretschmann scalar profile diverges as r approaches
zero from the positive side. The curvature formula is the input here. -/
theorem kretschmann_profile_diverges (rs : ℝ) (hrs : 0 < rs) :
    Filter.Tendsto (fun r : ℝ => 12 * rs ^ 2 / r ^ 6)
      (nhdsWithin 0 (Set.Ioi 0)) Filter.atTop := by
  have hinv := (Filter.tendsto_pow_atTop (α := ℝ) (n := 6) (by decide)).comp tendsto_inv_nhdsGT_zero
  have h := hinv.const_mul_atTop (show 0 < 12 * rs ^ 2 by positivity)
  simpa only [Function.comp_apply, inv_pow, div_eq_mul_inv] using h

-- C12 deSitterFactor_zero,deSitterFactor_pos
def deSitterFactor (H r : ℝ) : ℝ := 1 - H ^ 2 * r ^ 2

theorem deSitterFactor_zero (H r : ℝ) (hH : 0 < H) (hr : 0 ≤ r) :
    deSitterFactor H r = 0 ↔ r = 1 / H := by
  rw [eq_div_iff (ne_of_gt hH)]
  have hprod := mul_nonneg hr hH.le
  change 1 - H ^ 2 * r ^ 2 = 0 ↔ r * H = 1
  constructor
  · intro hz
    have hsq : (r * H) ^ 2 = 1 := by nlinarith
    exact (sq_eq_sq₀ hprod zero_le_one).mp (by simpa using hsq)
  · intro hz
    nlinarith [congrArg (fun x : ℝ => x ^ 2) hz]

theorem deSitterFactor_pos (H r : ℝ) (hH : 0 < H) (hr : 0 ≤ r) (h : r < 1 / H) :
    0 < deSitterFactor H r := by
  have hlt := (lt_div_iff₀ hH).mp h
  have hnon := mul_nonneg hr hH.le
  have := mul_pos (sub_pos.mpr hlt) (by linarith : 0 < 1 + r * H)
  unfold deSitterFactor
  nlinarith

-- C13 deSitter_radial_reciprocal,deSitter_radial_diverges
theorem deSitter_radial_reciprocal (H r : ℝ) :
    (deSitterFactor H r)⁻¹ = ((1 - H * r) * (1 + H * r))⁻¹ := by
  congr 1
  unfold deSitterFactor
  ring

theorem deSitter_radial_diverges (H : ℝ) (hH : 0 < H) :
    Filter.Tendsto (fun r => (deSitterFactor H r)⁻¹)
      (nhdsWithin (1 / H) (Set.Iio (1 / H))) Filter.atTop := by
  have hcenter : deSitterFactor H (1 / H) = 0 :=
    (deSitterFactor_zero H _ hH (by positivity)).2 rfl
  have hc : Continuous (deSitterFactor H) := by unfold deSitterFactor; fun_prop
  have hlim : Filter.Tendsto (deSitterFactor H)
      (nhdsWithin (1 / H) (Set.Iio (1 / H))) (nhds 0) := by
    simpa only [hcenter] using
      ((hc.continuousAt (x := 1 / H)).continuousWithinAt (s := Set.Iio (1 / H))).tendsto
  apply tendsto_inv_nhdsGT_zero.comp
  apply tendsto_nhdsWithin_iff.mpr
  refine ⟨hlim, ?_⟩
  filter_upwards [self_mem_nhdsWithin,
    eventually_nhdsWithin_of_eventually_nhds (eventually_gt_nhds (by positivity : 0 < 1 / H))]
    with r hlt hpos
  exact deSitterFactor_pos H r hH hpos.le hlt

-- C15 offset_inertial_path
/-- A spatial straight line with transverse offset one misses the
observer at the origin at every coordinate time. -/
theorem offset_inertial_path (t v : ℝ) :
    (![v * t, 1, 0] : Fin 3 → ℝ) ≠ 0 := by
  intro h
  have hcoord := congrFun h (1 : Fin 3)
  norm_num at hcoord

-- C20 tag_one_unique
theorem tag_one_unique {System : Type} (model : TaggedObserver System) :
    ∃! s, model.tag s = 1 := by
  obtain ⟨s, hs, hu⟩ := model.uniqueObserver
  exact ⟨s, (model.tag_one_iff s).2 hs, fun t ht => hu t ((model.tag_one_iff t).1 ht)⟩

-- C22 entropy_rate_pos
theorem entropy_rate_pos {brain other : ℝ} (model : EntropyCoupling brain other) :
    0 < other ↔ 0 < brain := by
  rw [model.rate_eq, mul_pos_iff_of_pos_left model.factor_pos]

-- C33a power_law_future_horizon
/-- For a(t) = t² and observation time one, the remaining comoving
distance traversable by light is one in units with light speed one. -/
theorem power_law_future_horizon :
    (∫ t in Set.Ioi (1 : ℝ), t ^ (-2 : ℝ)) = 1 := by
  rw [integral_Ioi_rpow_of_lt (by norm_num) (by norm_num)]
  norm_num

-- A01 coordinateLineElement
def coordinateLineElement (g : Fin 4 → Fin 4 → ℝ) (dx : Fin 4 → ℝ) : ℝ :=
  ∑ i, ∑ j, g i j * dx i * dx j

-- A02 solar_radius_bounds
theorem solar_radius_bounds :
    2900 < schwarzschildRadius (6.67 / 10^11) (2 * 10^30) (3 * 10^8) ∧
      schwarzschildRadius (6.67 / 10^11) (2 * 10^30) (3 * 10^8) < 3000 := by
  norm_num [schwarzschildRadius]

-- A03 schwarzschild_radial_reciprocal
theorem schwarzschild_radial_reciprocal (rs r : ℝ) (hr : r ≠ 0) :
    (schwarzschildFactor rs r)⁻¹ = r / (r - rs) := by
  have h : schwarzschildFactor rs r = (r - rs) / r := by
    rw [schwarzschildFactor, sub_div, div_self hr]
  rw [h, inv_div]

-- A04a schwarzschild_null_time_primitive,schwarzschild_delay_diverges
/-- An exterior radial null coordinate-time primitive in natural units. -/
theorem schwarzschild_null_time_primitive (rs r : ℝ) (hrs : 0 < rs) (hr : rs < r) :
    HasDerivAt (fun x => x + rs * Real.log (x - rs)) (schwarzschildFactor rs r)⁻¹ r := by
  have hgap : r - rs ≠ 0 := ne_of_gt (sub_pos.mpr hr)
  have hlog := (Real.hasDerivAt_log hgap).comp r ((hasDerivAt_id r).sub_const rs)
  have h := (hasDerivAt_id' r).fun_add (hlog.const_mul rs)
  rw [schwarzschild_radial_reciprocal _ _ (by linarith)]
  have hderiv : r / (r - rs) = 1 + rs * (r - rs)⁻¹ := by
    field_simp
    ring
  rw [hderiv]
  simpa only [Function.comp_apply, id_eq, Pi.add_apply, mul_one] using h

/-- The logarithmic part of the radial null time integral diverges as
the exterior coordinate gap above the horizon tends to zero. -/
theorem schwarzschild_delay_diverges (rs : ℝ) (hrs : 0 < rs) :
    Filter.Tendsto (fun gap : ℝ => rs * Real.log gap)
      (nhdsWithin 0 (Set.Ioi 0)) Filter.atBot :=
  Real.tendsto_log_nhdsGT_zero.const_mul_atBot hrs

-- A05 radial_fall_angle_integral,radial_fall_book_form
/-- The remaining integral after the substitution r = r₀ cos² θ
in the radial first integral. The geodesic first integral is an input. -/
theorem radial_fall_angle_integral (r0 rs c : ℝ) :
    (∫ θ in (0 : ℝ)..Real.pi / 2,
      (2 * r0 * Real.sqrt (r0 / rs) / c) * Real.cos θ ^ 2) =
      Real.pi * r0 * Real.sqrt (r0 / rs) / (2 * c) := by
  rw [intervalIntegral.integral_const_mul, integral_cos_sq]
  simp [Real.cos_pi_div_two]
  ring

theorem radial_fall_book_form (r0 rs c : ℝ) (hr0 : 0 < r0) (hrs : 0 < rs) :
    Real.pi * r0 * Real.sqrt (r0 / rs) / (2 * c) =
      (Real.pi * rs / (2 * c)) * (r0 / rs) ^ (3 / 2 : ℝ) := by
  rw [show (3 / 2 : ℝ) = 1 / 2 + 1 by norm_num,
    Real.rpow_add_one (ne_of_gt (div_pos hr0 hrs)), ← Real.sqrt_eq_rpow]
  by_cases hc : c = 0
  · simp [hc]
  · field_simp

-- A05b radial_fall_parameter_equation
/-- The cosine-squared parametrization satisfies the radial speed equation
in its open integration interval. -/
theorem radial_fall_parameter_equation (r0 rs c θ : ℝ)
    (hr0 : 0 < r0) (hrs : 0 < rs) (hc : 0 < c) (hcos : Real.cos θ ≠ 0) :
    let radius := r0 * Real.cos θ ^ 2
    let radiusRate := -2 * r0 * Real.cos θ * Real.sin θ
    let timeRate := (2 * r0 * Real.sqrt (r0 / rs) / c) * Real.cos θ ^ 2
    radiusRate ^ 2 = c ^ 2 * rs * (1 / radius - 1 / r0) * timeRate ^ 2 := by
  have htrig := Real.sin_sq_add_cos_sq θ
  have hsqrt : Real.sqrt (r0 / rs) ^ 2 = r0 / rs := Real.sq_sqrt (by positivity)
  have hnon : r0 * Real.cos θ ^ 2 ≠ 0 := mul_ne_zero hr0.ne' (pow_ne_zero _ hcos)
  have hgap : 1 / (r0 * Real.cos θ ^ 2) - 1 / r0 =
      Real.sin θ ^ 2 / (r0 * Real.cos θ ^ 2) := by
    calc
      1 / (r0 * Real.cos θ ^ 2) - 1 / r0 =
          (1 - Real.cos θ ^ 2) / (r0 * Real.cos θ ^ 2) := by
        field_simp
      _ = _ := by rw [show 1 - Real.cos θ ^ 2 = Real.sin θ ^ 2 by linarith]
  dsimp
  rw [hgap, mul_pow (2 * r0 * Real.sqrt (r0 / rs) / c), div_pow,
    mul_pow (2 * r0), hsqrt]
  field_simp

-- A06 radial_fall_three_radii_estimate
theorem radial_fall_three_radii_estimate :
    let coefficient := Real.pi * 3 * Real.sqrt 3 / 2
    let seconds := coefficient * 3000 / (3 * 10^8)
    8 < coefficient ∧ coefficient < 8.3 ∧ 80 / 10^6 < seconds ∧ seconds < 83 / 10^6 := by
  have hs₁ : 1.73 < Real.sqrt 3 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
  have hs₂ : Real.sqrt 3 < 1.74 := (Real.sqrt_lt (by norm_num) (by norm_num)).2 (by norm_num)
  have h₁ : 3.14 * 1.73 < Real.pi * Real.sqrt 3 := calc
    3.14 * 1.73 < Real.pi * 1.73 := mul_lt_mul_of_pos_right Real.pi_gt_d2 (by norm_num)
    _ < Real.pi * Real.sqrt 3 := mul_lt_mul_of_pos_left hs₁ Real.pi_pos
  have h₂ : Real.pi * Real.sqrt 3 < 3.15 * 1.74 := calc
    Real.pi * Real.sqrt 3 < 3.15 * Real.sqrt 3 :=
      mul_lt_mul_of_pos_right Real.pi_lt_d2 (by positivity)
    _ < 3.15 * 1.74 := mul_lt_mul_of_pos_left hs₂ (by norm_num)
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩ <;> nlinarith only [h₁, h₂]

-- A08 deSitter_hubble_sq
theorem deSitter_hubble_sq (Λ : ℝ) (hΛ : 0 ≤ Λ) :
    (Real.sqrt (Λ / 3)) ^ 2 = Λ / 3 :=
  Real.sq_sqrt (by positivity)

-- A09 deSitter_lambda_horizon
theorem deSitter_lambda_horizon (Λ : ℝ) (hΛ : 0 < Λ) :
    deSitterFactor (Real.sqrt (Λ / 3)) (1 / Real.sqrt (Λ / 3)) = 0 := by
  have h : 0 < Real.sqrt (Λ / 3) := Real.sqrt_pos.2 (by positivity)
  exact (deSitterFactor_zero _ _ h (by positivity)).2 rfl

-- A10 hubble_distance_bounds
theorem hubble_distance_bounds :
    let H : ℝ := 70 * 1000 / (3.086 * 10^22)
    let distance : ℝ := (3 * 10^8) / H
    2.2 / 10^18 < H ∧ H < 2.4 / 10^18 ∧
      1.3 * 10^26 < distance ∧ distance < 1.4 * 10^26 ∧
      13 * 10^9 < distance / (9.461 * 10^15) ∧
      distance / (9.461 * 10^15) < 15 * 10^9 := by
  norm_num

-- A11 power_law_particle_horizon
/-- At unit observation time for a(t) = t^(2/3), the proper particle
radius is 3 in units with light speed one, while 1/H is 3/2. -/
theorem power_law_particle_horizon :
    (∫ t in (0 : ℝ)..1, t ^ (-(2 / 3 : ℝ))) = 3 ∧
      deriv (fun t : ℝ => t ^ (2 / 3 : ℝ)) 1 = 2 / 3 := by
  constructor
  · rw [integral_rpow (Or.inl (by norm_num))]
    have h : -(2 / 3 : ℝ) + 1 = 1 / 3 := by norm_num
    rw [h, Real.one_rpow, Real.zero_rpow (by norm_num)]
    norm_num
  · rw [Real.deriv_rpow_const]
    simp

-- A12 deSitterTemperature,deSitter_temperature_bounds
def deSitterTemperature (hbar H kB : ℝ) : ℝ := hbar * H / (2 * Real.pi * kB)

theorem deSitter_temperature_bounds :
    let T := deSitterTemperature (1.055 / 10^34) (2.3 / 10^18) (1.38 / 10^23)
    2.7 / 10^30 < T ∧ T < 2.9 / 10^30 ∧ T < 2.7 := by
  have hp := Real.pi_gt_d2
  have hq := Real.pi_lt_d2
  dsimp [deSitterTemperature]
  constructor
  · apply (lt_div_iff₀ (by positivity)).2
    linarith
  constructor
  · apply (div_lt_iff₀ (by positivity)).2
    linarith
  · apply (div_lt_iff₀ (by positivity)).2
    linarith

-- A13 planckLength,planck_length_bounds
def planckLength (G hbar c : ℝ) : ℝ := Real.sqrt (G * hbar / c ^ 3)

theorem planck_length_bounds :
    let ell := planckLength (6.67 / 10^11) (1.055 / 10^34) (3 * 10^8)
    1.6 / 10^35 < ell ∧ ell < 1.7 / 10^35 := by
  dsimp [planckLength]
  constructor
  · apply (Real.lt_sqrt (by norm_num)).2
    norm_num
  · apply (Real.sqrt_lt (by norm_num) (by norm_num)).2
    norm_num

-- A14 sphereArea,horizonEntropy,deSitter_entropy_order
def sphereArea (r : ℝ) : ℝ := 4 * Real.pi * r ^ 2

def horizonEntropy (kB area ell : ℝ) : ℝ := kB * area / (4 * ell ^ 2)

theorem deSitter_entropy_order :
    let S := horizonEntropy 1 (sphereArea (1.3 * 10^26)) (1.6 / 10^35)
    10^122 < S ∧ S < 10^123 := by
  have hp := Real.pi_gt_d2
  have hq := Real.pi_lt_d2
  dsimp [horizonEntropy, sphereArea]
  constructor
  · apply (lt_div_iff₀ (by positivity)).2
    linarith
  · apply (div_lt_iff₀ (by positivity)).2
    linarith

-- A16 entropy_planck_eq
theorem entropy_planck_eq (kB A G hbar c : ℝ) (hG : 0 < G) (hh : 0 < hbar) (hc : 0 < c) :
    horizonEntropy kB A (planckLength G hbar c) = kB * c ^ 3 * A / (4 * G * hbar) := by
  rw [horizonEntropy, planckLength, Real.sq_sqrt (by positivity)]
  field_simp

-- A17 solar_area_entropy_bounds
theorem solar_area_entropy_bounds :
    let A := sphereArea 3000
    let S := horizonEntropy (1.38 / 10^23) A (1.6 / 10^35)
    1.12 * 10^8 < A ∧ A < 1.14 * 10^8 ∧ 1.5 * 10^54 < S ∧ S < 1.6 * 10^54 := by
  have hp := Real.pi_gt_d2
  have hq := Real.pi_lt_d2
  dsimp [sphereArea, horizonEntropy]
  refine ⟨by linarith, by linarith, ?_, ?_⟩
  · apply (lt_div_iff₀ (by positivity)).2
    linarith
  · apply (div_lt_iff₀ (by positivity)).2
    linarith

-- A18 solar_entropy_nats,solar_entropy_bits
theorem solar_entropy_nats :
    let S := horizonEntropy 1 (sphereArea 3000) (1.6 / 10^35)
    10^77 < S ∧ S < 2 * 10^77 := by
  have hp := Real.pi_gt_d2
  have hq := Real.pi_lt_d2
  dsimp [horizonEntropy, sphereArea]
  constructor
  · apply (lt_div_iff₀ (by positivity)).2
    linarith
  · apply (div_lt_iff₀ (by positivity)).2
    linarith

theorem solar_entropy_bits :
    let bits := horizonEntropy 1 (sphereArea 3000) (1.6 / 10^35) / Real.log 2
    10^77 < bits ∧ bits < 3 * 10^77 := by
  have hlog₁ := Real.log_two_gt_d9
  have hlog₂ := Real.log_two_lt_d9
  have hlog : 0 < Real.log 2 := by linarith
  dsimp
  constructor
  · apply (lt_div_iff₀ hlog).2
    linarith [solar_entropy_nats.1]
  · apply (div_lt_iff₀ hlog).2
    linarith [solar_entropy_nats.2]

-- A20 area_bound_of_compactness,energy_bound_does_not_imply_area_bound
theorem area_bound_of_compactness (S kB E R hbar c G : ℝ)
    (bound : BekensteinBound S kB E R hbar c)
    (hk : 0 < kB) (hR : 0 < R) (hh : 0 < hbar) (hc : 0 < c) (hG : 0 < G)
    (compactness : 2 * G * E ≤ c ^ 4 * R) :
    S ≤ horizonEntropy kB (sphereArea R) (planckLength G hbar c) := by
  rw [entropy_planck_eq _ _ _ _ _ hG hh hc]
  refine bound.bound.trans ?_
  apply (div_le_div_iff₀ (by positivity) (by positivity)).2
  unfold sphereArea
  have h := mul_le_mul_of_nonneg_left compactness
    (show 4 * Real.pi * kB * R * hbar ≥ 0 by positivity)
  nlinarith only [h]

theorem energy_bound_does_not_imply_area_bound :
    BekensteinBound (2 * Real.pi) 1 1 1 1 1 ∧
      horizonEntropy 1 (sphereArea 1) (planckLength 1 1 1) < 2 * Real.pi := by
  constructor
  · constructor
    norm_num
  · simp [horizonEntropy, sphereArea, planckLength]
    linarith [Real.pi_pos]

-- A23 origin_limits_do_not_imply_smoothness
theorem origin_limits_do_not_imply_smoothness :
    Filter.Tendsto (fun r : ℝ => 1 + |r|) (nhds 0) (nhds 1) ∧
      ¬ DifferentiableAt ℝ (fun r : ℝ => 1 + |r|) 0 := by
  constructor
  · have h : ContinuousAt (fun r : ℝ => 1 + |r|) 0 :=
      (continuous_const.add continuous_abs).continuousAt
    simpa using h.tendsto
  · intro h
    have habs := h.sub (differentiableAt_const (𝕜 := ℝ) (c := (1 : ℝ)))
    apply not_differentiableAt_abs_zero
    simpa using habs

-- A24 modifiedFactor,modified_origin_limits
def modifiedFactor (H r0 r : ℝ) : ℝ := 1 - H ^ 2 * r ^ 2 / (1 + (r / r0) ^ 2)

theorem modified_origin_limits (H r0 : ℝ) :
    Filter.Tendsto (modifiedFactor H r0) (nhds 0) (nhds 1) ∧
      Filter.Tendsto (fun r => (modifiedFactor H r0 r)⁻¹) (nhds 0) (nhds 1) := by
  have hf : Continuous (modifiedFactor H r0) := by
    unfold modifiedFactor
    fun_prop (disch := intro r; positivity)
  have hzero : modifiedFactor H r0 0 = 1 := by simp [modifiedFactor]
  have ht : ContinuousAt (modifiedFactor H r0) 0 := hf.continuousAt
  constructor
  · simpa only [hzero] using ht.tendsto
  · simpa [hzero] using ht.tendsto.inv₀ (by simp [hzero])

-- A25 modified_horizon_iff,modified_no_horizon,modified_positive_horizon
theorem modified_horizon_iff (H r0 r : ℝ) :
    modifiedFactor H r0 r = 0 ↔ (H ^ 2 - (r0⁻¹) ^ 2) * r ^ 2 = 1 := by
  have hd : 1 + (r / r0) ^ 2 ≠ 0 := by positivity
  rw [modifiedFactor, sub_eq_zero, eq_comm, div_eq_iff hd, one_mul]
  rw [div_eq_mul_inv, mul_pow]
  constructor <;> intro h <;> linear_combination h

theorem modified_no_horizon (H r0 : ℝ) (h : H ^ 2 ≤ (r0⁻¹) ^ 2) (r : ℝ) :
    modifiedFactor H r0 r ≠ 0 := by
  rw [ne_eq, modified_horizon_iff]
  have := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h) (sq_nonneg r)
  linarith

theorem modified_positive_horizon (H r0 : ℝ) (h : (r0⁻¹) ^ 2 < H ^ 2) :
    ∃! r : ℝ, 0 < r ∧ modifiedFactor H r0 r = 0 := by
  let q := H ^ 2 - (r0⁻¹) ^ 2
  have hq : 0 < q := sub_pos.mpr h
  have hs : 0 < Real.sqrt q := Real.sqrt_pos.mpr hq
  have hsq := Real.sq_sqrt hq.le
  refine ⟨1 / Real.sqrt q, ⟨by positivity, ?_⟩, ?_⟩
  · rw [modified_horizon_iff]
    change q * (1 / Real.sqrt q) ^ 2 = 1
    rw [div_pow, hsq, one_pow, mul_div_cancel₀ _ (ne_of_gt hq)]
  · intro r hr
    rw [modified_horizon_iff] at hr
    apply (eq_div_iff (ne_of_gt hs)).2
    apply (sq_eq_sq₀ (mul_nonneg hr.1.le hs.le) zero_le_one).mp
    rw [mul_pow, hsq, one_pow, mul_comm]
    exact hr.2

-- A25a modified_asymptotic_factor
theorem modified_asymptotic_factor (H r0 : ℝ) (hr0 : r0 ≠ 0) :
    Filter.Tendsto (modifiedFactor H r0) Filter.atTop (nhds (1 - H ^ 2 * r0 ^ 2)) := by
  have hinv : Filter.Tendsto (fun r : ℝ => r⁻¹) Filter.atTop (nhds 0) :=
    tendsto_inv_atTop_zero
  have hden : Filter.Tendsto (fun r : ℝ => 1 + (r0 * r⁻¹) ^ 2) Filter.atTop (nhds 1) := by
    simpa using tendsto_const_nhds.add ((tendsto_const_nhds.mul hinv).pow 2 :
      Filter.Tendsto (fun r => (r0 * r⁻¹) ^ 2) Filter.atTop (nhds ((r0 * 0) ^ 2)))
  have hlim : Filter.Tendsto (fun r : ℝ => 1 - H ^ 2 * r0 ^ 2 / (1 + (r0 * r⁻¹) ^ 2))
      Filter.atTop (nhds (1 - H ^ 2 * r0 ^ 2)) := by
    simpa using tendsto_const_nhds.sub
      (tendsto_const_nhds.div hden (one_ne_zero : (1 : ℝ) ≠ 0) :
        Filter.Tendsto (fun r => H ^ 2 * r0 ^ 2 / (1 + (r0 * r⁻¹) ^ 2))
          Filter.atTop (nhds (H ^ 2 * r0 ^ 2 / 1)))
  apply hlim.congr'
  filter_upwards [Filter.eventually_gt_atTop (0 : ℝ)] with r hr
  unfold modifiedFactor
  have hr' := ne_of_gt hr
  have hd₁ : 1 + (r0 * r⁻¹) ^ 2 ≠ 0 := by positivity
  have hd₂ : 1 + (r / r0) ^ 2 ≠ 0 := by positivity
  field_simp
  ring

-- A26 worldlineIndicator
def worldlineIndicator {Event : Type} (W : Set Event) (x : Event) : ℝ :=
  Set.indicator W (fun _ => 1) x

-- A27 gaussianProfile,gaussian_peak
def gaussianProfile (σ r : ℝ) : ℝ := Real.exp (-r ^ 2 / (2 * σ ^ 2))

theorem gaussian_peak (σ : ℝ) (hσ : 0 < σ) :
    gaussianProfile σ 0 = 1 ∧ ∀ r ≠ 0, gaussianProfile σ r < 1 := by
  constructor
  · simp [gaussianProfile]
  · intro r hr
    apply Real.exp_lt_one_iff.mpr
    exact div_neg_of_neg_of_pos (by nlinarith [sq_pos_of_ne_zero hr]) (by positivity)

-- A29 metric_source_energy_contraction
theorem metric_source_energy_contraction (g : Fin 4 → Fin 4 → ℝ)
    (u : Fin 4 → ℝ) (α ψ : ℝ) (hu : coordinateLineElement g u = -1) :
    coordinateLineElement (fun i j => α * ψ ^ 2 * g i j) u = -α * ψ ^ 2 := by
  unfold coordinateLineElement at *
  simp_rw [show ∀ i j : Fin 4, α * ψ ^ 2 * g i j * u i * u j =
    α * ψ ^ 2 * (g i j * u i * u j) from fun i j => by ring, ← Finset.mul_sum]
  rw [hu]
  ring

-- A30 coupling_arithmetic
theorem coupling_arithmetic :
    1 / 10^4 < (10^3 : ℝ) / (3 * 10^8)^2 / (6.67 / 10^11) ∧
      (10^3 : ℝ) / (3 * 10^8)^2 / (6.67 / 10^11) < 2 / 10^4 := by
  norm_num

-- A31a entropy_estimates_incompatible
theorem entropy_estimates_incompatible (total horizon : ℝ)
    (hinclude : horizon ≤ total) (horizonEstimate : 10 ^ 122 ≤ horizon) :
    ¬ total ≤ 10 ^ 104 := by
  intro htotal
  have himpossible := horizonEstimate.trans (hinclude.trans htotal)
  norm_num at himpossible

-- A34 born_weights
theorem born_weights {ι : Type} [Fintype ι] (ψ : ι → ℂ)
    (hψ : ∑ i, Complex.normSq (ψ i) = 1) :
    (∀ i, 0 ≤ Complex.normSq (ψ i)) ∧ ∑ i, Complex.normSq (ψ i) = 1 :=
  ⟨fun i => Complex.normSq_nonneg (ψ i), hψ⟩

-- A35 multiplier_projection_iff
theorem multiplier_projection_iff (w : ℝ) :
    (∀ x : ℝ, w * (w * x) = w * x) ↔ w = 0 ∨ w = 1 := by
  constructor
  · intro h
    have h1 := h 1
    have hz : w * (w - 1) = 0 := by
      simp only [mul_one] at h1
      linear_combination h1
    rcases mul_eq_zero.mp hz with hz | hz
    · exact Or.inl hz
    · exact Or.inr (sub_eq_zero.mp hz)
  · rintro (rfl | rfl) x <;> simp

-- A36 collapse_normalization_counterexample,normalized_projection_weight
theorem collapse_normalization_counterexample :
    ((1 / 2 : ℝ) / Real.sqrt (1 / 2)) ^ 2 = 1 / 2 := by
  rw [div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 1 / 2)]
  norm_num

/-- The printed denominator works in the projection case, provided the
branch weight is positive. -/
theorem normalized_projection_weight {ι : Type} [Fintype ι]
    (w ψ : ι → ℝ) (hw : ∀ i, w i ^ 2 = w i)
    (h : 0 < ∑ i, w i * ψ i ^ 2) :
    ∑ i, (w i * ψ i / Real.sqrt (∑ j, w j * ψ j ^ 2)) ^ 2 = 1 := by
  simp_rw [div_pow, Real.sq_sqrt h.le, mul_pow, hw]
  rw [← Finset.sum_div, div_self (ne_of_gt h)]

-- A38 no_linear_cloning
/-- The (0,1) output amplitude of a universal two-level cloner would
have to be a linear function of the input, yet it is zero on both basis
vectors and nonzero on their normalized sum. -/
theorem no_linear_cloning :
    ¬ ∃ f : (Fin 2 → ℂ) →ₗ[ℂ] ℂ, ∀ ψ : Fin 2 → ℂ,
      Complex.normSq (ψ 0) + Complex.normSq (ψ 1) = 1 →
        f ψ = ψ 0 * ψ 1 := by
  rintro ⟨f, hf⟩
  let e0 : Fin 2 → ℂ := ![1, 0]
  let e1 : Fin 2 → ℂ := ![0, 1]
  have h0 : f e0 = 0 := by simpa [e0] using hf e0 (by simp [e0])
  have h1 : f e1 = 0 := by simpa [e1] using hf e1 (by simp [e1])
  let z : ℂ := (1 + Complex.I) / 2
  have hz : Complex.normSq z = 1 / 2 := by
    norm_num [z, Complex.div_re, Complex.div_im, Complex.normSq_apply]
  let ψ := z • (e0 + e1)
  have hψ0 : ψ 0 = z := by simp [ψ, e0, e1]
  have hψ1 : ψ 1 = z := by simp [ψ, e0, e1]
  have hψ := hf ψ (by rw [hψ0, hψ1, hz]; norm_num)
  rw [hψ0, hψ1] at hψ
  have hzero : f ψ = 0 := by simp [ψ, h0, h1]
  have hnon : z ≠ 0 := by
    intro h
    rw [h, map_zero] at hz
    norm_num at hz
  exact mul_ne_zero hnon hnon (hψ.symm.trans hzero)

-- A41a power_law_friedmann_model
/-- The flat power-law model a(t) = t² solves the assumed Friedmann
equations with the specified density and pressure. -/
theorem power_law_friedmann_model (G t : ℝ) (hG : 0 < G) (ht : 0 < t) :
    let a := fun x : ℝ => x ^ 2
    let ρ := 3 / (2 * Real.pi * G * t ^ 2)
    FriedmannEquations G (deriv a t / a t) ρ (-(2 / 3) * ρ) 0 (a t) 0 (deriv (deriv a) t) := by
  have hspeed : deriv (fun x : ℝ => x ^ 2) = fun x => 2 * x := by
    funext x
    rw [deriv_pow_field]
    norm_num
  dsimp
  rw [hspeed, deriv_const_mul_id]
  constructor
  · unfold firstFriedmannRHS
    simp only [zero_div, sub_zero, add_zero]
    field_simp
    ring
  · unfold accelerationFriedmannRHS
    simp only [zero_div, add_zero]
    field_simp
    ring

-- A42 criticalDensity,flat_total_density,quoted_critical_density_bounds
def criticalDensity (G H : ℝ) : ℝ := 3 * H ^ 2 / (8 * Real.pi * G)

theorem flat_total_density (G H ρ Λ a : ℝ) (hG : 0 < G)
    (h : H ^ 2 = firstFriedmannRHS G ρ 0 a Λ) :
    ρ + Λ / (8 * Real.pi * G) = criticalDensity G H := by
  simp [firstFriedmannRHS] at h
  unfold criticalDensity
  apply (eq_div_iff (by positivity)).2
  calc
    (ρ + Λ / (8 * Real.pi * G)) * (8 * Real.pi * G) =
        ρ * (8 * Real.pi * G) + Λ := by
          field_simp
    _ = 3 * H ^ 2 := by linarith

theorem quoted_critical_density_bounds :
    9.4 / 10^27 < criticalDensity (6.67 / 10^11) (2.3 / 10^18) ∧
      criticalDensity (6.67 / 10^11) (2.3 / 10^18) < 9.5 / 10^27 := by
  have hp := Real.pi_gt_d2
  have hq := Real.pi_lt_d2
  unfold criticalDensity
  constructor
  · apply (lt_div_iff₀ (by positivity)).2
    linarith
  · apply (div_lt_iff₀ (by positivity)).2
    linarith

-- A44 flat_friedmann
theorem flat_friedmann (G ρ a Λ : ℝ) :
    firstFriedmannRHS G ρ 0 a Λ = 8 * Real.pi * G * ρ / 3 + Λ / 3 := by
  simp [firstFriedmannRHS]

-- D01 linear_lapse_zero
theorem linear_lapse_zero (α r : ℝ) (hα : α ≠ 0) :
    1 + 2 * (α * r) = 0 ↔ r = -1 / (2 * α) := by
  rw [eq_div_iff (mul_ne_zero (by norm_num) hα)]
  constructor <;> intro h <;> linear_combination h

-- D07 scalar_potential_min
theorem scalar_potential_min (m ψ : ℝ) (hm : m ≠ 0) :
    0 ≤ m ^ 2 * (ψ - 1) ^ 2 ∧ (m ^ 2 * (ψ - 1) ^ 2 = 0 ↔ ψ = 1) := by
  refine ⟨by positivity, ?_⟩
  simp [mul_eq_zero, hm, sub_eq_zero]

-- D14 flrwLineElement
/-- FLRW chart expression in natural units with radial coordinate r and curvature k. -/
def flrwLineElement (a k r θ dt dr dθ dφ : ℝ) : ℝ :=
  -dt ^ 2 + a ^ 2 * (dr ^ 2 / (1 - k * r ^ 2) +
    r ^ 2 * (dθ ^ 2 + Real.sin θ ^ 2 * dφ ^ 2))

end SolipsisticPhysics
