# GAP, lean-nonlinear-dynamics

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The KAM invariant circle class: persistence of irrational invariant circles of analytic symplectic twist maps, and the breakdown form of the problem. Source: Kolmogorov 1954, Arnold 1963, and Moser 1962 prove the persistence theorem for Diophantine circles; the non-C1 circle of this problem stands open. Status: stated in Lean as a recorded schema form, KAMStatement, with `KAMClass` as a parameter, not proved. Commons id: PC-000702.
- G2: Generic Arnold diffusion in analytic a priori stable Hamiltonian systems. Source: open. Status: not built here. No diffusion orbit or resonance channel is defined in this file. Commons id: PC-000686.
- G3: An SRB measure at the classical Henon parameters, and the decay of SRB correlations. Source: open at the classical parameters; Benedicks and Carleson 1991 prove the measure for a positive-measure set of Henon-like parameters, not the classical pair. Status: not built here. Commons ids: PC-000682, PC-000703.
- G4: Hilbert's sixteenth problem: a uniform bound on the number of limit cycles of planar polynomial vector fields. Source: open. Status: not built here. Commons id: PC-000684.
- G5: Ivrii's conjecture on the measure of periodic billiard trajectories, and the near-boundary Birkhoff billiard conjecture. Source: open. Status: not built here. Only the recorded unfolding algebra of rectangular billiards is proved in this file. Commons ids: PC-000687, PC-000689.
- G6: The Kuramoto synchronization class: the synchronization threshold and the locked state of the finite oscillator class. Source: Kuramoto 1975 sets the model, and Strogatz 2000 gives the mean-field analysis; the threshold problem in the recorded finite class stands open in Lean. Status: stated in Lean as a recorded schema form, KuramotoStatement, with `SyncClass` as a parameter, not proved. No Commons id names this problem. PC-000695 is the Kuramoto-Sivashinsky energy bound, a different problem, not built here.
- G7: Chaos in the Henon-Heiles system at low energy, bench task henon-heiles-chaos. Source: open as a computer-assisted proof. Status: not built here. No Henon-Heiles Hamiltonian or chaotic orbit is defined in this file. The link from the recorded algebra of this file to the dynamics layer, from order parameters, margins, and bounds as real numbers to invariant circles, synchronization, and billiard trajectories, also stands open in Lean.

## Non-claims

- This library proves recorded algebra in the problem-level class: order parameter positivity, bound, and doubling, mean-field coupling positivity and additivity, locking margin positivity and doubling form, billiard squared orbit length nonnegativity and scaling, and KAM bound positivity and mode falloff.
- It states the KAM invariant circle class, the Kuramoto synchronization class, and the periodic billiard trajectory class as recorded schema forms. It does not prove them.
- It does not build an invariant circle, a synchronized state, or a billiard trajectory.
- It does not rebuild any Physlib field. Physlib holds no nonlinear dynamics file.
