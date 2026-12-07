# Solipsistic Physics formalization

## Progress

The published mathematical appendix has 39 display blocks. The ledger follows the published reading order, then records supplementary draft and review material. Repeated equations are cross-referenced, and related interpretive prose is grouped.

0 proved, 8 stated, 33 stuck, 37 todo, 26 informal-not-formalizable.

## Inventory

| ID | Chapter or section | Statement | Status | Lean file and name |
| --- | --- | --- | --- | --- |
| P01 | Preface, overview, Part I | Solipsism identifies reality with the sole observer's awareness and interprets existing physics. | informal-not-formalizable | — |
| C01 | 1, relational quantum mechanics | Quantum facts are relative to interacting systems and observers can compare compatible records. | informal-not-formalizable | — |
| C02 | 1, QBism | Quantum states describe agents' expectations and measurement updates beliefs. | informal-not-formalizable | — |
| C03 | 1, participatory universe | Observer participation fixes reality, including delayed-choice histories. | informal-not-formalizable | — |
| C04 | 1, complementarity | Exterior and infalling accounts cannot be jointly witnessed by one observer. | stuck (Needs a global spacetime, communication protocol and specification of the records.) | — |
| C05 | 1, universe-of-one | Exactly one system satisfies the distinguished awareness predicate. | stated | `SolipsisticPhysics/Axioms.lean` · `OneObserver` |
| C06 | 2.1 | A distinguished timelike worldline is assigned radial coordinate zero, with regular geometry there. | stuck (Needs a smooth Lorentzian manifold and a Cartesian chart at the center.) | — |
| C07 | 2.1 | Spherical line element has time coefficient minus A times c squared, radial coefficient B and the usual sphere factor. | todo | — |
| C08 | 2.1 | A distinguished observer is claimed to require breaking spatial homogeneity. | stuck (A marked point can break symmetries of the marked structure without breaking homogeneity of the underlying metric.) | — |
| C09 | 2.2 | Schwarzschild radius is twice G times mass divided by light speed squared. | todo | — |
| C10 | 2.2 | Schwarzschild time factor vanishes exactly at this radius away from the origin. | todo | — |
| C11 | 2.2 | Positive-mass Schwarzschild has a central curvature singularity and a global event horizon. | stuck (Requires verified curvature and extension across the coordinate horizon. The origin itself is excluded from the vacuum chart.) | — |
| C11a | 2.2 | Ingoing radial coordinate expression extends the radial block across the coordinate horizon. | todo | — |
| C12 | 2.2 | Static de Sitter factor vanishes at the inverse of positive H and is positive inside. | todo | — |
| C13 | 2.2 | Static de Sitter radial coefficient diverges at the horizon. Causal access for the central observer ends there. | todo | — |
| C14 | 2.2 | One de Sitter patch is designated actual, although the geometry permits equivalent centers. | informal-not-formalizable | — |
| C15 | 2.3 | In a proposed inward-pulling geometry all geodesics might meet the observer's worldline. | stuck (No metric or quantification over curves is given. An explicit counterexample to spherical symmetry alone is possible in Minkowski space.) | — |
| C16 | 2.3 | Influences might all be routed through the observer or restricted by an information horizon. | informal-not-formalizable | — |
| C17 | 2.4 | Moving observer defines a rest frame along the worldline and a personal horizon. | stuck (Needs a worldline, boundary conditions and the causal past of the entire trajectory.) | — |
| C18 | 3.1 | Landscape estimate of about 10^500 vacua and the hypothesis that only one supports awareness. | informal-not-formalizable | — |
| C19 | 3.2 | The conscious system has tag one and every other system tag zero. | stated | `SolipsisticPhysics/Axioms.lean` · `TaggedObserver` |
| C20 | 3.2 | Only the uniquely tagged system can have tag one. | todo | — |
| C21 | 3.2–3.4 | Collapse restricted to the tagged observer, unique sentience as initial data, cognitive exclusion and apparent minds. | informal-not-formalizable | — |
| C22 | 3.3 | A positive coupling between neural and environmental entropy rates aligns their signs. | todo | — |
| C23 | 4.1–4.2 | Scalar awareness field peaks near the observer, with a proposed curvature source and weak effects. | stuck (Published chapter supplies no evolution equation, source conservation law or detection scale.) | — |
| C24 | 4.2–4.4 | Soliton localization, collapse enhancement, exclusion of multiple peaks and identification with integrated information. | informal-not-formalizable | — |
| C25 | 5.1 | A black-hole horizon bounds causal escape and the exterior time delay diverges while infall takes finite proper time. | stuck (Needs global causal structure and a radial geodesic derivation.) | — |
| C26 | 5.2–5.4 | Hawking evaporation raises a conflict with quantum information preservation, and complementarity offers two accounts. | stuck (Needs an evaporation model and a specification of information preservation.) | — |
| C27 | 5.5–5.6 | Horizon separates actual from potential experience, depending on which trajectory is followed. | informal-not-formalizable | — |
| C28 | 5.7 | Horizon entropy scales with area and boundary data may encode bulk information. | stuck (See A16–A20 for the area law and algebraic bounds. Bulk reconstruction needs a specified theory.) | — |
| C29 | 5.8 | Restricting to one viewpoint dissolves the paradox as an interpretive claim. | informal-not-formalizable | — |
| C30 | 6.1–6.2 | Sleep weakens coupling, dreams vary apparent laws, and imagination explores unrealized alternatives. | informal-not-formalizable | — |
| C31 | 6.3–6.6 | Present records constrain history, false memories and personal continuity. Dinosaur and universe ages are illustrative inputs. | informal-not-formalizable | — |
| C32 | 7.1 | Inflation addresses flatness and horizon puzzles. Fine-tuned constants permit structure and observers. | stuck (No inflationary potential, perturbation model or quantitative error criterion in the published section.) | — |
| C33 | 7.2–7.3 | Particle horizon limits past visibility. Accelerated expansion can produce a distinct future event horizon. | stuck (Needs a scale factor over the relevant history and convergence of the conformal-time integrals.) | — |
| C34 | 7.4 | Low initial entropy and memory accumulation align thermodynamic and experiential time. | informal-not-formalizable | — |
| C35 | 7, §8.5 in print | Closed-universe quantum description is claimed to be trivial without an observer subsystem. | stuck (The published section does not specify the Hilbert space, observer algebra or gravitational model in which the cited result holds.) | — |
| C36 | 7.6 | Andromeda light travel about 2.5 million years, and cosmos interpreted as arranged for one person. | informal-not-formalizable | — |
| C37 | 8.1–8.3 | Big Bang starts cosmic time, low entropy and the observer's history. Apparent cosmic age is 13.8 billion years. | stuck (Needs a solution and a low-entropy measure. Age is an empirical input and the observer identification is interpretive.) | — |
| C38 | 8.4–8.6 | Observer requirements explain initial conditions, fine-tuning and a first moment of awareness. | informal-not-formalizable | — |
| C39 | 9 and Part III | Compatibility with observations, limited predictive power and philosophical consequences of the one-observer interpretation. | informal-not-formalizable | — |
| A01 | Appendix notation and 1.1 | Coordinate line element contracts the metric with the displacement twice. Sphere coefficients use sine squared. | todo | — |
| A02 | Appendix 1.1 | Quoted solar-mass inputs give a radius between 2.9 and 3 km. | todo | — |
| A03 | Appendix 1.2 | Reciprocal Schwarzschild radial factor can be written as radius divided by radius minus Schwarzschild radius. | todo | — |
| A04 | Appendix 1.2 | Redshift and Schwarzschild coordinate-time divergence at the horizon. | stuck (Needs emitter/receiver assumptions and a trajectory. A reciprocal pole alone does not prove a time integral diverges.) | — |
| A04a | Appendix 1.2 | The exterior radial null time contains a divergent logarithmic term at the Schwarzschild radius. | todo | — |
| A05 | Appendix 1.2 | Radial fall from rest at exterior r₀ to zero has proper time π rₛ (r₀/rₛ)^(3/2)/(2c). | stuck (Needs radial geodesic first integral and an improper integral with endpoint control.) | — |
| A06 | Appendix 1.2 | At three Schwarzschild radii the coefficient is about eight and elapsed time about 80 microseconds for the rounded solar inputs. | todo | — |
| A07 | Appendix 1.3 | A mental mass is constrained by a radius much less than one meter. | stuck (No detectability threshold or matter model is specified.) | — |
| A08 | Appendix 2.1 | Static de Sitter uses H equal to square root of Λ/3 and the same sphere coefficients. | todo | — |
| A09 | Appendix 2.2 | Positive static de Sitter horizon radius is 1/H in natural units. | todo | — |
| A10 | Appendix 2.2 | 70 km/s/Mpc is about 2.3×10⁻¹⁸ per second and c/H about 1.3×10²⁶ meters or 14 billion light-years. | todo | — |
| A11 | Appendix 2.2 | The Hubble radius is identified with the observable universe horizon. | stuck (False in general. The Hubble radius is an instantaneous scale and a particle horizon depends on the past expansion history.) | — |
| A12 | Appendix 2.3 | De Sitter temperature equals ℏH/(2πkB), with stated value about 2.8×10⁻³⁰ K and below 2.7 K. | todo | — |
| A13 | Appendix 2.3 | Planck length equals square root of Gℏ/c³ and is approximately 1.6×10⁻³⁵ m. | todo | — |
| A14 | Appendix 2.3 | De Sitter entropy uses horizon area and is of order 10¹²² kB. | todo | — |
| A15 | Appendix 2.4 | The horizon is proposed to delimit definite reality and only one patch is real. | informal-not-formalizable | — |
| A16 | Appendix 3.1 | The two Bekenstein–Hawking entropy expressions agree using the Planck length. | todo | — |
| A17 | Appendix 3.1 | At rounded radius 3000 m, area is about 1.13×10⁸ m² and entropy about 1.5×10⁵⁴ J/K. | todo | — |
| A18 | Appendix 3.1 | Solar black-hole entropy has order 10⁷⁷ bits. | stuck (Setting kB to one yields entropy in natural-log units. Conversion to bits requires division by ln 2, which preserves order of magnitude.) | — |
| A19 | Appendix 3.2 | Bekenstein entropy inequality in terms of energy and enclosing radius. | stated | `SolipsisticPhysics/Axioms.lean` · `BekensteinBound` |
| A20 | Appendix 3.2 | Area inequality follows from energy-radius bound only under an extra compactness hypothesis. | todo | — |
| A21 | Appendix 3.3 | Experiential capacity and consciousness are interpreted as horizon information. | informal-not-formalizable | — |
| A22 | Appendix 4.1 | General diagonal areal-radius ansatz in a suitable chart. | stuck (Spherical symmetry alone allows a time-radius cross term. Diagonal areal coordinates require a coordinate choice and can fail on null-radius loci.) | — |
| A23 | Appendix 4.2 | Coefficient limits one imply a smooth Minkowski approach at the center. | todo | — |
| A24 | Appendix 4.3 | Modified de Sitter rational factor and its reciprocal approach one at the origin. | todo | — |
| A25 | Appendix 4.3 | Modified metric allegedly approaches standard de Sitter at radii much larger than r₀ and has a horizon near 1/H. | todo | — |
| A26 | Appendix 5.1 | Ideal scalar is the indicator of membership on the worldline. | todo | — |
| A27 | Appendix 5.2 | Gaussian profile attains one at zero and is strictly below one elsewhere at positive width. Suggested width 10 cm is a model input. | todo | — |
| A28 | Appendix 5.3 | Appendix couples αΨ² times the metric to the Einstein equation. | stated | `SolipsisticPhysics/Axioms.lean` · `MetricSourceEquation` |
| A29 | Appendix 5.3 | The metric-proportional source is a localized effective energy density. | stuck (For mostly-plus signature and unit timelike velocity, contraction gives minus αΨ². A separately conserved metric-proportional source must have constant coefficient.) | — |
| A30 | Appendix 5.4 | Displayed coupling estimate is of order 10⁻¹³ and dimensionless. | todo | — |
| A31 | Appendix 6.1 | Nonnegative thermodynamic entropy rate, and universe entropy 10¹⁰³ kB including cosmological horizon. | stuck (Physical postulate and empirical estimate. Including the A14 horizon entropy conflicts with the indicated order.) | — |
| A32 | Appendix 6.2 | Brain entropy strictly increases and is estimated by kB ln of distinguishable configurations, with 10¹¹ neurons and 10¹⁵ synapses. | stuck (No monotonic brain-state model or map from counts to accessible microstates.) | — |
| A33 | Appendix 6.3 | Positive brain-to-universe entropy-rate proportionality, with factor of order 10¹⁰⁰. | stated | `SolipsisticPhysics/Axioms.lean` · `EntropyCoupling` |
| A34 | Appendix 7.1 | Born weights of a normalized finite state form a probability distribution and a measurement yields a basis state. | todo | — |
| A35 | Appendix 7.2 | Observer operator is multiplication by Ψ in the position representation and is claimed to be a projection. | todo | — |
| A36 | Appendix 7.2 | The proposed denominator normalizes the post-measurement state. | todo | — |
| A37 | Appendix 7.2 | Unobserved superpositions persist indefinitely. | stuck (Needs a dynamical law and an environment model.) | — |
| A38 | Appendix 7.3 | An unknown quantum state cannot be universally cloned. | todo | — |
| A39 | Appendix 7.3 | Black-hole complementarity interpreted as one accessible copy of information. | stuck (No observer-access or quantum-gravity model is provided.) | — |
| A40 | Appendix 8.1 | First Friedmann equation includes density, spatial curvature and cosmological constant. | stated | `SolipsisticPhysics/Axioms.lean` · `FriedmannEquations.expansion` |
| A41 | Appendix 8.1 | Second Friedmann equation relates acceleration to density plus three times pressure and Λ. | stated | `SolipsisticPhysics/Axioms.lean` · `FriedmannEquations.acceleration_eq` |
| A42 | Appendix 8.2 | Critical density 3H²/(8πG) is about 9.5×10⁻²⁷ kg/m³. Flatness with Λ requires total effective density. | todo | — |
| A43 | Appendix 8.2–8.3 | Observed density close to critical within 1%, Λ of order 10⁻⁵² m⁻² and anthropic necessity. | informal-not-formalizable | — |
| A44 | Appendix 9 | Reduced flat Friedmann formula and repeated formulas A01, A09, A16, A20, A28 and A35. Collapse is printed without normalization. | todo | — |
| D01 | Physics draft, metric proposals | Linear lapse choice from review, radial information profile and observer potential. Information function unspecified. | todo | — |
| D02 | Physics draft, field coupling | Rank-one source with four-velocity and f(Ψ), taking f(Ψ)=λΨ² as suggested by the review. | stated | `SolipsisticPhysics/Axioms.lean` · `RankOneSourceEquation` |
| D03 | Physics draft, internal experience | Sleep weakens coupling and memories constrain current reconstructions of past states. | informal-not-formalizable | — |
| D04 | Cosmology draft, inflation and initial conditions | Inflation, 10⁻⁶² flatness and 10¹²⁰ vacuum mismatch, near-zero primordial entropy, vanishing scale factor and divergent density. | stuck (Reported estimates need reference epochs and conventions. Limits need a specific cosmology.) | — |
| D05 | Cosmology draft, horizons | Comoving light horizon from inverse scale factor integrated over time. | stuck (Requires a specified scale factor and endpoint convergence.) | — |
| D06 | Cosmology draft and cheat sheet, black holes | Schwarzschild geometry, entropy and bounds repeat C09–C11 and A16–A20. | informal-not-formalizable | — |
| D07 | Review, proposed scalar model | Potential m²(Ψ−1)² is minimized at Ψ=1 for nonzero mass. | todo | — |
| D08 | Review, action and localization | Proposed kinetic term, gravitational action and coupling to U squared are suggested to localize the field. | stuck (No boundary conditions or dynamics for U. A pointwise minimum at one does not produce spatial localization.) | — |
| D09 | Cosmology draft, 8.2 | CMB temperature isotropy stated at one part in 10⁵. | informal-not-formalizable | — |
| D10 | Cosmology draft, 9.4 | Solar-mass black hole evaporation lifetime stated as about 10⁶⁷ years. | stuck (Requires a mass-loss law and assumptions about which channels contribute.) | — |
| D11 | Cosmology draft, 10.1 | Penrose initial-state fraction estimated at one in 10^(10^123). | stuck (Needs phase-space measure and entropy normalization.) | — |
| D12 | Physics draft, 4.2 | Four-dimensional spacetime embedded in a larger bulk, with candidate fifth coordinate or an eleven-dimensional model. | informal-not-formalizable | — |
| D13 | Cosmology draft, 8.1 | Flat Friedmann equation uses H = ȧ/a and the physical plus observer-field densities. The vacuum term retains c² in ordinary units. | stuck (See A40 and A44 in natural units. No evolution law or homogeneous model for the added density is specified.) | — |
| D14 | Cosmology draft, 8.2 | Observer-centered FLRW line element in the flat case. The draft calls constant-time slices three-spheres. | todo | — |
| D15 | Cosmology draft, 8.1 | Weight cosmic histories by observer presence and perturb the inflaton potential by αΨ times an interaction potential. | stuck (No history measure, interactions or slow-roll parameters are fixed.) | — |
| D16 | Physics draft, 2.3 | Every causal path could be required to intersect W. The observer's geodesic could be the only complete one. | stuck (Needs a concrete spacetime and a causal relation. C15 illustrates an offset inertial path in a flat model.) | — |
| D17 | Glossary | CMB recombination age about 380,000 years, dark energy fraction about 68%, and inflation interval around 10⁻³⁶ to 10⁻³² seconds. | informal-not-formalizable | — |
| D18 | Glossary | Definitions of horizons, line elements, geodesics, worldlines, entropy, awareness and related terms are used with the chapter and appendix entries. | informal-not-formalizable | — |
