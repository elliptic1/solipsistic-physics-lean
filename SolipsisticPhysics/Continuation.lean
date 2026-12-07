import SolipsisticPhysics.Results

open scoped Topology

noncomputable section

namespace SolipsisticPhysics

/-- Uniqueness of an aware observer does not exclude its acquiring
both records. A separate causal or operational restriction is needed. -/
theorem unique_observer_allows_two_records :
    ∃ model : OneObserver Unit, ∃ exterior interior : Unit → Prop,
      ∃ observer, model.aware observer ∧ exterior observer ∧ interior observer := by
  let model : OneObserver Unit := ⟨fun _ => True, ⟨(), trivial, fun observer _ => by cases observer; rfl⟩⟩
  exact ⟨model, fun _ => True, fun _ => True, (), trivial, trivial, trivial⟩

/-- A Cartesian Minkowski chart is regular along the marked time axis.
The squared norm of its coordinate velocity is strictly negative. -/
theorem minkowski_center_timelike (c : ℝ) (hc : 0 < c) :
    -c ^ 2 * (1 : ℝ) ^ 2 + (0 : ℝ) ^ 2 + 0 ^ 2 + 0 ^ 2 < 0 := by
  nlinarith [sq_pos_of_pos hc]

/-- If the curve is future directed in the ingoing chart with positive
advanced-time velocity, radial causality in the interior forces inward motion. -/
theorem ingoing_interior_radial_velocity (F dv dr : ℝ)
    (hF : F < 0) (hdv : 0 < dv) (causal : -F * dv ^ 2 + 2 * dv * dr ≤ 0) :
    dr < 0 := by
  by_contra! h
  have htime : 0 < -F * dv ^ 2 := mul_pos (neg_pos.mpr hF) (sq_pos_of_pos hdv)
  have hradial : 0 ≤ 2 * dv * dr := by positivity
  linarith

/-- For the spatially flat exponential chart, the remaining comoving
distance is the integral of the inverse scale factor. -/
theorem deSitter_future_comoving_distance (H t : ℝ) (hH : 0 < H) :
    (∫ s in Set.Ioi t, Real.exp (-H * s)) = Real.exp (-H * t) / H := by
  rw [integral_exp_mul_Ioi (neg_neg_of_pos hH)]
  simp

/-- Under the radial null propagation law for the exponential chart, a
comoving separation can be covered by some finite future time exactly
when it is strictly below the remaining comoving light-travel distance. -/
theorem deSitter_finite_radial_reach (H t distance : ℝ) (hH : 0 < H) :
    (∃ T > t, distance ≤ (Real.exp (-H * t) - Real.exp (-H * T)) / H) ↔
      distance < Real.exp (-H * t) / H := by
  constructor
  · rintro ⟨T, _, h⟩
    exact h.trans_lt (div_lt_div_of_pos_right (sub_lt_self _ (Real.exp_pos _)) hH)
  · intro h
    have hgap : 0 < Real.exp (-H * t) - distance * H :=
      sub_pos.mpr ((lt_div_iff₀ hH).mp h)
    let gap := min (Real.exp (-H * t)) (Real.exp (-H * t) - distance * H) / 2
    have hpos : 0 < gap := div_pos (lt_min (Real.exp_pos _) hgap) (by norm_num)
    have hmin : gap < Real.exp (-H * t) ∧ gap < Real.exp (-H * t) - distance * H := by
      have hhalf : gap < min (Real.exp (-H * t)) (Real.exp (-H * t) - distance * H) := by
        dsimp [gap] at *
        linarith
      exact ⟨hhalf.trans_le (min_le_left ..), hhalf.trans_le (min_le_right ..)⟩
    let T := -Real.log gap / H
    have hT : -H * T = Real.log gap := by
      dsimp [T]
      field_simp
    have hexp : Real.exp (-H * T) = gap := by rw [hT, Real.exp_log hpos]
    refine ⟨T, ?_, (le_div_iff₀ hH).2 ?_⟩
    · have horder : Real.exp (-H * T) < Real.exp (-H * t) := by
        simpa only [hexp] using hmin.1
      exact (mul_lt_mul_left_of_neg (neg_neg_of_pos hH)).mp (Real.exp_lt_exp.mp horder)
    · rw [hexp]
      linarith [hmin.2]

