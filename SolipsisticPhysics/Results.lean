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

end SolipsisticPhysics
