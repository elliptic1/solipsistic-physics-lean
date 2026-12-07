# Solipsistic Physics in Lean 4

This repository is a mathematical companion to Todd B. Smith's *Solipsistic Physics*. It formalizes equations and arguments from the book in Lean 4 and Mathlib. The [formalization ledger](FORMALIZATION.md) records interpretations, proofs, counterexamples, and open claims. [Book repository](https://github.com/elliptic1/Solipsistic-Physics)

The book's assumptions are explicitly labeled in [Axioms.lean](SolipsisticPhysics/Axioms.lean) as structures or supplied hypotheses. A proof establishes the mathematical conclusion under its stated hypotheses. Physical validity requires empirical evidence. When an earlier claim remains open, a later theorem may take it as an explicit hypothesis, labeled **proved assuming** in the inventory.

## Build

With Elan installed, the toolchain and Mathlib versions are pinned in this checkout.

```sh
lake exe cache get && lake build
lake env lean SolipsisticPhysics/Audit.lean
```

## Keeping the companion in sync

The ledger records the reviewed book revision. When the book changes, review the source diff, update the corresponding ledger rows and Lean statements, and regenerate the table with `python3 scripts/update-claim-table.py`. CI checks the generated table and builds the Lean code.

## Claim inventory

<!-- BEGIN CLAIM TABLE -->

