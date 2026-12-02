import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-sphere-geometry-optimization, Tier 1 pilot

This library builds the recorded pair distance class of
point configurations on the unit sphere in Lean, and states
the Thomson problem class, the Thomson optimality class
for N = 9 and N = 10, and the Tammes problem class as
recorded schema forms in the same file.

A configuration is recorded by the list of its pair
distances. The Thomson energy of the record is the sum of
1 / d over the pairs, the Coulomb energy of the record.
The minimum distance of the record is a value that is one
of the pair distances and at most each of them. For this
class this file proves that the energy of the empty record
is 0, that the energy of a one pair record is the single
term, that energy adds over joined records, that energy
does not depend on the order of the pairs, and that energy
is nonnegative when each pair distance is positive. It
computes the energy of three explicit records: the
antipodal pair, energy 1 / 2; the equilateral triangle on a
great circle, energy sqrt 3; and the square on a great
circle, energy 1 + 2 * sqrt 2. For the tetrahedron record,
six pairs at one chord length with chord squared 8 / 3, it
proves the energy squared is 27 / 2. It proves a lower
bound for the energy of a record of equal pair distances,
and it proves the minimum distance values of the antipodal,
triangle, and square records.

The stated layer is the optimal side. The Thomson problem
class of the bench task thomson-large-n, the Thomson
optimality class of the bench task thomson-optimality, and
the Tammes problem class of the bench task
tammes-spherical-codes are stated as recorded schema forms
with named parameters. Each one is labelled a recorded
schema form in its docstring. No minimizer and no optimal
value is proved here. On Thomson optimality for N = 9 and
N = 10: external claims exist (Graham and Xie, 2026), and
their Python checkers passed in a separate run, but no Lean
check of those claims has run, so this library does not
state and does not use them. Optimality at N = 9 and N = 10
is open here. That layer is the GAP step.

Physlib holds zero files on the Thomson problem, Tammes,
spherical codes, and Delsarte bounds. Its Coulomb hits are
Coulomb's constant and the Coulomb potential of the
hydrogen atom, not point configurations on a sphere.
Mathlib holds zero files on the same topics; its Thomson
hits name Fox Thomson, an author in computability files.
The audit is in the expansion run workspace, file
evidence/audit-w2.txt.

The OpenRSI problem class this library records: the
spherical geometry part of the packings bench subfield.
This file covers the Thomson and Tammes side at the level
above. The Kelvin foam problem and the Lennard-Jones and
Morse cluster problems of the same subfield are not stated
here. GAP.md names each gap.

This file proves the first theorems of the recorded pair
distance class. It states recorded schema forms of the
optimal classes. It does not prove them. GAP.md names each
gap.
-/

namespace SphereGeometryOptimization

/-- The Thomson energy of a configuration recorded by its
pair distances: the sum of 1 / d over all pairs. This is
the Coulomb energy of the record, the quantity the Thomson
problem minimizes. -/
noncomputable def thomsonEnergy (pairs : List ℝ) : ℝ :=
  (pairs.map fun d => 1 / d).sum

/-- `m` is the minimum pair distance of a recorded
configuration: `m` is one of the pair distances, and `m`
is at most each pair distance. This is the quantity the
Tammes problem maximizes. -/
def IsMinDist (pairs : List ℝ) (m : ℝ) : Prop :=
  m ∈ pairs ∧ ∀ d ∈ pairs, m ≤ d

/-- A recorded schema form of the Thomson problem class,
the bench task thomson-large-n. `EnergyOf` is a parameter:
`EnergyOf N E` marks E as the Thomson energy of some
configuration of N points on the unit sphere.
`IsMinEnergy` is a parameter: `IsMinEnergy N E` marks E as
the least energy at N. The schema says a least energy
exists at each N from 2 on, and each configuration energy
at that N is at least it. The existence proof, by
compactness of the configuration space, and the minimizing
configurations are not built here. That layer is the GAP
step. This file does not prove this statement. Source:
Thomson, On the structure of the atom, Philosophical
Magazine 7 (1904); Saff and Kuijlaars, Distributing many
points on a sphere, The Mathematical Intelligencer 19
(1997). -/
def ThomsonProblemStatement
    (EnergyOf IsMinEnergy : ℕ → ℝ → Prop) : Prop :=
  ∀ N : ℕ, 2 ≤ N → ∃ E : ℝ, IsMinEnergy N E ∧
    ∀ E' : ℝ, EnergyOf N E' → E ≤ E'

