# lean-sphere-geometry-optimization

[![Lean](https://github.com/richardsondx/lean-sphere-geometry-optimization/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-sphere-geometry-optimization/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Sphere geometry optimization in Lean. The library builds the recorded pair distance class of point configurations on the unit sphere: a configuration is recorded by the list of its pair distances, its Thomson energy is the sum of 1 / d over the pairs, and its minimum distance is a value in the list that is at most each entry. It proves the energy of the antipodal pair (1 / 2), the equilateral triangle (sqrt 3), and the square (1 + 2 * sqrt 2), the square of the tetrahedron energy (27 / 2), a lower bound for records of equal pair distances, and the minimum distance values of the antipodal, triangle, and square records. It states the Thomson problem class, the Thomson optimality class for N = 9 and N = 10, and the Tammes problem class as recorded schema forms with named parameters. No minimizer and no optimal value is proved. On Thomson optimality at N = 9 and N = 10, external claims exist, but no Lean check of those claims has run, so this library does not state and does not use them. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded pair distance class: a list of pair distances, its energy sum, and its minimum, with the optimal side as recorded schema forms. Mathlib holds no Thomson problem and no Tammes problem. This pilot builds that recorded class, which Mathlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files in this field. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: Thomson 0 files in Physlib, 5 in Mathlib. Tammes 0 and 0. Spherical code 0 and 0. Delsarte 0 and 0. Coulomb 3 in Physlib, 0 in Mathlib. Pollen 0 and 0. Weaire 0 and 0. Lennard 0 and 0. The Mathlib Thomson hits name Fox Thomson, an author in computability files on automata and regular expressions. The Physlib Coulomb hits are Coulomb's constant in electromagnetism and the Coulomb potential of the hydrogen atom. No Physlib or Mathlib file holds the Thomson problem, a Tammes problem, a spherical code bound, or a point configuration on a sphere that minimizes an energy.

## What Lean has checked

Thirteen named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `energy_nil` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the Thomson energy of the empty record is 0.
- `energy_singleton` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the Thomson energy of a one pair record is the single term 1 / d.
- `energy_append` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the Thomson energy of a joined record is the sum of the two energies.
- `energy_perm` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the Thomson energy does not depend on the order of the pair distances in the record. The permutation of the two records is a hypothesis of the theorem.
- `energy_pos` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the Thomson energy of a record is nonnegative. The positivity of each pair distance is a hypothesis of the theorem.
- `energy_antipodal` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the Thomson energy of the antipodal pair record is 1 / 2.
- `energy_triangle` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the Thomson energy of the equilateral triangle record, three pairs at chord sqrt 3, is sqrt 3.
- `energy_square` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the Thomson energy of the square record, four side pairs at chord sqrt 2 and two diagonal pairs at chord 2, is 1 + 2 * sqrt 2.
- `energy_tetrahedron_sq` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the square of the Thomson energy of the tetrahedron record is 27 / 2. The chord c is positive and its square is 8 / 3. Both facts are hypotheses of the theorem.
- `energy_lower_bound` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the Thomson energy of a record of m pairs at one distance d is at least m / 2. The facts 0 < d and d at most 2 are hypotheses of the theorem.
- `mindist_antipodal` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the minimum pair distance of the antipodal record is 2.
- `mindist_triangle` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the minimum pair distance of the equilateral triangle record is sqrt 3.
- `mindist_square` in [lean/SphereGeometryOptimization.lean](lean/SphereGeometryOptimization.lean): the minimum pair distance of the square record is sqrt 2.

Three statements sit in the same file, stated and not proved:

- `ThomsonProblemStatement`: a recorded schema form of the Thomson problem class. `EnergyOf` and `IsMinEnergy` are parameters that mark configuration energies and least energies. The schema says a least energy exists at each N from 2 on, and each configuration energy at that N is at least it.
- `ThomsonOptimalityStatement`: a recorded schema form of the Thomson optimality class for N = 9 and N = 10, the bench task thomson-optimality. `EnergyOf` is a parameter as in the Thomson problem statement. The schema says the parameters E9 and E10 are lower bounds for the energy of each configuration at those counts. E9 and E10 are parameters of ThomsonOptimalityStatement. No numeric values for them are supplied in this file, and no source for numeric values is claimed. This library does not use the external claims of Graham and Xie (2026). No Lean check of those claims has run.
- `TammesProblemStatement`: a recorded schema form of the Tammes problem class, the bench task tammes-spherical-codes. `MaxMinDist` is a parameter that marks the largest minimum pair distance at each N. The schema records the known values at N = 2 and N = 3, and says a value exists at each N from 2 on.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded pair distance class: the Thomson energy as a sum over a list of pair distances, and the minimum distance as a list value with a bound property.
- Energy algebra: the empty and one pair values, additivity over joined records, order independence, and nonnegativity under positive distances.
- The energies of three explicit records: antipodal pair, equilateral triangle, and square, and the squared energy of the tetrahedron record.
- A lower bound for the energy of a record of equal pair distances.
- The minimum distance values of the antipodal, triangle, and square records.
- Recorded schema forms, in Lean, of the Thomson problem class, the Thomson optimality class for N = 9 and N = 10, and the Tammes problem class.

## What this project does not claim

- It does not prove Thomson optimality at any N, and not at N = 9 and N = 10. Optimality is stated as a recorded schema form only, and it is open here.
- It does not use the external Thomson optimality claims of Graham and Xie (2026). No Lean check of those claims has run.
- It does not solve the bench tasks thomson-optimality or tammes-spherical-codes. Both are stated as recorded schema forms only. It does not solve the bench task thomson-large-n. The large N expansion is not built here. See GAP G3.
- It does not build a point configuration on the sphere in Euclidean space, a spherical code, or a Delsarte bound. GAP.md names those steps.
- It does not state the Kelvin foam problem or the Lennard-Jones and Morse cluster problems of the same bench subfield. GAP.md names them.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build SphereGeometryOptimization
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/SphereGeometryOptimization.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on the Thomson problem, the Tammes problem, spherical codes, and Delsarte bounds. Its Coulomb files hold Coulomb's constant and the Coulomb potential of the hydrogen atom. Mathlib holds zero files on the same topics. Its Thomson hits name Fox Thomson, an author in computability files. This project builds the recorded pair distance class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-w2.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-sphere-geometry-optimization,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-sphere-geometry-optimization: Thomson and Tammes problems in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-sphere-geometry-optimization}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
