# Solipsistic Physics formalization

## Progress

The published mathematical appendix has 39 display blocks. The ledger follows the published reading order, then records supplementary draft and review material. Repeated equations are cross-referenced, and related interpretive prose is grouped.
Reviewed book revision [`bcfc7e5`](https://github.com/elliptic1/Solipsistic-Physics/tree/bcfc7e55b6dea5b69d9a139a5f1fcdba0791d06b). Changes since the local source used for the initial pass affect the opening prose, illustrations, and typesetting.

62 proved, 16 stated, 30 stuck, 0 todo, 26 informal-not-formalizable. The proved total includes results with explicitly named hypotheses.

## Inventory

| ID | Chapter or section | Statement | Status | Lean file and name |
| --- | --- | --- | --- | --- |
| P01 | Preface, overview, Part I | Solipsism identifies reality with the sole observer's awareness and interprets existing physics. | informal-not-formalizable | — |
| C01 | 1, relational quantum mechanics | Quantum facts are relative to interacting systems and observers can compare compatible records. | informal-not-formalizable | — |
| C02 | 1, QBism | Quantum states describe agents' expectations and measurement updates beliefs. | informal-not-formalizable | — |
| C03 | 1, participatory universe | Observer participation fixes reality, including delayed-choice histories. | informal-not-formalizable | — |
| C04 | 1, complementarity | Exterior and infalling accounts cannot be jointly witnessed by one observer. | stuck (Needs a global spacetime, communication protocol and specification of the records.) | — |
| C04a | 1, complementarity | The one-observer postulate alone allows a model in which the observer can access both records. | proved assuming the bare awareness predicate and arbitrary record predicates | `SolipsisticPhysics/Continuation.lean` · `unique_observer_allows_two_records` |
| C05 | 1, universe-of-one | Exactly one system satisfies the distinguished awareness predicate. | stated | `SolipsisticPhysics/Axioms.lean` · `OneObserver` |
| C06 | 2.1 | A distinguished timelike worldline is assigned radial coordinate zero, with regular geometry there. | stuck (Needs a smooth Lorentzian manifold and a Cartesian chart at the center.) | — |
| C06a | 2.1 | The coordinate time axis in the Cartesian Minkowski model has strictly timelike tangent. | proved | `SolipsisticPhysics/Continuation.lean` · `minkowski_center_timelike` |
| C07 | 2.1 | Spherical line element has time coefficient minus A times c squared, radial coefficient B and the usual sphere factor. | stated | `SolipsisticPhysics/Results.lean` · `sphericalLineElement` |
| C08 | 2.1 | Counterexample to required metric inhomogeneity: translations preserve constant spatial metric coefficients but move a marked origin. | proved | `SolipsisticPhysics/Results.lean` · `flat_metric_translation`, `translation_moves_marked_origin` |
| C09 | 2.2 | Schwarzschild radius is twice G times mass divided by light speed squared. | stated | `SolipsisticPhysics/Results.lean` · `schwarzschildRadius` |
| C10 | 2.2 | Schwarzschild time factor vanishes exactly at this radius away from the origin. | proved | `SolipsisticPhysics/Results.lean` · `schwarzschildFactor_zero` |
| C11 | 2.2 | Positive-mass Schwarzschild has a central curvature singularity and a global event horizon. | stuck (Requires verified curvature and extension across the coordinate horizon. The origin itself is excluded from the vacuum chart.) | — |
| C11a | 2.2 | Ingoing radial coordinate expression extends the radial block across the coordinate horizon. | proved | `SolipsisticPhysics/Results.lean` · `ingoing_radial_change`, `ingoing_radial_determinant` |
| C11b | 2.2 | Given the Schwarzschild curvature scalar profile 12rₛ²/r⁶, it diverges at zero for positive rₛ. | proved | `SolipsisticPhysics/Results.lean` · `kretschmann_profile_diverges` |
| C11c | 2.2 | An interior radial causal tangent with positive advanced-time velocity points inward. | proved assuming the ingoing radial metric and negative lapse | `SolipsisticPhysics/Continuation.lean` · `ingoing_interior_radial_velocity` |
| C12 | 2.2 | Static de Sitter factor vanishes at the inverse of positive H and is positive inside. | proved | `SolipsisticPhysics/Results.lean` · `deSitterFactor_zero`, `deSitterFactor_pos` |
| C13 | 2.2 | Static de Sitter radial coefficient diverges from inside at the lapse zero. | proved | `SolipsisticPhysics/Results.lean` · `deSitter_radial_reciprocal`, `deSitter_radial_diverges` |
| C13a | 2.2 | Causal access for the central observer ends at the de Sitter event horizon. | stuck (Requires specifying the observer trajectory and verifying the causal past in an extension.) | — |
| C13b | 2.2 | In the flat exponential chart, the central observer can be reached in finite future time from comoving separations strictly within the remaining light-travel distance. Its proper radius is 1/H. | proved assuming the radial null propagation law in the flat exponential chart | `SolipsisticPhysics/Continuation.lean` · `deSitter_future_comoving_distance`, `deSitter_finite_radial_reach`, `deSitter_future_proper_distance` |
| C14 | 2.2 | One de Sitter patch is designated actual, although the geometry permits equivalent centers. | informal-not-formalizable | — |
| C15 | 2.3 | An offset straight line can miss the observer forever, so a marked center alone does not force geodesic interception. | proved | `SolipsisticPhysics/Results.lean` · `offset_inertial_path` |
| C15a | 2.3 | An inward-pulling metric might force every geodesic to meet the observer. | stuck (No specific metric, domain or class of geodesics is supplied.) | — |
| C16 | 2.3 | A proposed causal relation factors every influence through some event on the observer worldline. | stated | `SolipsisticPhysics/Axioms.lean` · `ObserverMediation` |
| C17 | 2.4 | Moving observer defines a rest frame along the worldline and a personal horizon. | stuck (Needs a worldline, boundary conditions and the causal past of the entire trajectory.) | — |
| C17a | 2.4 | A constant-velocity worldline in Minkowski spacetime has timelike tangent at subluminal speed. | proved | `SolipsisticPhysics/Continuation.lean` · `moving_inertial_worldline_timelike` |
| C18 | 3.1 | Landscape estimate of about 10^500 vacua and the hypothesis that only one supports awareness. | informal-not-formalizable | — |
| C19 | 3.2 | The conscious system has tag one and every other system tag zero. | stated | `SolipsisticPhysics/Axioms.lean` · `TaggedObserver` |
| C20 | 3.2 | Only the uniquely tagged system can have tag one. | proved | `SolipsisticPhysics/Results.lean` · `tag_one_unique` |
| C21 | 3.2–3.4 | Collapse restricted to the tagged observer, unique sentience as initial data, cognitive exclusion and apparent minds. | informal-not-formalizable | — |
| C22 | 3.3 | A positive coupling between neural and environmental entropy rates aligns their signs. | proved | `SolipsisticPhysics/Results.lean` · `entropy_rate_pos` |
| C23 | 4.1–4.2 | Scalar awareness field peaks near the observer, with a proposed curvature source and weak effects. | stuck (Published chapter supplies no evolution equation, source conservation law or detection scale.) | — |
| C23a | 4.1–4.2 | A nonzero source coefficient and field value force zero field slope where the derivative of the metric-proportional scalar source vanishes. | proved assuming local separate conservation in a fixed Cartesian frame | `SolipsisticPhysics/Continuation.lean` · `metric_source_zero_slope` |
| C24 | 4.2–4.4 | Soliton localization, collapse enhancement, exclusion of multiple peaks and identification with integrated information. | informal-not-formalizable | — |
| C25 | 5.1 | A black-hole horizon bounds causal escape and the exterior time delay diverges while infall takes finite proper time. | stuck (Needs global causal structure and a radial geodesic derivation.) | — |
| C25a | 5.1 | An interior radial causal trajectory has nonincreasing areal radius over its parameter interval. | proved assuming the ingoing metric, future orientation and an interior differentiable trajectory | `SolipsisticPhysics/Continuation.lean` · `ingoing_interior_radius_antitone` |
| C26 | 5.2–5.4 | Hawking evaporation raises a conflict with quantum information preservation, and complementarity offers two accounts. | stuck (Needs an evaporation model and a specification of information preservation.) | — |
| C27 | 5.5–5.6 | Horizon separates actual from potential experience, depending on which trajectory is followed. | informal-not-formalizable | — |
| C28 | 5.7 | Horizon entropy scales with area and boundary data may encode bulk information. | stuck (See A16–A20 for the area law and algebraic bounds. Bulk reconstruction needs a specified theory.) | — |
| C29 | 5.8 | Restricting to one viewpoint dissolves the paradox as an interpretive claim. | informal-not-formalizable | — |
| C30 | 6.1–6.2 | Sleep weakens coupling, dreams vary apparent laws, and imagination explores unrealized alternatives. | informal-not-formalizable | — |
| C31 | 6.3–6.6 | Present records constrain history, false memories and personal continuity. Dinosaur and universe ages are illustrative inputs. | informal-not-formalizable | — |
| C32 | 7.1 | Inflation addresses flatness and horizon puzzles. Fine-tuned constants permit structure and observers. | stuck (No inflationary potential, perturbation model or quantitative error criterion in the published section.) | — |
| C32a | 7.1 | In an exponential expansion phase, the curvature term of the Friedmann equation is suppressed by exp(−2N) after N e-folds. | proved assuming exponential scale-factor growth | `SolipsisticPhysics/Continuation.lean` · `inflation_curvature_dilution` |
| C33 | 7.2–7.3 | Particle horizon limits past visibility. Accelerated expansion can produce a distinct future event horizon. | stuck (Needs a scale factor over the relevant history and convergence of the conformal-time integrals.) | — |
| C33a | 7.3 | For the concrete accelerated model a(t)=t² and light speed one, the future comoving horizon at time one is one. | proved | `SolipsisticPhysics/Results.lean` · `power_law_future_horizon` |
| C34 | 7.4 | Low initial entropy and memory accumulation align thermodynamic and experiential time. | informal-not-formalizable | — |
| C35 | 7, §8.5 in print | Closed-universe quantum description is claimed to be trivial without an observer subsystem. | stuck (The published section does not specify the Hilbert space, observer algebra or gravitational model in which the cited result holds.) | — |
| C36 | 7.6 | Andromeda light travel about 2.5 million years, and cosmos interpreted as arranged for one person. | informal-not-formalizable | — |
| C37 | 8.1–8.3 | Big Bang starts cosmic time, low entropy and the observer's history. Apparent cosmic age is 13.8 billion years. | stuck (Needs a solution and a low-entropy measure. Age is an empirical input and the observer identification is interpretive.) | — |
| C38 | 8.4–8.6 | Observer requirements explain initial conditions, fine-tuning and a first moment of awareness. | informal-not-formalizable | — |
| C39 | 9 and Part III | Compatibility with observations, limited predictive power and philosophical consequences of the one-observer interpretation. | informal-not-formalizable | — |
| A00 | Appendix notation | Four coordinates, mostly-plus signature, Einstein summation and natural units are conventions. Physical symbols denote their stated quantities. | informal-not-formalizable | — |
| A01 | Appendix notation and 1.1 | Coordinate line element contracts the metric with the displacement twice. Sphere coefficients use sine squared. | stated | `SolipsisticPhysics/Results.lean` · `coordinateLineElement` |
| A02 | Appendix 1.1 | Quoted solar-mass inputs give a radius between 2.9 and 3 km. | proved | `SolipsisticPhysics/Results.lean` · `solar_radius_bounds` |
| A03 | Appendix 1.2 | Reciprocal Schwarzschild radial factor can be written as radius divided by radius minus Schwarzschild radius. | proved | `SolipsisticPhysics/Results.lean` · `schwarzschild_radial_reciprocal` |
| A04 | Appendix 1.2 | Redshift and the infalling observer's Schwarzschild coordinate-time divergence at the horizon. | stuck (Needs emitter and receiver assumptions and the timelike trajectory. A04a checks the radial null propagation contribution.) | — |
| A04a | Appendix 1.2 | The exterior radial null time contains a divergent logarithmic term at the Schwarzschild radius. | proved | `SolipsisticPhysics/Results.lean` · `schwarzschild_null_time_primitive`, `schwarzschild_delay_diverges` |
| A04b | Appendix 1.2 | The static emitter-to-receiver frequency ratio tends to zero at the horizon for a fixed exterior receiver. | proved assuming the conserved-energy frequency law for static observers | `SolipsisticPhysics/Continuation.lean` · `static_redshift_ratio_at_horizon` |
| A05 | Appendix 1.2 | The angle integral obtained from the radial fall first integral gives the stated proper-time expression, in the equivalent form π r₀ √(r₀/rₛ)/(2c). | proved | `SolipsisticPhysics/Results.lean` · `radial_fall_angle_integral`, `radial_fall_book_form` |
| A05a | Appendix 1.2 | Derive the radial fall first integral and justify the endpoint substitution from rest at r₀ to zero. | stuck (A05c derives the radial speed law from conserved energy and normalization. Proving those inputs for the curve and justifying the original improper endpoints remain open.) | — |
| A05b | Appendix 1.2 | The cosine-squared radius parametrization satisfies the radial energy first integral for a positive starting radius, mass radius and light speed. | proved | `SolipsisticPhysics/Results.lean` · `radial_fall_parameter_equation` |
| A05c | Appendix 1.2 | Radial Schwarzschild fall from rest obeys the radial speed first integral in natural units. | proved assuming conserved Killing energy, unit timelike normalization and release from rest | `SolipsisticPhysics/Continuation.lean` · `schwarzschild_radial_speed_from_energy` |
| A06 | Appendix 1.2 | At three Schwarzschild radii the coefficient is about eight and elapsed time about 80 microseconds for the rounded solar inputs. | proved | `SolipsisticPhysics/Results.lean` · `radial_fall_three_radii_estimate` |
| A07 | Appendix 1.3 | A mental mass is constrained by a radius much less than one meter. | stuck (No detectability threshold or matter model is specified.) | — |
| A07a | Appendix 1.3 | Any positive radius cutoff gives the corresponding upper bound on mental mass through the Schwarzschild radius formula. | proved assuming a supplied radius cutoff | `SolipsisticPhysics/Continuation.lean` · `mass_under_radius_cutoff` |
| A08 | Appendix 2.1 | Static de Sitter uses H equal to square root of Λ/3 and the same sphere coefficients. | proved | `SolipsisticPhysics/Results.lean` · `deSitter_hubble_sq` |
| A09 | Appendix 2.2 | Positive static de Sitter horizon radius is 1/H in natural units. | proved | `SolipsisticPhysics/Results.lean` · `deSitter_lambda_horizon` |
| A10 | Appendix 2.2 | 70 km/s/Mpc is about 2.3×10⁻¹⁸ per second and c/H about 1.3×10²⁶ meters or 14 billion light-years. | proved | `SolipsisticPhysics/Results.lean` · `hubble_distance_bounds` |
| A11 | Appendix 2.2 | The Hubble radius need not equal the particle horizon. For a(t)=t^(2/3) at time one, the particle radius is three and H is two thirds. | proved | `SolipsisticPhysics/Results.lean` · `power_law_particle_horizon` |
| A12 | Appendix 2.3 | De Sitter temperature equals ℏH/(2πkB), with stated value about 2.8×10⁻³⁰ K and below 2.7 K. | proved | `SolipsisticPhysics/Results.lean` · `deSitterTemperature`, `deSitter_temperature_bounds` |
| A13 | Appendix 2.3 | Planck length equals square root of Gℏ/c³ and is approximately 1.6×10⁻³⁵ m. | proved | `SolipsisticPhysics/Results.lean` · `planckLength`, `planck_length_bounds` |
| A14 | Appendix 2.3 | De Sitter entropy uses horizon area and is of order 10¹²² kB. | proved | `SolipsisticPhysics/Results.lean` · `sphereArea`, `horizonEntropy`, `deSitter_entropy_order` |
| A15 | Appendix 2.4 | The horizon is proposed to delimit definite reality and only one patch is real. | informal-not-formalizable | — |
| A16 | Appendix 3.1 | The two Bekenstein–Hawking entropy expressions agree using the Planck length. | proved | `SolipsisticPhysics/Results.lean` · `entropy_planck_eq` |
| A17 | Appendix 3.1 | At rounded radius 3000 m, area is about 1.13×10⁸ m² and entropy about 1.5×10⁵⁴ J/K. | proved | `SolipsisticPhysics/Results.lean` · `solar_area_entropy_bounds` |
| A18 | Appendix 3.1 | Rounded solar black-hole entropy is between 10⁷⁷ and 2×10⁷⁷ nats, or between 10⁷⁷ and 3×10⁷⁷ bits. | proved | `SolipsisticPhysics/Results.lean` · `solar_entropy_nats`, `solar_entropy_bits` |
| A19 | Appendix 3.2 | Bekenstein entropy inequality in terms of energy and enclosing radius. | stated | `SolipsisticPhysics/Axioms.lean` · `BekensteinBound` |
| A20 | Appendix 3.2 | Compactness suffices to derive the area inequality from the energy-radius bound. Without it the implication can fail. | proved | `SolipsisticPhysics/Results.lean` · `area_bound_of_compactness`, `energy_bound_does_not_imply_area_bound` |
| A21 | Appendix 3.3 | Experiential capacity and consciousness are interpreted as horizon information. | informal-not-formalizable | — |
| A22 | Appendix 4.1 | General diagonal areal-radius ansatz in a suitable chart. | stuck (Spherical symmetry alone allows a time-radius cross term. Diagonal areal coordinates require a coordinate choice and can fail on null-radius loci.) | — |
| A22a | Appendix 4.1 | A time-dependent radial shift in Minkowski spacetime introduces a time-radius cross term without changing the angular symmetry. | proved | `SolipsisticPhysics/Continuation.lean` · `radial_shift_cross_term` |
| A23 | Appendix 4.2 | Coefficient limits alone do not guarantee smoothness: the lapse 1+abs(r) has limit one but its restriction along a Cartesian axis is not differentiable at zero. | proved | `SolipsisticPhysics/Results.lean` · `origin_limits_do_not_imply_smoothness` |
| A24 | Appendix 4.3 | Modified de Sitter rational factor and its reciprocal approach one at the origin. | proved | `SolipsisticPhysics/Results.lean` · `modifiedFactor`, `modified_origin_limits` |
| A25 | Appendix 4.3 | The modified lapse has a unique positive zero exactly in the positive-root regime H² greater than 1/r₀² for nonzero r₀. Otherwise it has no zero. | proved | `SolipsisticPhysics/Results.lean` · `modified_horizon_iff`, `modified_no_horizon`, `modified_positive_horizon` |
| A25a | Appendix 4.3 | For nonzero smoothing scale the modified lapse tends to a finite constant at large radius. | proved | `SolipsisticPhysics/Results.lean` · `modified_asymptotic_factor` |
| A26 | Appendix 5.1 | Ideal scalar is the indicator of membership on the worldline. | stated | `SolipsisticPhysics/Results.lean` · `worldlineIndicator` |
| A27 | Appendix 5.2 | Gaussian profile attains one at zero and is strictly below one elsewhere at positive width. Suggested width 10 cm is a model input. | proved | `SolipsisticPhysics/Results.lean` · `gaussianProfile`, `gaussian_peak` |
| A28 | Appendix 5.3 | Appendix couples αΨ² times the metric to the Einstein equation. | stated | `SolipsisticPhysics/Axioms.lean` · `MetricSourceEquation` |
| A29 | Appendix 5.3 | For unit timelike velocity and mostly-plus signature, the effective energy density of the metric-proportional source is minus αΨ². | proved | `SolipsisticPhysics/Results.lean` · `metric_source_energy_contraction` |
| A30 | Appendix 5.4 | The printed arithmetic yields a value between 10⁻⁴ and 2×10⁻⁴ rather than 10⁻¹³. | proved | `SolipsisticPhysics/Results.lean` · `coupling_arithmetic` |
| A30a | Appendix 5.4 | The coefficient is called dimensionless and small enough to evade observation. | stuck (Under the displayed source equation α has stress-energy units for dimensionless Ψ. No independent detection threshold or unit convention fixes the proposed bound.) | — |
| A31 | Appendix 6.1 | The thermodynamic entropy rate of an isolated system is nonnegative. | stated | `SolipsisticPhysics/Axioms.lean` · `IsolatedEntropyRate` |
| A31a | Appendix 6.1 | A total entropy near 10¹⁰³ kB cannot include a component of at least 10¹²² kB if the total is at least the component. | proved | `SolipsisticPhysics/Results.lean` · `entropy_estimates_incompatible` |
| A32 | Appendix 6.2 | Brain entropy strictly increases and is estimated by kB ln of distinguishable configurations, with 10¹¹ neurons and 10¹⁵ synapses. | stuck (No monotonic brain-state model or map from counts to accessible microstates.) | — |
| A33 | Appendix 6.3 | Positive brain-to-universe entropy-rate proportionality, with factor of order 10¹⁰⁰. | stated | `SolipsisticPhysics/Axioms.lean` · `EntropyCoupling` |
| A34 | Appendix 7.1 | Born weights of a normalized finite state are nonnegative and sum to one. | proved | `SolipsisticPhysics/Results.lean` · `born_weights` |
| A34a | Appendix 7.1 | An ideal basis measurement outcome returns the corresponding basis vector, with real amplitudes zero and one. | stated | `SolipsisticPhysics/Axioms.lean` · `BasisOutcome` |
| A35 | Appendix 7.2 | For a real diagonal awareness multiplier, idempotence holds exactly at weights zero or one. A generic smooth profile fails that test. | proved | `SolipsisticPhysics/Results.lean` · `multiplier_projection_iff` |
| A36 | Appendix 7.2 | The denominator normalizes nonzero finite projection branches. A weight of one half gives a counterexample to general normalization. | proved | `SolipsisticPhysics/Results.lean` · `collapse_normalization_counterexample`, `normalized_projection_weight` |
| A37 | Appendix 7.2 | Unobserved superpositions persist indefinitely. | stuck (Needs a dynamical law and an environment model.) | — |
| A38 | Appendix 7.3 | An unknown quantum state cannot be universally cloned. | proved | `SolipsisticPhysics/Results.lean` · `no_linear_cloning` |
| A39 | Appendix 7.3 | Black-hole complementarity interpreted as one accessible copy of information. | stuck (No observer-access or quantum-gravity model is provided.) | — |
| A40 | Appendix 8.1 | First Friedmann equation includes density, spatial curvature and cosmological constant. | stated | `SolipsisticPhysics/Axioms.lean` · `FriedmannEquations.expansion` |
| A41 | Appendix 8.1 | Second Friedmann equation relates acceleration to density plus three times pressure and Λ. | stated | `SolipsisticPhysics/Axioms.lean` · `FriedmannEquations.acceleration_eq` |
| A41a | Appendix 8.1 | The concrete flat model a(t)=t² solves both Friedmann equations with zero Λ and pressure equal to minus two thirds of the specified density. | proved | `SolipsisticPhysics/Results.lean` · `power_law_friedmann_model` |
| A42 | Appendix 8.2 | Critical density 3H²/(8πG) is about 9.5×10⁻²⁷ kg/m³. Flatness with Λ requires total effective density. | proved | `SolipsisticPhysics/Results.lean` · `criticalDensity`, `flat_total_density`, `quoted_critical_density_bounds` |
| A43 | Appendix 8.2–8.3 | Observed density close to critical within 1%, Λ of order 10⁻⁵² m⁻² and anthropic necessity. | informal-not-formalizable | — |
| A44 | Appendix 9 | The first Friedmann equation reduces to the displayed flat form at k=0. | proved | `SolipsisticPhysics/Results.lean` · `flat_friedmann` |
| A44a | Appendix 9 | The undivided projection in the summary can yield a subnormalized vector even for a genuine projection. | proved | `SolipsisticPhysics/Continuation.lean` · `unnormalized_projection_loses_norm` |
| D01 | Physics draft, metric proposals | With the review's linear potential Φ=αr and lapse 1+2Φ, the lapse vanishes at −1/(2α) for nonzero α. | proved | `SolipsisticPhysics/Results.lean` · `linear_lapse_zero` |
| D02 | Physics draft, field coupling | Rank-one source with four-velocity and f(Ψ), taking f(Ψ)=λΨ² as suggested by the review. | stated | `SolipsisticPhysics/Axioms.lean` · `RankOneSourceEquation` |
| D03 | Physics draft, internal experience | Sleep weakens coupling and memories constrain current reconstructions of past states. | informal-not-formalizable | — |
| D04 | Cosmology draft, inflation and initial conditions | Inflation, 10⁻⁶² flatness and 10¹²⁰ vacuum mismatch, near-zero primordial entropy, vanishing scale factor and divergent density. | stuck (Reported estimates need reference epochs and conventions. Limits need a specific cosmology.) | — |
| D04a | Cosmology draft, initial conditions | The scale factor tends to zero and density diverges in the explicit flat a(t)=t² model. | proved assuming the power-law model and its Friedmann density | `SolipsisticPhysics/Continuation.lean` · `power_law_big_bang_limits` |
| D05 | Cosmology draft, horizons | Radial comoving displacement is the integral of the inverse scale factor in units with light speed one. | proved assuming the radial null speed law and interval integrability | `SolipsisticPhysics/Continuation.lean` · `comoving_displacement_from_null_speed` |
| D06 | Cosmology draft and cheat sheet, black holes | Schwarzschild geometry, entropy and bounds repeat C09–C11 and A16–A20. | informal-not-formalizable | — |
| D07 | Review, proposed scalar model | Potential m²(Ψ−1)² is minimized at Ψ=1 for nonzero mass. | proved | `SolipsisticPhysics/Results.lean` · `scalar_potential_min` |
| D08 | Review, action and localization | Proposed kinetic term, gravitational action and coupling to U squared are suggested to localize the field. | stuck (No boundary conditions or dynamics for U. A pointwise minimum at one does not produce spatial localization.) | — |
| D08a | Review, action and localization | The proposed pointwise potential permits a uniform field with zero potential everywhere. | proved | `SolipsisticPhysics/Continuation.lean` · `review_uniform_minimizer` |
| D09 | Cosmology draft, 8.2 | CMB temperature isotropy stated at one part in 10⁵. | informal-not-formalizable | — |
| D10 | Cosmology draft, 9.4 | Solar-mass black hole evaporation lifetime stated as about 10⁶⁷ years. | stuck (Requires a mass-loss law and assumptions about which channels contribute.) | — |
| D10a | Cosmology draft, 9.4 | The complete evaporation time equals the initial mass cubed divided by three times the loss coefficient. | proved assuming inverse-square mass loss with constant coefficient and a continuous trajectory to zero mass | `SolipsisticPhysics/Continuation.lean` · `evaporation_time_from_mass_loss` |
| D11 | Cosmology draft, 10.1 | Penrose initial-state fraction estimated at one in 10^(10^123). | stuck (Needs phase-space measure and entropy normalization.) | — |
| D12 | Physics draft, 4.2 | Four-dimensional spacetime embedded in a larger bulk, with candidate fifth coordinate or an eleven-dimensional model. | informal-not-formalizable | — |
| D13 | Cosmology draft, 8.1 | Flat Friedmann equation uses H = ȧ/a and the physical plus observer-field densities. The vacuum term retains c² in ordinary units. | stuck (See A40 and A44 in natural units. No evolution law or homogeneous model for the added density is specified.) | — |
| D13a | Cosmology draft, 8.1 | The flat Friedmann right side splits into physical density, awareness density and the vacuum term used in the draft. | proved assuming the draft’s additive density and vacuum convention | `SolipsisticPhysics/Continuation.lean` · `flat_friedmann_split_density` |
| D14 | Cosmology draft, 8.2 | Observer-centered FLRW line element, with the flat case given by k=0 in the formula. | stated | `SolipsisticPhysics/Results.lean` · `flrwLineElement` |
| D14a | Cosmology draft, 8.2 | Flat FLRW constant-time slices are described as three-spheres. | stuck (The printed k=0 spatial metric is locally Euclidean. Round three-spheres have positive spatial curvature. No global topology is specified.) | — |
| D15 | Cosmology draft, 8.1 | Weight cosmic histories by observer presence and perturb the inflaton potential by αΨ times an interaction potential. | stuck (No history measure, interactions or slow-roll parameters are fixed.) | — |
| D16 | Physics draft, 2.3 | Every causal path could be required to intersect W. The observer's geodesic could be the only complete one. | stuck (Needs a concrete spacetime and a causal relation. C15 illustrates an offset inertial path in a flat model.) | — |
| D17 | Glossary | CMB recombination age about 380,000 years, dark energy fraction about 68%, and inflation interval around 10⁻³⁶ to 10⁻³² seconds. | informal-not-formalizable | — |
| D18 | Glossary | Definitions of horizons, line elements, geodesics, worldlines, entropy, awareness and related terms are used with the chapter and appendix entries. | informal-not-formalizable | — |

## Interpretations and scope

- The metric results use coordinate expressions. A zero of a static lapse identifies a candidate horizon. A global event horizon requires a causal extension and a specified observer or asymptotic region. Lean's real inverse is total at zero, so coordinate divergences are expressed as one-sided limits.
- The Friedmann equations and proposed observer sources are conditional structures. The draft's velocity-product source and the appendix's metric-proportional source are distinct. The second law, the entropy formulas and Born's rule are physical inputs to their respective calculations.
- Numerical results use the book's rounded inputs and explicit intervals. The Hubble distance conversion uses 1 Mpc = 3.086 × 10²² m and 1 light-year = 9.461 × 10¹⁵ m as rounded inputs. Observational confidence levels and historical estimates are outside those arithmetic checks.
- The review's linear solipsism potential uses the explicit weak-field lapse convention 1 + 2Φ with light speed one. Its zero is an algebraic result. The weak-field approximation cannot establish a horizon there.
- Entropy expressed in units of kB is in nats. Divide by ln 2 to convert to bits. The Gaussian is interpreted as exp(−r²/(2σ²)). The collapse tests use diagonal multiplication on finite position coordinates, which already exposes the normalization error for any weight strictly between zero and one.

## Summary

Of 134 entries, 62 proved, 16 stated, 30 stuck, 0 todo, 26 informal-not-formalizable. The audit includes all 76 theorems.

The first open mathematical item is **C04**, the claim that no single observer can acquire both black-hole records. Its statement needs a spacetime covering the relevant trajectories, a radiation or record model, and a definition of what one observer can compare. The earliest geometry gaps are a smooth Lorentzian model at the designated worldline and a global causal proof of the Schwarzschild and de Sitter event horizons. Coordinate coefficient, curvature-profile and radial integral results are recorded separately from these gaps.

- **Horizons.** The modified de Sitter lapse tends to `1 − H²r₀²`. It has no positive zero for `Hr₀ ≤ 1` with positive parameters. When `Hr₀ > 1`, its positive zero is `1/√(H² − r₀⁻²)`. The power-law FLRW example also separates the Hubble radius from the particle horizon.
- **Entropy.** The energy-radius inequality implies the area bound with `2GE ≤ c⁴R`. Lean checks a counterexample to the unqualified implication. The two quoted universe entropy orders cannot describe an inclusive total and one of its positive components.
- **Quantum mechanics.** The multiplier is idempotent exactly at weights zero and one. The printed normalization works for nonzero projection branches and fails for a soft weight of one half. The finite two-level no-cloning obstruction uses the off-diagonal output amplitude.
- **Source equations.** The appendix and draft couplings are separate assumptions. In mostly-plus signature the appendix source contributes `−αΨ²` to a unit timelike contraction. The coupling estimate evaluates near `1.67 × 10⁻⁴`. A flat `a(t) = t²` example satisfies both assumed Friedmann equations and has a finite future light horizon.

The continuation proves the finite radial reach criterion in the exponential de Sitter chart and gives a conditional Schwarzschild radial speed law. The one-observer postulate alone allows both records to be present in an abstract model. A physical complementarity theorem needs a causal restriction on acquiring them. With the inverse-square evaporation law supplied as a hypothesis, the mass-loss equation gives a cubic lifetime. The physical coefficient and solar-mass estimate remain open.

### Build and audit

The manifest pins Lean and Mathlib to v4.33.1. This checkout uses a private copy of the prebuilt dependency cache. In a fresh checkout, run the cache command before building.

```sh
~/.elan/bin/lake exe cache get
~/.elan/bin/lake build
~/.elan/bin/lake env lean SolipsisticPhysics/Audit.lean
rg -n '\b(sorry|admit|sorryAx)\b' --glob '*.lean' SolipsisticPhysics.lean SolipsisticPhysics
```

The source scan should produce no matches. The audit of all 76 theorems reports only `propext`, `Classical.choice` and `Quot.sound`.