/-- Multiplying the exponential-chart comoving radius by the scale factor
gives the static-patch horizon scale. -/
theorem deSitter_future_proper_distance (H t : ℝ) (hH : 0 < H) :
    Real.exp (H * t) * (∫ s in Set.Ioi t, Real.exp (-H * s)) = 1 / H := by
  rw [deSitter_future_comoving_distance _ _ hH, ← mul_div_assoc, ← Real.exp_add]
  rw [show H * t + -H * t = 0 by ring, Real.exp_zero]

/-- The velocity of a fixed spatial position in a moving inertial frame
is timelike when its speed is strictly below light speed. -/
theorem moving_inertial_worldline_timelike (c v : ℝ) (h : |v| < c) :
    -c ^ 2 + v ^ 2 < 0 := by
  have hc := (abs_nonneg v).trans_lt h
  have hp := mul_pos (sub_pos.mpr h) (by positivity : 0 < c + |v|)
  nlinarith [sq_abs v]

/-- At a point where a metric-proportional source is separately conserved
in a fixed Cartesian frame, its varying scalar coefficient must have zero
derivative. For nonzero field and coupling, this forces zero field slope. -/
theorem metric_source_zero_slope (ψ α slope : ℝ) (hψ : ψ ≠ 0) (hα : α ≠ 0)
    (conserved : α * (2 * ψ * slope) = 0) : slope = 0 := by
  exact (mul_eq_zero.mp ((mul_eq_zero.mp conserved).resolve_left hα)).resolve_left
    (mul_ne_zero (by norm_num) hψ)

