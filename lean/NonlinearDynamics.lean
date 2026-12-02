import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-nonlinear-dynamics, Tier 1 pilot

This library builds the recorded problem-level layer of
nonlinear dynamics in Lean: the recorded Kuramoto order
parameter algebra, the recorded mean-field coupling and
locking margin, the recorded squared length of an
unfolded rectangular billiard orbit, and the recorded
KAM small-divisor bound. It states the KAM invariant
circle class, the Kuramoto synchronization class, and
the periodic billiard trajectory class as recorded
schema forms in the same file.

The proved layer is elementary real algebra. The
Kuramoto order parameter magnitude is recorded as
s / N, the resultant length s over the oscillator
count N, and this file proves its positivity, its
bound by 1, and its doubling in the resultant. The
mean-field coupling is recorded as K * r, and this
file proves its positivity and its additivity in the
order parameter. The locking margin is recorded as
K * r - w, and this file proves its positivity inside
the locking range and its doubling form in K. The
squared orbit length of a rectangular billiard is
recorded as 4 * ((m * w)^2 + (n * h)^2), the unfolding
form, and this file proves its nonnegativity and its
factor 4 growth when the table doubles. The KAM bound
is recorded as g / k^2, and this file proves its
positivity and its factor 4 fall when the mode number
doubles.

The stated layer is the dynamics layer. The KAM
invariant circle class (Commons PC-000702), the
Kuramoto synchronization class, and the periodic
billiard trajectory class (Commons PC-000688) are
stated as recorded schema forms with named parameters.
Each one is labelled a recorded schema form in its
docstring. No persistence, synchronization, or billiard
result of that layer is proved here. That layer is the
GAP step. The Kuramoto synchronization class carries
no Commons id: PC-000695 is the Kuramoto-Sivashinsky
equation, a different problem, and this file does not
state it. The bench task henon-heiles-chaos sits in
this field area. This file does not state it. GAP.md
names it as not built.

Physlib holds zero files on Kuramoto synchronization,
billiards, KAM, Henon maps, Arnold diffusion, SRB
measures, and twist maps. The one Physlib hit for the
phrase nonlinear dynamics is a prose line in a pendulum
file. Mathlib holds none of these topics. The audit is
in the expansion run workspace, file
evidence/audit-z1.txt.

