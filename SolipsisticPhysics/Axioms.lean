import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

noncomputable section

namespace SolipsisticPhysics

/-- The book's one-observer postulate, relative to a predicate for awareness. -/
structure OneObserver (System : Type) where
  aware : System → Prop
  uniqueObserver : ∃! s, aware s

/-- Chapter 3's idealized binary tag, which is a separate model from the
appendix's smooth radial profile. -/
structure TaggedObserver (System : Type) extends OneObserver System where
  tag : System → ℝ
  tag_one_iff : ∀ s, tag s = 1 ↔ aware s
  tag_zero : ∀ s, ¬ aware s → tag s = 0

/-- The proposed observer mediation condition, relative to a supplied
causal relation and a set of events on the observer worldline. -/
structure ObserverMediation {Event : Type} (worldline : Set Event)
    (causallyPrecedes : Event → Event → Prop) : Prop where
  factors_through_observer : ∀ a b, causallyPrecedes a b →
    ∃ w ∈ worldline, causallyPrecedes a w ∧ causallyPrecedes w b

/-- A basis measurement in the textbook outcome model. The recorded
state is modeled by an amplitude for each basis position. -/
structure BasisOutcome {Index : Type} (amplitudes : Index → ℝ) (outcome : Index) : Prop where
  selected : amplitudes outcome = 1
  rejected : ∀ i, i ≠ outcome → amplitudes i = 0

/-- The proposed entropy-rate coupling, supplied as an assumption at a given time. -/
structure EntropyCoupling (brainRate otherRate : ℝ) where
  factor : ℝ
  factor_pos : 0 < factor
  rate_eq : otherRate = factor * brainRate

/-- The thermodynamic second law as stated for the rate of entropy change
of an isolated system. -/
structure IsolatedEntropyRate (rate : ℝ) : Prop where
  nonnegative : 0 ≤ rate

/-- The appendix's entropy bound, used as a physical assumption for a system
within its domain of applicability. -/
structure BekensteinBound (entropy boltzmann energy radius hbar lightSpeed : ℝ) : Prop where
  bound : entropy ≤ 2 * Real.pi * boltzmann * energy * radius / (hbar * lightSpeed)

/-- The appendix's modified Einstein equation at a point in a coordinate
chart. The Einstein tensor and metric are supplied by the geometric model. -/
structure MetricSourceEquation
    (einstein metric matter : Fin 4 → Fin 4 → ℝ)
    (Λ G c α ψ : ℝ) : Prop where
  field_eq : ∀ i j, einstein i j + Λ * metric i j =
    (8 * Real.pi * G / c ^ 4) * (matter i j + α * ψ ^ 2 * metric i j)

/-- The first Friedmann equation as a pointwise assumption. -/
def firstFriedmannRHS (G ρ k a Λ : ℝ) : ℝ :=
  8 * Real.pi * G * ρ / 3 - k / a ^ 2 + Λ / 3

/-- The second Friedmann equation's acceleration term. -/
def accelerationFriedmannRHS (G ρ p Λ : ℝ) : ℝ :=
  -(4 * Real.pi * G / 3) * (ρ + 3 * p) + Λ / 3

/-- The appendix's Friedmann equations in units with light speed one.
Here acceleration is the second derivative of the scale factor. -/
structure FriedmannEquations (G H ρ p k a Λ acceleration : ℝ) : Prop where
  expansion : H ^ 2 = firstFriedmannRHS G ρ k a Λ
  acceleration_eq : acceleration / a = accelerationFriedmannRHS G ρ p Λ

/-- The longer draft's distinct rank-one coupling, with its printed sign
for the cosmological term and the review's quadratic choice of coupling. -/
structure RankOneSourceEquation
    (einstein metric matter : Fin 4 → Fin 4 → ℝ) (velocity : Fin 4 → ℝ)
    (G Λ κ coupling ψ : ℝ) : Prop where
  field_eq : ∀ i j, einstein i j =
    8 * Real.pi * G * matter i j + Λ * metric i j + κ * (coupling * ψ ^ 2) * velocity i * velocity j

end SolipsisticPhysics
