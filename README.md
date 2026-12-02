# lean-nonlinear-dynamics

[![Lean](https://github.com/richardsondx/lean-nonlinear-dynamics/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-nonlinear-dynamics/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Nonlinear dynamics in Lean. The library builds the recorded problem-level layer of nonlinear dynamics: the Kuramoto order parameter magnitude is recorded as s / N, the mean-field coupling as K * r, the locking margin as K * r - w, the squared length of an unfolded rectangular billiard orbit as 4 * ((m * w)^2 + (n * h)^2), and the KAM small-divisor bound as g / k^2. It proves order parameter positivity, the bound by 1, and doubling, mean-field coupling positivity and additivity, locking margin positivity inside the locking range, billiard squared orbit length nonnegativity and scaling, and KAM bound positivity and mode falloff. It states the KAM invariant circle class, the Kuramoto synchronization class, and the periodic billiard trajectory class as recorded schema forms with named parameters. No persistence, synchronization, or billiard result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: Kuramoto order parameter algebra, locking margins, billiard unfolding algebra, and KAM bound algebra, with the dynamics layer as recorded schema forms. Physlib holds zero files on nonlinear dynamics. This pilot builds the missing problem-level layer only, which Physlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files on Kuramoto synchronization, billiards, KAM, Henon maps, Arnold diffusion, SRB measures, and twist maps. The one Physlib hit for the phrase nonlinear dynamics is a prose line in a pendulum file, not a dynamics file. The classical mechanics library of this program holds Hamiltonian and central force basics. This library records the nonlinear layer: synchronization, invariant circles, and billiards. The two layers are separate. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: nonlinear dynamics 1 file in Physlib, a prose phrase in a pendulum file, 0 in Mathlib. Kuramoto 0 and 0. Billiard 0 and 0. KAM 0 and 0. Henon 0 and 0. Arnold diffusion 0 and 0. SRB 0 and 0. Twist map 0 and 0. Synchronization 0 and 0. No Physlib or Mathlib file holds an order parameter, a locking margin, or an invariant circle.

## What Lean has checked

Eleven named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `orderMag_pos` in [lean/NonlinearDynamics.lean](lean/NonlinearDynamics.lean): the order parameter magnitude is positive at positive data. The positivity of s and of N are hypotheses of the theorem.
- `orderMag_le_one` in [lean/NonlinearDynamics.lean](lean/NonlinearDynamics.lean): the order parameter magnitude is at most 1 when the resultant does not exceed the oscillator count. The bound s ≤ N and the positivity of N are hypotheses of the theorem.
- `orderMag_double_s` in [lean/NonlinearDynamics.lean](lean/NonlinearDynamics.lean): doubling the resultant doubles the order parameter magnitude. The oscillator count is nonzero, a hypothesis of the theorem.
- `meanField_pos` in [lean/NonlinearDynamics.lean](lean/NonlinearDynamics.lean): the mean-field coupling is positive at positive data. The positivity of K and of r are hypotheses of the theorem.
- `meanField_add_r` in [lean/NonlinearDynamics.lean](lean/NonlinearDynamics.lean): the mean-field coupling is additive in the order parameter.
- `lockMargin_pos` in [lean/NonlinearDynamics.lean](lean/NonlinearDynamics.lean): the locking margin is positive inside the locking range. The range condition w < K * r is a hypothesis of the theorem.
- `lockMargin_double_K` in [lean/NonlinearDynamics.lean](lean/NonlinearDynamics.lean): doubling the coupling constant doubles the coupling term of the locking margin.
- `orbitLengthSq_nonneg` in [lean/NonlinearDynamics.lean](lean/NonlinearDynamics.lean): the squared orbit length of a rectangular billiard orbit is nonnegative.
- `orbitLengthSq_scale` in [lean/NonlinearDynamics.lean](lean/NonlinearDynamics.lean): doubling both sides of the table multiplies the squared orbit length by 4.
- `kamBound_pos` in [lean/NonlinearDynamics.lean](lean/NonlinearDynamics.lean): the KAM bound is positive at positive data. The positivity of g and of k are hypotheses of the theorem.
- `kamBound_double_k` in [lean/NonlinearDynamics.lean](lean/NonlinearDynamics.lean): doubling the mode number divides the KAM bound by 4. The mode number is nonzero, a hypothesis of the theorem.

Three statements sit in the same file, stated and not proved:

- `KAMStatement`: a recorded schema form of the KAM invariant circle class, Commons PC-000702. `KAMClass` is a parameter that marks a constant as a Diophantine constant of an analytic symplectic twist map in the recorded class. The schema says a positive constant exists in the recorded class.
- `KuramotoStatement`: a recorded schema form of the Kuramoto synchronization class. `SyncClass` is a parameter that marks a coupling value as a coupling at which the recorded oscillator class synchronizes. The schema says a positive coupling exists in the recorded class. No Commons id names this problem.
- `BilliardStatement`: a recorded schema form of the periodic billiard trajectory class, Commons PC-000688. `BilliardClass` is a parameter that marks a length as the length of a nonsingular periodic billiard trajectory of a triangle in the recorded class. The schema says a positive trajectory length exists in the recorded class.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded Kuramoto class: order parameter positivity, bound, and doubling, mean-field coupling positivity and additivity, locking margin positivity and doubling form.
- The recorded billiard class: squared orbit length nonnegativity and scaling under a doubled table.
- The recorded KAM class: small-divisor bound positivity and mode falloff.
- Recorded schema forms, in Lean, of the KAM invariant circle class, the Kuramoto synchronization class, and the periodic billiard trajectory class.

## What this project does not claim

- It does not prove persistence of any invariant circle and it does not build a twist map.
- It does not prove synchronization of any oscillator class and it does not give a threshold value.
- It does not build a periodic billiard trajectory in any triangle.
- It does not state the Henon-Heiles bench task. That task is a GAP item.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build NonlinearDynamics
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/NonlinearDynamics.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on Kuramoto synchronization, billiards, KAM, Henon maps, Arnold diffusion, SRB measures, and twist maps. Mathlib holds none of these topics. This project builds the recorded problem-level class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-z1.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-nonlinear-dynamics,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-nonlinear-dynamics: Nonlinear dynamics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-nonlinear-dynamics}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