/-- Under the static-observer frequency law with fixed conserved photon
energy, the received-to-emitted frequency ratio vanishes as the emitter
approaches the horizon from outside. -/
theorem static_redshift_ratio_at_horizon (rs receiver : ℝ)
    (hrs : 0 < rs) (_hreceiver : rs < receiver) :
    Filter.Tendsto (fun emitter => Real.sqrt (schwarzschildFactor rs emitter) /
      Real.sqrt (schwarzschildFactor rs receiver))
      (nhdsWithin rs (Set.Ioi rs)) (nhds 0) := by
  have hfactor : ContinuousAt (schwarzschildFactor rs) rs := by
    unfold schwarzschildFactor
    fun_prop (disch := exact hrs.ne')
  have hzero := (schwarzschildFactor_zero rs rs hrs.ne').2 rfl
  have h := (Real.continuous_sqrt.continuousAt.comp hfactor).continuousWithinAt (s := Set.Ioi rs)
  simpa only [Function.comp_apply, hzero, Real.sqrt_zero, zero_div] using
    h.tendsto.div_const (Real.sqrt (schwarzschildFactor rs receiver))

/-- Given conservation of the static Killing energy and the unit timelike
normalization, a radial trajectory released from rest obeys the
Schwarzschild speed law in natural units. -/
theorem schwarzschild_radial_speed_from_energy
    (rs r0 r timeRate radialRate energy : ℝ)
    (hF : schwarzschildFactor rs r ≠ 0)
    (conserved : schwarzschildFactor rs r * timeRate = energy)
    (unitSpeed : -schwarzschildFactor rs r * timeRate ^ 2 +
      radialRate ^ 2 / schwarzschildFactor rs r = -1)
    (atRest : energy ^ 2 = schwarzschildFactor rs r0) :
    radialRate ^ 2 = rs * (1 / r - 1 / r0) := by
  have hnorm := (eq_div_iff hF).mp
    (show -1 + schwarzschildFactor rs r * timeRate ^ 2 =
      radialRate ^ 2 / schwarzschildFactor rs r by linarith)
  have henergy := congrArg (fun x : ℝ => x ^ 2) conserved
  unfold schwarzschildFactor at atRest hnorm henergy
  linear_combination -hnorm + henergy + atRest

/-- If the observer's bound is expressed as a positive radius threshold,
the Schwarzschild radius gives the corresponding allowed mass range. -/
theorem mass_under_radius_cutoff (G M c cutoff : ℝ) (hG : 0 < G) (hc : 0 < c) :
    schwarzschildRadius G M c < cutoff ↔ M < cutoff * c ^ 2 / (2 * G) := by
  rw [schwarzschildRadius, div_lt_iff₀ (by positivity), lt_div_iff₀ (by positivity)]
  rw [mul_comm M, mul_assoc]

/-- Unnormalized projection onto a branch of a normalized state can
strictly reduce the squared norm, even for an actual projection. -/
theorem unnormalized_projection_loses_norm :
    ∃ x y : ℝ, x ^ 2 + y ^ 2 = 1 ∧ x ^ 2 + (0 * y) ^ 2 < 1 := by
  refine ⟨Real.sqrt (1 / 2), Real.sqrt (1 / 2), ?_⟩
  rw [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 1 / 2)]
  norm_num

/-- The comoving radial displacement is the integral of inverse scale
factor, assuming the radial null speed law and interval integrability. -/
theorem comoving_displacement_from_null_speed (a χ : ℝ → ℝ) (start finish : ℝ)
    (law : ∀ t ∈ Set.uIcc start finish, HasDerivAt χ (a t)⁻¹ t)
    (integrable : IntervalIntegrable (fun t => (a t)⁻¹) MeasureTheory.volume start finish) :
    (∫ t in start..finish, (a t)⁻¹) = χ finish - χ start :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt law integrable

/-- The flat Friedmann right side separates the two energy densities
under the draft's additive interpretation. -/
theorem flat_friedmann_split_density (G physical awareness c Λ : ℝ) :
    firstFriedmannRHS G (physical + awareness) 0 1 (Λ * c ^ 2) =
      8 * Real.pi * G * physical / 3 + 8 * Real.pi * G * awareness / 3 + Λ * c ^ 2 / 3 := by
  rw [flat_friedmann]
  ring

/-- Under radial causality and the indicated time orientation, an interior
trajectory has nonincreasing areal radius throughout the interval. -/
theorem ingoing_interior_radius_antitone (F radius advanced : ℝ → ℝ) (a b : ℝ)
    (continuousRadius : ContinuousOn radius (Set.Icc a b))
    (differentiableRadius : DifferentiableOn ℝ radius (Set.Ioo a b))
    (interior : ∀ t ∈ Set.Ioo a b, F t < 0)
    (future : ∀ t ∈ Set.Ioo a b, 0 < deriv advanced t)
    (causal : ∀ t ∈ Set.Ioo a b,
      -F t * deriv advanced t ^ 2 + 2 * deriv advanced t * deriv radius t ≤ 0) :
    AntitoneOn radius (Set.Icc a b) := by
  apply antitoneOn_of_deriv_nonpos (convex_Icc _ _) continuousRadius
  · simpa only [interior_Icc] using differentiableRadius
  rw [interior_Icc]
  intro t ht
  exact (ingoing_interior_radial_velocity _ _ _ (interior t ht) (future t ht) (causal t ht)).le

/-- During an exponential phase with constant H, the inverse-scale-factor
squared contribution to the Friedmann equation decays by exp(-2N). -/
theorem inflation_curvature_dilution (k scale folds : ℝ) :
    k / (scale * Real.exp folds) ^ 2 =
      (k / scale ^ 2) * Real.exp (-2 * folds) := by
  rw [show -2 * folds = -(2 * folds) by ring, Real.exp_neg, mul_pow, ← Real.exp_nat_mul]
  simp [div_eq_mul_inv, mul_inv_rev, mul_assoc, mul_comm]

/-- Spherical symmetry permits a nonzero time-radius cross coefficient.
This is the Minkowski radial block after a time-dependent radial shift. -/
theorem radial_shift_cross_term (v dt dr : ℝ) :
    -dt ^ 2 + (dr + v * dt) ^ 2 =
      (v ^ 2 - 1) * dt ^ 2 + 2 * v * dt * dr + dr ^ 2 := by ring

/-- In the explicit flat power-law solution, the scale factor vanishes
and its Friedmann density diverges toward the past endpoint. -/
theorem power_law_big_bang_limits (G : ℝ) (hG : 0 < G) :
    Filter.Tendsto (fun t : ℝ => t ^ 2) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) ∧
      Filter.Tendsto (fun t : ℝ => 3 / (2 * Real.pi * G * t ^ 2))
        (nhdsWithin 0 (Set.Ioi 0)) Filter.atTop := by
  constructor
  · have h : ContinuousAt (fun t : ℝ => t ^ 2) 0 := (continuous_id.fun_pow 2).continuousAt
    simpa using (h.continuousWithinAt (s := Set.Ioi 0)).tendsto
  · have h := (Filter.tendsto_pow_atTop (α := ℝ) (n := 2) (by decide)).comp
      tendsto_inv_nhdsGT_zero
    have hpos : 0 < 3 / (2 * Real.pi * G) := by positivity
    simpa only [Function.comp_apply, inv_pow, div_eq_mul_inv, mul_inv_rev, mul_assoc,
      mul_left_comm, mul_comm] using h.const_mul_atTop hpos