| ID | Chapter or appendix | Statement | Status | Lean name |
| --- | --- | --- | --- | --- |
| P01 | Preface, overview, Part I | Solipsism identifies reality with the sole observer's awareness and interprets existing physics. | informal-not-formalizable | — |
| C01 | 1, relational quantum mechanics | Quantum facts are relative to interacting systems and observers can compare compatible records. | informal-not-formalizable | — |
| C02 | 1, QBism | Quantum states describe agents' expectations and measurement updates beliefs. | informal-not-formalizable | — |
| C03 | 1, participatory universe | Observer participation fixes reality, including delayed-choice histories. | informal-not-formalizable | — |
| C04 | 1, complementarity | Exterior and infalling accounts cannot be jointly witnessed by one observer. | stuck (Needs a global spacetime, communication protocol and specification of the records.) | — |
| C04a | 1, complementarity | The one-observer postulate alone allows a model in which the observer can access both records. | proved assuming the bare awareness predicate and arbitrary record predicates | [`unique_observer_allows_two_records`](SolipsisticPhysics/Continuation.lean) |
| C05 | 1, universe-of-one | Exactly one system satisfies the distinguished awareness predicate. | stated | [`OneObserver`](SolipsisticPhysics/Axioms.lean) |
| C06 | 2.1 | A distinguished timelike worldline is assigned radial coordinate zero, with regular geometry there. | stuck (Needs a smooth Lorentzian manifold and a Cartesian chart at the center.) | — |
| C06a | 2.1 | The coordinate time axis in the Cartesian Minkowski model has strictly timelike tangent. | proved | [`minkowski_center_timelike`](SolipsisticPhysics/Continuation.lean) |
| C07 | 2.1 | Spherical line element has time coefficient minus A times c squared, radial coefficient B and the usual sphere factor. | stated | [`sphericalLineElement`](SolipsisticPhysics/Results.lean) |
| C08 | 2.1 | Counterexample to required metric inhomogeneity: translations preserve constant spatial metric coefficients but move a marked origin. | proved | [`flat_metric_translation`](SolipsisticPhysics/Results.lean), [`translation_moves_marked_origin`](SolipsisticPhysics/Results.lean) |
| C09 | 2.2 | Schwarzschild radius is twice G times mass divided by light speed squared. | stated | [`schwarzschildRadius`](SolipsisticPhysics/Results.lean) |
| C10 | 2.2 | Schwarzschild time factor vanishes exactly at this radius away from the origin. | proved | [`schwarzschildFactor_zero`](SolipsisticPhysics/Results.lean) |
| C11 | 2.2 | Positive-mass Schwarzschild has a central curvature singularity and a global event horizon. | stuck (Requires verified curvature and extension across the coordinate horizon. The origin itself is excluded from the vacuum chart.) | — |
| C11a | 2.2 | Ingoing radial coordinate expression extends the radial block across the coordinate horizon. | proved | [`ingoing_radial_change`](SolipsisticPhysics/Results.lean), [`ingoing_radial_determinant`](SolipsisticPhysics/Results.lean) |
| C11b | 2.2 | Given the Schwarzschild curvature scalar profile 12rₛ²/r⁶, it diverges at zero for positive rₛ. | proved | [`kretschmann_profile_diverges`](SolipsisticPhysics/Results.lean) |
| C11c | 2.2 | An interior radial causal tangent with positive advanced-time velocity points inward. | proved assuming the ingoing radial metric and negative lapse | [`ingoing_interior_radial_velocity`](SolipsisticPhysics/Continuation.lean) |
| C12 | 2.2 | Static de Sitter factor vanishes at the inverse of positive H and is positive inside. | proved | [`deSitterFactor_zero`](SolipsisticPhysics/Results.lean), [`deSitterFactor_pos`](SolipsisticPhysics/Results.lean) |
| C13 | 2.2 | Static de Sitter radial coefficient diverges from inside at the lapse zero. | proved | [`deSitter_radial_reciprocal`](SolipsisticPhysics/Results.lean), [`deSitter_radial_diverges`](SolipsisticPhysics/Results.lean) |
| C13a | 2.2 | Causal access for the central observer ends at the de Sitter event horizon. | stuck (Requires specifying the observer trajectory and verifying the causal past in an extension.) | — |
| C13b | 2.2 | In the flat exponential chart, the central observer can be reached in finite future time from comoving separations strictly within the remaining light-travel distance. Its proper radius is 1/H. | proved assuming the radial null propagation law in the flat exponential chart | [`deSitter_future_comoving_distance`](SolipsisticPhysics/Continuation.lean), [`deSitter_finite_radial_reach`](SolipsisticPhysics/Continuation.lean), [`deSitter_future_proper_distance`](SolipsisticPhysics/Continuation.lean) |
| C14 | 2.2 | One de Sitter patch is designated actual, although the geometry permits equivalent centers. | informal-not-formalizable | — |
| C15 | 2.3 | An offset straight line can miss the observer forever, so a marked center alone does not force geodesic interception. | proved | [`offset_inertial_path`](SolipsisticPhysics/Results.lean) |
| C15a | 2.3 | An inward-pulling metric might force every geodesic to meet the observer. | stuck (No specific metric, domain or class of geodesics is supplied.) | — |
| C16 | 2.3 | A proposed causal relation factors every influence through some event on the observer worldline. | stated | [`ObserverMediation`](SolipsisticPhysics/Axioms.lean) |
| C17 | 2.4 | Moving observer defines a rest frame along the worldline and a personal horizon. | stuck (Needs a worldline, boundary conditions and the causal past of the entire trajectory.) | — |
| C17a | 2.4 | A constant-velocity worldline in Minkowski spacetime has timelike tangent at subluminal speed. | proved | [`moving_inertial_worldline_timelike`](SolipsisticPhysics/Continuation.lean) |
| C18 | 3.1 | Landscape estimate of about 10^500 vacua and the hypothesis that only one supports awareness. | informal-not-formalizable | — |
| C19 | 3.2 | The conscious system has tag one and every other system tag zero. | stated | [`TaggedObserver`](SolipsisticPhysics/Axioms.lean) |
| C20 | 3.2 | Only the uniquely tagged system can have tag one. | proved | [`tag_one_unique`](SolipsisticPhysics/Results.lean) |
| C21 | 3.2–3.4 | Collapse restricted to the tagged observer, unique sentience as initial data, cognitive exclusion and apparent minds. | informal-not-formalizable | — |
| C22 | 3.3 | A positive coupling between neural and environmental entropy rates aligns their signs. | proved | [`entropy_rate_pos`](SolipsisticPhysics/Results.lean) |
| C23 | 4.1–4.2 | Scalar awareness field peaks near the observer, with a proposed curvature source and weak effects. | stuck (Published chapter supplies no evolution equation, source conservation law or detection scale.) | — |
| C23a | 4.1–4.2 | A nonzero source coefficient and field value force zero field slope where the derivative of the metric-proportional scalar source vanishes. | proved assuming local separate conservation in a fixed Cartesian frame | [`metric_source_zero_slope`](SolipsisticPhysics/Continuation.lean) |
| C24 | 4.2–4.4 | Soliton localization, collapse enhancement, exclusion of multiple peaks and identification with integrated information. | informal-not-formalizable | — |
| C25 | 5.1 | A black-hole horizon bounds causal escape and the exterior time delay diverges while infall takes finite proper time. | stuck (Needs global causal structure and a radial geodesic derivation.) | — |
| C25a | 5.1 | An interior radial causal trajectory has nonincreasing areal radius over its parameter interval. | proved assuming the ingoing metric, future orientation and an interior differentiable trajectory | [`ingoing_interior_radius_antitone`](SolipsisticPhysics/Continuation.lean) |
| C26 | 5.2–5.4 | Hawking evaporation raises a conflict with quantum information preservation, and complementarity offers two accounts. | stuck (Needs an evaporation model and a specification of information preservation.) | — |
| C27 | 5.5–5.6 | Horizon separates actual from potential experience, depending on which trajectory is followed. | informal-not-formalizable | — |
| C28 | 5.7 | Horizon entropy scales with area and boundary data may encode bulk information. | stuck (See A16–A20 for the area law and algebraic bounds. Bulk reconstruction needs a specified theory.) | — |
| C29 | 5.8 | Restricting to one viewpoint dissolves the paradox as an interpretive claim. | informal-not-formalizable | — |
| C30 | 6.1–6.2 | Sleep weakens coupling, dreams vary apparent laws, and imagination explores unrealized alternatives. | informal-not-formalizable | — |
| C31 | 6.3–6.6 | Present records constrain history, false memories and personal continuity. Dinosaur and universe ages are illustrative inputs. | informal-not-formalizable | — |
| C32 | 7.1 | Inflation addresses flatness and horizon puzzles. Fine-tuned constants permit structure and observers. | stuck (No inflationary potential, perturbation model or quantitative error criterion in the published section.) | — |
| C32a | 7.1 | In an exponential expansion phase, the curvature term of the Friedmann equation is suppressed by exp(−2N) after N e-folds. | proved assuming exponential scale-factor growth | [`inflation_curvature_dilution`](SolipsisticPhysics/Continuation.lean) |
| C33 | 7.2–7.3 | Particle horizon limits past visibility. Accelerated expansion can produce a distinct future event horizon. | stuck (Needs a scale factor over the relevant history and convergence of the conformal-time integrals.) | — |
| C33a | 7.3 | For the concrete accelerated model a(t)=t² and light speed one, the future comoving horizon at time one is one. | proved | [`power_law_future_horizon`](SolipsisticPhysics/Results.lean) |
| C34 | 7.4 | Low initial entropy and memory accumulation align thermodynamic and experiential time. | informal-not-formalizable | — |
| C35 | 7, §8.5 in print | Closed-universe quantum description is claimed to be trivial without an observer subsystem. | stuck (The published section does not specify the Hilbert space, observer algebra or gravitational model in which the cited result holds.) | — |
| C36 | 7.6 | Andromeda light travel about 2.5 million years, and cosmos interpreted as arranged for one person. | informal-not-formalizable | — |
| C37 | 8.1–8.3 | Big Bang starts cosmic time, low entropy and the observer's history. Apparent cosmic age is 13.8 billion years. | stuck (Needs a solution and a low-entropy measure. Age is an empirical input and the observer identification is interpretive.) | — |
| C38 | 8.4–8.6 | Observer requirements explain initial conditions, fine-tuning and a first moment of awareness. | informal-not-formalizable | — |
| C39 | 9 and Part III | Compatibility with observations, limited predictive power and philosophical consequences of the one-observer interpretation. | informal-not-formalizable | — |
| A00 | Appendix notation | Four coordinates, mostly-plus signature, Einstein summation and natural units are conventions. Physical symbols denote their stated quantities. | informal-not-formalizable | — |
| A01 | Appendix notation and 1.1 | Coordinate line element contracts the metric with the displacement twice. Sphere coefficients use sine squared. | stated | [`coordinateLineElement`](SolipsisticPhysics/Results.lean) |
| A02 | Appendix 1.1 | Quoted solar-mass inputs give a radius between 2.9 and 3 km. | proved | [`solar_radius_bounds`](SolipsisticPhysics/Results.lean) |
| A03 | Appendix 1.2 | Reciprocal Schwarzschild radial factor can be written as radius divided by radius minus Schwarzschild radius. | proved | [`schwarzschild_radial_reciprocal`](SolipsisticPhysics/Results.lean) |
| A04 | Appendix 1.2 | Redshift and the infalling observer's Schwarzschild coordinate-time divergence at the horizon. | stuck (Needs emitter and receiver assumptions and the timelike trajectory. A04a checks the radial null propagation contribution.) | — |
| A04a | Appendix 1.2 | The exterior radial null time contains a divergent logarithmic term at the Schwarzschild radius. | proved | [`schwarzschild_null_time_primitive`](SolipsisticPhysics/Results.lean), [`schwarzschild_delay_diverges`](SolipsisticPhysics/Results.lean) |
| A04b | Appendix 1.2 | The static emitter-to-receiver frequency ratio tends to zero at the horizon for a fixed exterior receiver. | proved assuming the conserved-energy frequency law for static observers | [`static_redshift_ratio_at_horizon`](SolipsisticPhysics/Continuation.lean) |
| A05 | Appendix 1.2 | The angle integral obtained from the radial fall first integral gives the stated proper-time expression, in the equivalent form π r₀ √(r₀/rₛ)/(2c). | proved | [`radial_fall_angle_integral`](SolipsisticPhysics/Results.lean), [`radial_fall_book_form`](SolipsisticPhysics/Results.lean) |
| A05a | Appendix 1.2 | Derive the radial fall first integral and justify the endpoint substitution from rest at r₀ to zero. | stuck (A05c derives the radial speed law from conserved energy and normalization. Proving those inputs for the curve and justifying the original improper endpoints remain open.) | — |
| A05b | Appendix 1.2 | The cosine-squared radius parametrization satisfies the radial energy first integral for a positive starting radius, mass radius and light speed. | proved | [`radial_fall_parameter_equation`](SolipsisticPhysics/Results.lean) |
| A05c | Appendix 1.2 | Radial Schwarzschild fall from rest obeys the radial speed first integral in natural units. | proved assuming conserved Killing energy, unit timelike normalization and release from rest | [`schwarzschild_radial_speed_from_energy`](SolipsisticPhysics/Continuation.lean) |
| A06 | Appendix 1.2 | At three Schwarzschild radii the coefficient is about eight and elapsed time about 80 microseconds for the rounded solar inputs. | proved | [`radial_fall_three_radii_estimate`](SolipsisticPhysics/Results.lean) |
| A07 | Appendix 1.3 | A mental mass is constrained by a radius much less than one meter. | stuck (No detectability threshold or matter model is specified.) | — |
| A07a | Appendix 1.3 | Any positive radius cutoff gives the corresponding upper bound on mental mass through the Schwarzschild radius formula. | proved assuming a supplied radius cutoff | [`mass_under_radius_cutoff`](SolipsisticPhysics/Continuation.lean) |
| A08 | Appendix 2.1 | Static de Sitter uses H equal to square root of Λ/3 and the same sphere coefficients. | proved | [`deSitter_hubble_sq`](SolipsisticPhysics/Results.lean) |
| A09 | Appendix 2.2 | Positive static de Sitter horizon radius is 1/H in natural units. | proved | [`deSitter_lambda_horizon`](SolipsisticPhysics/Results.lean) |
| A10 | Appendix 2.2 | 70 km/s/Mpc is about 2.3×10⁻¹⁸ per second and c/H about 1.3×10²⁶ meters or 14 billion light-years. | proved | [`hubble_distance_bounds`](SolipsisticPhysics/Results.lean) |
| A11 | Appendix 2.2 | The Hubble radius need not equal the particle horizon. For a(t)=t^(2/3) at time one, the particle radius is three and H is two thirds. | proved | [`power_law_particle_horizon`](SolipsisticPhysics/Results.lean) |
| A12 | Appendix 2.3 | De Sitter temperature equals ℏH/(2πkB), with stated value about 2.8×10⁻³⁰ K and below 2.7 K. | proved | [`deSitterTemperature`](SolipsisticPhysics/Results.lean), [`deSitter_temperature_bounds`](SolipsisticPhysics/Results.lean) |
| A13 | Appendix 2.3 | Planck length equals square root of Gℏ/c³ and is approximately 1.6×10⁻³⁵ m. | proved | [`planckLength`](SolipsisticPhysics/Results.lean), [`planck_length_bounds`](SolipsisticPhysics/Results.lean) |
| A14 | Appendix 2.3 | De Sitter entropy uses horizon area and is of order 10¹²² kB. | proved | [`sphereArea`](SolipsisticPhysics/Results.lean), [`horizonEntropy`](SolipsisticPhysics/Results.lean), [`deSitter_entropy_order`](SolipsisticPhysics/Results.lean) |
| A15 | Appendix 2.4 | The horizon is proposed to delimit definite reality and only one patch is real. | informal-not-formalizable | — |
| A16 | Appendix 3.1 | The two Bekenstein–Hawking entropy expressions agree using the Planck length. | proved | [`entropy_planck_eq`](SolipsisticPhysics/Results.lean) |
| A17 | Appendix 3.1 | At rounded radius 3000 m, area is about 1.13×10⁸ m² and entropy about 1.5×10⁵⁴ J/K. | proved | [`solar_area_entropy_bounds`](SolipsisticPhysics/Results.lean) |
| A18 | Appendix 3.1 | Rounded solar black-hole entropy is between 10⁷⁷ and 2×10⁷⁷ nats, or between 10⁷⁷ and 3×10⁷⁷ bits. | proved | [`solar_entropy_nats`](SolipsisticPhysics/Results.lean), [`solar_entropy_bits`](SolipsisticPhysics/Results.lean) |
| A19 | Appendix 3.2 | Bekenstein entropy inequality in terms of energy and enclosing radius. | stated | [`BekensteinBound`](SolipsisticPhysics/Axioms.lean) |
| A20 | Appendix 3.2 | Compactness suffices to derive the area inequality from the energy-radius bound. Without it the implication can fail. | proved | [`area_bound_of_compactness`](SolipsisticPhysics/Results.lean), [`energy_bound_does_not_imply_area_bound`](SolipsisticPhysics/Results.lean) |
| A21 | Appendix 3.3 | Experiential capacity and consciousness are interpreted as horizon information. | informal-not-formalizable | — |
| A22 | Appendix 4.1 | General diagonal areal-radius ansatz in a suitable chart. | stuck (Spherical symmetry alone allows a time-radius cross term. Diagonal areal coordinates require a coordinate choice and can fail on null-radius loci.) | — |
| A22a | Appendix 4.1 | A time-dependent radial shift in Minkowski spacetime introduces a time-radius cross term without changing the angular symmetry. | proved | [`radial_shift_cross_term`](SolipsisticPhysics/Continuation.lean) |
| A23 | Appendix 4.2 | Coefficient limits alone do not guarantee smoothness: the lapse 1+abs(r) has limit one but its restriction along a Cartesian axis is not differentiable at zero. | proved | [`origin_limits_do_not_imply_smoothness`](SolipsisticPhysics/Results.lean) |
| A24 | Appendix 4.3 | Modified de Sitter rational factor and its reciprocal approach one at the origin. | proved | [`modifiedFactor`](SolipsisticPhysics/Results.lean), [`modified_origin_limits`](SolipsisticPhysics/Results.lean) |
| A25 | Appendix 4.3 | The modified lapse has a unique positive zero exactly in the positive-root regime H² greater than 1/r₀² for nonzero r₀. Otherwise it has no zero. | proved | [`modified_horizon_iff`](SolipsisticPhysics/Results.lean), [`modified_no_horizon`](SolipsisticPhysics/Results.lean), [`modified_positive_horizon`](SolipsisticPhysics/Results.lean) |
| A25a | Appendix 4.3 | For nonzero smoothing scale the modified lapse tends to a finite constant at large radius. | proved | [`modified_asymptotic_factor`](SolipsisticPhysics/Results.lean) |
| A26 | Appendix 5.1 | Ideal scalar is the indicator of membership on the worldline. | stated | [`worldlineIndicator`](SolipsisticPhysics/Results.lean) |
| A27 | Appendix 5.2 | Gaussian profile attains one at zero and is strictly below one elsewhere at positive width. Suggested width 10 cm is a model input. | proved | [`gaussianProfile`](SolipsisticPhysics/Results.lean), [`gaussian_peak`](SolipsisticPhysics/Results.lean) |
| A28 | Appendix 5.3 | Appendix couples αΨ² times the metric to the Einstein equation. | stated | [`MetricSourceEquation`](SolipsisticPhysics/Axioms.lean) |
| A29 | Appendix 5.3 | For unit timelike velocity and mostly-plus signature, the effective energy density of the metric-proportional source is minus αΨ². | proved | [`metric_source_energy_contraction`](SolipsisticPhysics/Results.lean) |
| A30 | Appendix 5.4 | The printed arithmetic yields a value between 10⁻⁴ and 2×10⁻⁴ rather than 10⁻¹³. | proved | [`coupling_arithmetic`](SolipsisticPhysics/Results.lean) |
| A30a | Appendix 5.4 | The coefficient is called dimensionless and small enough to evade observation. | stuck (Under the displayed source equation α has stress-energy units for dimensionless Ψ. No independent detection threshold or unit convention fixes the proposed bound.) | — |
| A31 | Appendix 6.1 | The thermodynamic entropy rate of an isolated system is nonnegative. | stated | [`IsolatedEntropyRate`](SolipsisticPhysics/Axioms.lean) |
| A31a | Appendix 6.1 | A total entropy near 10¹⁰³ kB cannot include a component of at least 10¹²² kB if the total is at least the component. | proved | [`entropy_estimates_incompatible`](SolipsisticPhysics/Results.lean) |
| A32 | Appendix 6.2 | Brain entropy strictly increases and is estimated by kB ln of distinguishable configurations, with 10¹¹ neurons and 10¹⁵ synapses. | stuck (No monotonic brain-state model or map from counts to accessible microstates.) | — |
| A33 | Appendix 6.3 | Positive brain-to-universe entropy-rate proportionality, with factor of order 10¹⁰⁰. | stated | [`EntropyCoupling`](SolipsisticPhysics/Axioms.lean) |
| A34 | Appendix 7.1 | Born weights of a normalized finite state are nonnegative and sum to one. | proved | [`born_weights`](SolipsisticPhysics/Results.lean) |
| A34a | Appendix 7.1 | An ideal basis measurement outcome returns the corresponding basis vector, with real amplitudes zero and one. | stated | [`BasisOutcome`](SolipsisticPhysics/Axioms.lean) |
| A35 | Appendix 7.2 | For a real diagonal awareness multiplier, idempotence holds exactly at weights zero or one. A generic smooth profile fails that test. | proved | [`multiplier_projection_iff`](SolipsisticPhysics/Results.lean) |
| A36 | Appendix 7.2 | The denominator normalizes nonzero finite projection branches. A weight of one half gives a counterexample to general normalization. | proved | [`collapse_normalization_counterexample`](SolipsisticPhysics/Results.lean), [`normalized_projection_weight`](SolipsisticPhysics/Results.lean) |
| A37 | Appendix 7.2 | Unobserved superpositions persist indefinitely. | stuck (Needs a dynamical law and an environment model.) | — |
| A38 | Appendix 7.3 | An unknown quantum state cannot be universally cloned. | proved | [`no_linear_cloning`](SolipsisticPhysics/Results.lean) |
| A39 | Appendix 7.3 | Black-hole complementarity interpreted as one accessible copy of information. | stuck (No observer-access or quantum-gravity model is provided.) | — |
| A40 | Appendix 8.1 | First Friedmann equation includes density, spatial curvature and cosmological constant. | stated | [`FriedmannEquations.expansion`](SolipsisticPhysics/Axioms.lean) |
| A41 | Appendix 8.1 | Second Friedmann equation relates acceleration to density plus three times pressure and Λ. | stated | [`FriedmannEquations.acceleration_eq`](SolipsisticPhysics/Axioms.lean) |
| A41a | Appendix 8.1 | The concrete flat model a(t)=t² solves both Friedmann equations with zero Λ and pressure equal to minus two thirds of the specified density. | proved | [`power_law_friedmann_model`](SolipsisticPhysics/Results.lean) |
| A42 | Appendix 8.2 | Critical density 3H²/(8πG) is about 9.5×10⁻²⁷ kg/m³. Flatness with Λ requires total effective density. | proved | [`criticalDensity`](SolipsisticPhysics/Results.lean), [`flat_total_density`](SolipsisticPhysics/Results.lean), [`quoted_critical_density_bounds`](SolipsisticPhysics/Results.lean) |
| A43 | Appendix 8.2–8.3 | Observed density close to critical within 1%, Λ of order 10⁻⁵² m⁻² and anthropic necessity. | informal-not-formalizable | — |
| A44 | Appendix 9 | The first Friedmann equation reduces to the displayed flat form at k=0. | proved | [`flat_friedmann`](SolipsisticPhysics/Results.lean) |
| A44a | Appendix 9 | The undivided projection in the summary can yield a subnormalized vector even for a genuine projection. | proved | [`unnormalized_projection_loses_norm`](SolipsisticPhysics/Continuation.lean) |
| D01 | Physics draft, metric proposals | With the review's linear potential Φ=αr and lapse 1+2Φ, the lapse vanishes at −1/(2α) for nonzero α. | proved | [`linear_lapse_zero`](SolipsisticPhysics/Results.lean) |
| D02 | Physics draft, field coupling | Rank-one source with four-velocity and f(Ψ), taking f(Ψ)=λΨ² as suggested by the review. | stated | [`RankOneSourceEquation`](SolipsisticPhysics/Axioms.lean) |
| D03 | Physics draft, internal experience | Sleep weakens coupling and memories constrain current reconstructions of past states. | informal-not-formalizable | — |
| D04 | Cosmology draft, inflation and initial conditions | Inflation, 10⁻⁶² flatness and 10¹²⁰ vacuum mismatch, near-zero primordial entropy, vanishing scale factor and divergent density. | stuck (Reported estimates need reference epochs and conventions. Limits need a specific cosmology.) | — |
| D04a | Cosmology draft, initial conditions | The scale factor tends to zero and density diverges in the explicit flat a(t)=t² model. | proved assuming the power-law model and its Friedmann density | [`power_law_big_bang_limits`](SolipsisticPhysics/Continuation.lean) |
| D05 | Cosmology draft, horizons | Radial comoving displacement is the integral of the inverse scale factor in units with light speed one. | proved assuming the radial null speed law and interval integrability | [`comoving_displacement_from_null_speed`](SolipsisticPhysics/Continuation.lean) |
| D06 | Cosmology draft and cheat sheet, black holes | Schwarzschild geometry, entropy and bounds repeat C09–C11 and A16–A20. | informal-not-formalizable | — |
| D07 | Review, proposed scalar model | Potential m²(Ψ−1)² is minimized at Ψ=1 for nonzero mass. | proved | [`scalar_potential_min`](SolipsisticPhysics/Results.lean) |
| D08 | Review, action and localization | Proposed kinetic term, gravitational action and coupling to U squared are suggested to localize the field. | stuck (No boundary conditions or dynamics for U. A pointwise minimum at one does not produce spatial localization.) | — |
| D08a | Review, action and localization | The proposed pointwise potential permits a uniform field with zero potential everywhere. | proved | [`review_uniform_minimizer`](SolipsisticPhysics/Continuation.lean) |
| D09 | Cosmology draft, 8.2 | CMB temperature isotropy stated at one part in 10⁵. | informal-not-formalizable | — |
| D10 | Cosmology draft, 9.4 | Solar-mass black hole evaporation lifetime stated as about 10⁶⁷ years. | stuck (Requires a mass-loss law and assumptions about which channels contribute.) | — |
| D10a | Cosmology draft, 9.4 | The complete evaporation time equals the initial mass cubed divided by three times the loss coefficient. | proved assuming inverse-square mass loss with constant coefficient and a continuous trajectory to zero mass | [`evaporation_time_from_mass_loss`](SolipsisticPhysics/Continuation.lean) |
| D11 | Cosmology draft, 10.1 | Penrose initial-state fraction estimated at one in 10^(10^123). | stuck (Needs phase-space measure and entropy normalization.) | — |
| D12 | Physics draft, 4.2 | Four-dimensional spacetime embedded in a larger bulk, with candidate fifth coordinate or an eleven-dimensional model. | informal-not-formalizable | — |
| D13 | Cosmology draft, 8.1 | Flat Friedmann equation uses H = ȧ/a and the physical plus observer-field densities. The vacuum term retains c² in ordinary units. | stuck (See A40 and A44 in natural units. No evolution law or homogeneous model for the added density is specified.) | — |
| D13a | Cosmology draft, 8.1 | The flat Friedmann right side splits into physical density, awareness density and the vacuum term used in the draft. | proved assuming the draft’s additive density and vacuum convention | [`flat_friedmann_split_density`](SolipsisticPhysics/Continuation.lean) |
| D14 | Cosmology draft, 8.2 | Observer-centered FLRW line element, with the flat case given by k=0 in the formula. | stated | [`flrwLineElement`](SolipsisticPhysics/Results.lean) |
| D14a | Cosmology draft, 8.2 | Flat FLRW constant-time slices are described as three-spheres. | stuck (The printed k=0 spatial metric is locally Euclidean. Round three-spheres have positive spatial curvature. No global topology is specified.) | — |
| D15 | Cosmology draft, 8.1 | Weight cosmic histories by observer presence and perturb the inflaton potential by αΨ times an interaction potential. | stuck (No history measure, interactions or slow-roll parameters are fixed.) | — |
| D16 | Physics draft, 2.3 | Every causal path could be required to intersect W. The observer's geodesic could be the only complete one. | stuck (Needs a concrete spacetime and a causal relation. C15 illustrates an offset inertial path in a flat model.) | — |
| D17 | Glossary | CMB recombination age about 380,000 years, dark energy fraction about 68%, and inflation interval around 10⁻³⁶ to 10⁻³² seconds. | informal-not-formalizable | — |
| D18 | Glossary | Definitions of horizons, line elements, geodesics, worldlines, entropy, awareness and related terms are used with the chapter and appendix entries. | informal-not-formalizable | — |

<!-- END CLAIM TABLE -->