The OpenRSI problem classes this library records: the
nonlinear dynamics Commons field, 28 problems, with
PC-000682 (an SRB measure at the classical Henon
parameters), PC-000683 (periodic-point closure for real
Henon maps), PC-000684 (Hilbert's sixteenth problem),
PC-000686 (generic Arnold diffusion), PC-000687
(Ivrii's conjecture on periodic billiard trajectories),
PC-000688 (a nonsingular periodic billiard trajectory
in every triangle), PC-000689 (the near-boundary
Birkhoff billiard conjecture), PC-000695 (the
Kuramoto-Sivashinsky energy bound), PC-000702 (a
non-C1 irrational invariant circle for an analytic
symplectic twist map), and PC-000703 (exponential decay
of SRB correlations) as the named area ids.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the dynamics classes. It does not prove them.
GAP.md names each gap.
-/

namespace NonlinearDynamics

/-- The recorded Kuramoto order parameter magnitude:
s / N, with resultant length s and oscillator count N. -/
noncomputable def orderMag (s N : ℝ) : ℝ := s / N

/-- The recorded mean-field coupling strength: K * r,
with coupling constant K and order parameter r. -/
def meanField (K r : ℝ) : ℝ := K * r

/-- The recorded locking margin: K * r - w, with
coupling constant K, order parameter r, and frequency
offset w. A positive margin is the recorded locking
range of one oscillator. -/
def lockMargin (K r w : ℝ) : ℝ := K * r - w

/-- The recorded squared length of an unfolded
rectangular billiard orbit: 4 * ((m * w)^2 + (n * h)^2),
with table sides w and h and winding counts m and n.
The unfolding of a periodic orbit in a rectangle is a
straight segment, and this is its squared length. -/
def orbitLengthSq (w h m n : ℝ) : ℝ :=
  4 * ((m * w) ^ 2 + (n * h) ^ 2)

/-- The recorded KAM small-divisor bound: g / k^2, with
Diophantine constant g and mode number k. The recorded
form keeps the exponent at 2. -/
noncomputable def kamBound (g k : ℝ) : ℝ := g / k ^ 2

/-- A recorded schema form of the KAM invariant circle
class, Commons PC-000702. `KAMClass` is a parameter:
`KAMClass g` marks the constant g as a Diophantine
constant of an analytic symplectic twist map in the
recorded class. The schema says a positive constant
exists in the recorded class. The invariant circle
itself, its persistence under perturbation and its
breakdown, is not built here. That layer is the GAP
step. This file does not prove this statement. -/
def KAMStatement (KAMClass : ℝ → Prop) : Prop :=
  ∃ g : ℝ, KAMClass g ∧ 0 < g

/-- A recorded schema form of the Kuramoto
synchronization class. `SyncClass` is a parameter:
`SyncClass K` marks the coupling value K as a coupling
at which the recorded oscillator class synchronizes.
The schema says a positive coupling exists in the
recorded class. The synchronization itself, the
threshold and the locked state of the oscillator
class, is not built here. That layer is the GAP step.
No Commons id names this problem: PC-000695 is the
Kuramoto-Sivashinsky equation, a different problem.
This file does not prove this statement. -/
def KuramotoStatement (SyncClass : ℝ → Prop) : Prop :=
  ∃ K : ℝ, SyncClass K ∧ 0 < K

/-- A recorded schema form of the periodic billiard
trajectory class, Commons PC-000688. `BilliardClass`
is a parameter: `BilliardClass L` marks the length L
as the length of a nonsingular periodic billiard
trajectory of a triangle in the recorded class. The
schema says a positive trajectory length exists in the
recorded class. The trajectory itself, in every
triangle, is not built here. That layer is the GAP
step. This file does not prove this statement. -/
def BilliardStatement (BilliardClass : ℝ → Prop) :
    Prop :=
  ∃ L : ℝ, BilliardClass L ∧ 0 < L

/-- The order parameter magnitude is positive at
positive data. The positivity of s and of N are
hypotheses of the theorem. -/
theorem orderMag_pos {s N : ℝ} (hs : 0 < s)
    (hN : 0 < N) : 0 < orderMag s N :=
  div_pos hs hN

/-- The order parameter magnitude is at most 1 when
the resultant does not exceed the oscillator count.
The bound s ≤ N and the positivity of N are hypotheses
of the theorem. -/
theorem orderMag_le_one {s N : ℝ} (hle : s ≤ N)
    (hN : 0 < N) : orderMag s N ≤ 1 := by
  unfold orderMag
  exact (div_le_one hN).mpr hle

/-- Doubling the resultant doubles the order parameter
magnitude. The oscillator count is nonzero, a
hypothesis of the theorem. -/
theorem orderMag_double_s {s N : ℝ} (hN : N ≠ 0) :
    orderMag (2 * s) N = 2 * orderMag s N := by
  unfold orderMag
  rw [mul_div_assoc]

/-- The mean-field coupling is positive at positive
data. The positivity of K and of r are hypotheses of
the theorem. -/
theorem meanField_pos {K r : ℝ} (hK : 0 < K)
    (hr : 0 < r) : 0 < meanField K r :=
  mul_pos hK hr

/-- The mean-field coupling is additive in the order
parameter: the coupling at a sum of two order
parameters is the sum of the two couplings. -/
theorem meanField_add_r (K r1 r2 : ℝ) :
    meanField K (r1 + r2)
      = meanField K r1 + meanField K r2 := by
  unfold meanField
  ring

/-- The locking margin is positive inside the locking
range. The range condition w < K * r is a hypothesis
of the theorem. -/
theorem lockMargin_pos {K r w : ℝ} (h : w < K * r) :
    0 < lockMargin K r w := by
  unfold lockMargin
  linarith

/-- Doubling the coupling constant doubles the coupling
term of the locking margin. -/
theorem lockMargin_double_K (K r w : ℝ) :
    lockMargin (2 * K) r w = 2 * (K * r) - w := by
  unfold lockMargin
  ring

/-- The squared orbit length of a rectangular billiard
orbit is nonnegative. -/
theorem orbitLengthSq_nonneg (w h m n : ℝ) :
    0 ≤ orbitLengthSq w h m n := by
  unfold orbitLengthSq
  positivity

/-- Doubling both sides of the table multiplies the
squared orbit length by 4. -/
theorem orbitLengthSq_scale (w h m n : ℝ) :
    orbitLengthSq (2 * w) (2 * h) m n
      = 4 * orbitLengthSq w h m n := by
  unfold orbitLengthSq
  ring

/-- The KAM bound is positive at positive data. The
positivity of g and of k are hypotheses of the
theorem. -/
theorem kamBound_pos {g k : ℝ} (hg : 0 < g)
    (hk : 0 < k) : 0 < kamBound g k := by
  unfold kamBound
  positivity

/-- Doubling the mode number divides the KAM bound
by 4. The mode number is nonzero, a hypothesis of the
theorem. -/
theorem kamBound_double_k {g k : ℝ} (hk : k ≠ 0) :
    kamBound g (2 * k) = kamBound g k / 4 := by
  have h1 : (2 * k) ^ 2 = 4 * k ^ 2 := by ring
  have h2 : (4 : ℝ) * k ^ 2 = k ^ 2 * 4 := by ring
  unfold kamBound
  rw [h1, h2, div_div]

end NonlinearDynamics

#print axioms NonlinearDynamics.orderMag_pos
#print axioms NonlinearDynamics.orderMag_le_one
#print axioms NonlinearDynamics.orderMag_double_s
#print axioms NonlinearDynamics.meanField_pos
#print axioms NonlinearDynamics.meanField_add_r
#print axioms NonlinearDynamics.lockMargin_pos
#print axioms NonlinearDynamics.lockMargin_double_K
#print axioms NonlinearDynamics.orbitLengthSq_nonneg
#print axioms NonlinearDynamics.orbitLengthSq_scale
#print axioms NonlinearDynamics.kamBound_pos
#print axioms NonlinearDynamics.kamBound_double_k