/-- A recorded schema form of the Thomson optimality class
for N = 9 and N = 10, the bench task thomson-optimality.
`EnergyOf` is a parameter as in ThomsonProblemStatement.
The schema says the recorded values E9 and E10 are lower
bounds for the energy of each configuration at N = 9 and
N = 10: no configuration at those counts has lower energy.
This file does not prove this statement, and it does not
use the external optimality claims of Graham and Xie
(2026): those claims rest on Python checkers, no Lean check
of them has run, and their verdicts stand at partial.
Optimality at N = 9 and N = 10 is open here. That layer is
the GAP step. -/
def ThomsonOptimalityStatement (EnergyOf : ℕ → ℝ → Prop)
    (E9 E10 : ℝ) : Prop :=
  (∀ E' : ℝ, EnergyOf 9 E' → E9 ≤ E') ∧
    (∀ E' : ℝ, EnergyOf 10 E' → E10 ≤ E')

/-- A recorded schema form of the Tammes problem class,
the bench task tammes-spherical-codes. `MaxMinDist` is a
parameter: `MaxMinDist N d` marks d as the largest minimum
pair distance among configurations of N points on the unit
sphere. The schema records the known values at N = 2 and
N = 3, the antipodal value 2 and the equilateral value
sqrt 3, and says a value exists at each N from 2 on. The
achieved side at N = 2 and N = 3 is proved in this file at
the recorded level, as `mindist_antipodal` and
`mindist_triangle`. The optimality side, that no
configuration does better, is not built here. That layer
is the GAP step. This file does not prove this statement.
Source: Tammes, On the origin of number and arrangement
of the places of exit on pollen grains, Recueil des
Travaux Botaniques Néerlandais 27 (1930). -/
def TammesProblemStatement (MaxMinDist : ℕ → ℝ → Prop) :
    Prop :=
  MaxMinDist 2 2 ∧ MaxMinDist 3 (Real.sqrt 3) ∧
    ∀ N : ℕ, 2 ≤ N → ∃ d : ℝ, MaxMinDist N d

/-- The Thomson energy of the empty record is 0. -/
theorem energy_nil : thomsonEnergy [] = 0 := by
  simp [thomsonEnergy]

/-- The Thomson energy of a one pair record is the single
term 1 / d. -/
theorem energy_singleton {d : ℝ} : thomsonEnergy [d] = 1 / d := by
  simp [thomsonEnergy]

/-- The Thomson energy of a joined record is the sum of
the two energies. -/
theorem energy_append {l₁ l₂ : List ℝ} :
    thomsonEnergy (l₁ ++ l₂)
      = thomsonEnergy l₁ + thomsonEnergy l₂ := by
  simp [thomsonEnergy, List.map_append, List.sum_append]

/-- The Thomson energy does not depend on the order of the
pair distances in the record. -/
theorem energy_perm {l₁ l₂ : List ℝ} (h : List.Perm l₁ l₂) :
    thomsonEnergy l₁ = thomsonEnergy l₂ := by
  unfold thomsonEnergy
  exact List.Perm.sum_eq (List.Perm.map _ h)

/-- The Thomson energy of a record whose pair distances
are all positive is nonnegative. -/
theorem energy_pos {pairs : List ℝ}
    (h : ∀ d ∈ pairs, 0 < d) : 0 ≤ thomsonEnergy pairs := by
  unfold thomsonEnergy
  apply List.sum_nonneg
  intro x hx
  obtain ⟨d, hd, hxd⟩ := List.mem_map.mp hx
  rw [← hxd]
  exact le_of_lt (one_div_pos.mpr (h d hd))

/-- The Thomson energy of the antipodal pair record is
1 / 2: two points at distance 2, the N = 2 minimum. -/
theorem energy_antipodal : thomsonEnergy [2] = 1 / 2 := by
  simp [thomsonEnergy]

/-- The Thomson energy of the equilateral triangle record
is sqrt 3: three pairs at chord sqrt 3, the N = 3 minimum.
The step 1 / sqrt 3 = sqrt 3 / 3 is the identity
sqrt 3 * sqrt 3 = 3. -/
theorem energy_triangle :
    thomsonEnergy [Real.sqrt 3, Real.sqrt 3, Real.sqrt 3]
      = Real.sqrt 3 := by
  have h13 : (1 : ℝ) / Real.sqrt 3 = Real.sqrt 3 / 3 := by
    rw [div_eq_div_iff (Real.sqrt_ne_zero'.mpr (by norm_num))
      (by norm_num : (3:ℝ) ≠ 0),
      Real.mul_self_sqrt (by norm_num : (0:ℝ) ≤ 3)]
    norm_num
  simp only [thomsonEnergy, List.map_cons, List.map_nil,
    List.sum_cons, List.sum_nil]
  rw [h13]
  ring

/-- The Thomson energy of the square record is
1 + 2 * sqrt 2: four side pairs at chord sqrt 2 and two
diagonal pairs at chord 2. The step 1 / sqrt 2 = sqrt 2 / 2
is the identity sqrt 2 * sqrt 2 = 2. The tetrahedron record
has lower energy; the comparison is GAP level here, since
its energy enters through its square. -/
theorem energy_square :
    thomsonEnergy [Real.sqrt 2, Real.sqrt 2, Real.sqrt 2,
      Real.sqrt 2, 2, 2] = 1 + 2 * Real.sqrt 2 := by
  have h12 : (1 : ℝ) / Real.sqrt 2 = Real.sqrt 2 / 2 := by
    rw [div_eq_div_iff (Real.sqrt_ne_zero'.mpr (by norm_num))
      (by norm_num : (2:ℝ) ≠ 0),
      Real.mul_self_sqrt (by norm_num : (0:ℝ) ≤ 2)]
    norm_num
  simp only [thomsonEnergy, List.map_cons, List.map_nil,
    List.sum_cons, List.sum_nil]
  rw [h12]
  ring

/-- The Thomson energy of the tetrahedron record, squared,
is 27 / 2: six pairs at one chord length c with
c ^ 2 = 8 / 3, the chord of the regular tetrahedron in the
unit sphere. The energy is 6 / c, and (6 / c) ^ 2 = 36 /
(8 / 3) = 27 / 2. The chord fact and the positivity of c
are hypotheses of the theorem. -/
theorem energy_tetrahedron_sq {c : ℝ} (hc : 0 < c)
    (hc2 : c ^ 2 = 8 / 3) :
    (thomsonEnergy (List.replicate 6 c)) ^ 2 = 27 / 2 := by
  have e : thomsonEnergy (List.replicate 6 c) = 6 / c := by
    have h6 : List.replicate 6 c = [c, c, c, c, c, c] := rfl
    rw [h6]
    simp only [thomsonEnergy, List.map_cons, List.map_nil,
      List.sum_cons, List.sum_nil]
    ring
  rw [e, div_pow, hc2]
  norm_num

/-- A lower bound for the Thomson energy of a record of m
pairs at one distance d with 0 < d and d at most 2, the
diameter of the unit sphere: the energy is at least m / 2.
The bound d at most 2 and the positivity of d are
hypotheses of the theorem. -/
theorem energy_lower_bound {m : ℕ} {d : ℝ} (hd0 : 0 < d)
    (hd2 : d ≤ 2) :
    (m : ℝ) / 2 ≤ thomsonEnergy (List.replicate m d) := by
  have e : thomsonEnergy (List.replicate m d)
      = (m : ℝ) * (1 / d) := by
    simp [thomsonEnergy, List.map_replicate, List.sum_replicate,
      nsmul_eq_mul]
  rw [e]
  have h1 : (1 : ℝ) / 2 ≤ 1 / d := one_div_le_one_div_of_le hd0 hd2
  have hm : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
  calc (m : ℝ) / 2 = (m : ℝ) * (1 / 2) := by ring
    _ ≤ (m : ℝ) * (1 / d) := mul_le_mul_of_nonneg_left h1 hm

/-- The minimum pair distance of the antipodal record is
2: the single pair sits at distance 2. -/
theorem mindist_antipodal : IsMinDist [2] 2 := by
  refine ⟨by simp, ?_⟩
  intro d hd
  simp only [List.mem_singleton] at hd
  exact hd.ge

/-- The minimum pair distance of the equilateral triangle
record is sqrt 3: each of the three pairs sits at chord
sqrt 3. -/
theorem mindist_triangle :
    IsMinDist [Real.sqrt 3, Real.sqrt 3, Real.sqrt 3]
      (Real.sqrt 3) := by
  refine ⟨by simp, ?_⟩
  intro d hd
  simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil] at hd
  rcases hd with h | h | h | h
  · exact h.ge
  · exact h.ge
  · exact h.ge
  · exact False.elim h

/-- The minimum pair distance of the square record is
sqrt 2: the side pairs sit at chord sqrt 2, the diagonal
pairs at chord 2, and sqrt 2 is at most 2. -/
theorem mindist_square :
    IsMinDist [Real.sqrt 2, Real.sqrt 2, Real.sqrt 2,
      Real.sqrt 2, 2, 2] (Real.sqrt 2) := by
  have hsqrt2 : Real.sqrt 2 ≤ 2 := by
    rw [← Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 2)]
    exact Real.sqrt_le_sqrt (by norm_num)
  refine ⟨by simp, ?_⟩
  intro d hd
  simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil] at hd
  rcases hd with h | h | h | h | h | h | h
  · exact h.ge
  · exact h.ge
  · exact h.ge
  · exact h.ge
  · exact hsqrt2.trans h.ge
  · exact hsqrt2.trans h.ge
  · exact False.elim h

end SphereGeometryOptimization

#print axioms SphereGeometryOptimization.energy_nil
#print axioms SphereGeometryOptimization.energy_singleton
#print axioms SphereGeometryOptimization.energy_append
#print axioms SphereGeometryOptimization.energy_perm
#print axioms SphereGeometryOptimization.energy_pos
#print axioms SphereGeometryOptimization.energy_antipodal
#print axioms SphereGeometryOptimization.energy_triangle
#print axioms SphereGeometryOptimization.energy_square
#print axioms SphereGeometryOptimization.energy_tetrahedron_sq
#print axioms SphereGeometryOptimization.energy_lower_bound
#print axioms SphereGeometryOptimization.mindist_antipodal
#print axioms SphereGeometryOptimization.mindist_triangle
#print axioms SphereGeometryOptimization.mindist_square