/-- The proposed local potential admits a spatially uniform zero-energy
configuration. The pointwise potential alone therefore permits a field
with no distinguished spatial peak. -/
theorem review_uniform_minimizer {Position : Type} (m : ℝ) :
    ∃ field : Position → ℝ, (∀ x, m ^ 2 * (field x - 1) ^ 2 = 0) ∧
      ∀ x y, field x = field y := by
  exact ⟨fun _ => 1, fun _ => by simp, fun _ _ => rfl⟩

/-- Under the inverse-square mass-loss law with constant positive rate
parameter, complete evaporation occurs after initial mass cubed divided
by three times that parameter. The mass law is a physical input. -/
theorem evaporation_time_from_mass_loss (mass : ℝ → ℝ) (rate finish : ℝ)
    (hrate : 0 < rate) (hfinish : 0 ≤ finish)
    (hcontinuous : ContinuousOn mass (Set.Icc 0 finish))
    (massPositive : ∀ t ∈ Set.Ioo 0 finish, 0 < mass t)
    (law : ∀ t ∈ Set.Ioo 0 finish, HasDerivAt mass (-rate / mass t ^ 2) t)
    (evaporated : mass finish = 0) :
    finish = mass 0 ^ 3 / (3 * rate) := by
  have hintegral : (∫ _ : ℝ in 0..finish, -3 * rate) = mass finish ^ 3 - mass 0 ^ 3 := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le (f := fun t => mass t ^ 3) hfinish (hcontinuous.fun_pow 3)
    · intro t ht
      have hnon := (massPositive t ht).ne'
      have hderiv := (law t ht).fun_pow 3
      have hvalue : (3 : ℝ) * mass t ^ 2 * (-rate / mass t ^ 2) = -3 * rate := by
        field_simp
      simpa [hvalue] using hderiv
    · exact intervalIntegrable_const
  rw [intervalIntegral.integral_const, evaporated] at hintegral
  simp only [sub_zero, zero_pow (by decide : (3 : ℕ) ≠ 0), zero_sub, smul_eq_mul] at hintegral
  apply (eq_div_iff (by positivity : (3 * rate : ℝ) ≠ 0)).2
  linarith

end SolipsisticPhysics
