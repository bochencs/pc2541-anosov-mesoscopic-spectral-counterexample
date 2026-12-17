# PC-2541: Counterexample to Universal GOE and GUE Mesoscopic Spectral Limits Beyond the Ehrenfest Scale

Complete mathematical proof, exact arithmetic verification script, and Lean 4.35.0 companion formalization for **PC-2541** (*GOE and GUE mesoscopic spectral limits beyond the Ehrenfest scale for random perturbations near Anosov energy levels*).

## Main Result

**No** in both the time-reversal-symmetric (GOE) and strongly time-reversal-breaking (GUE) classes under the stated hypotheses (`PROOF.md` §§1–7). Specifically, on a single closed, connected, oriented arithmetic hyperbolic surface $M = \Gamma \backslash \mathbb H^2$ (derived from the torsion-free level-5 norm-one congruence lattice of the quaternion division algebra $(2, 3)_{\mathbb Q}$), for **every** admissible exponent pair $0 < 2\beta < \alpha \le 1$ ($\beta < 2 - 2\alpha$), there exist:
- two random semiclassical perturbation families $P_h^{\mathrm{sym}}(\omega)$ and $P_h^{\mathrm{brk}}(\omega)$ satisfying all symbol, support, i.i.d. compactly supported $C^2$ law, short-orbit coverage, and strong time-reversal-breaking hypotheses of J. Moy (`arXiv:2610.09869`, Conditions I–IV and Definition 1.3),
- a fine mesoscopic scale pair $\eta(h) = h/T^2$, $\Delta E(h) = \pi h/T$ with $T \asymp \log(1/h)$ satisfying $h^2 \ll \eta \ll h/\log(1/h)$ and $\eta \ll \Delta E \ll h$, and
- **one fixed** real even Schwartz test function $f \in \mathcal S(\mathbb R)$ with $\operatorname{supp} \widehat f \subset [-1, 1]$,

such that along an infinite subsequence $h_k \downarrow 0$ in each symmetry class, the energy-centered normalized linear statistics satisfy
$$\mathbb P_{\omega, E'}\!\left(\left|\mathcal N_{h_k}(f; \omega, E')\right| > k\right) \ge \frac{1}{4(1 + 2\pi\sqrt{8})^2} > \frac{1}{2500}$$
for all $k \ge 1$ (`FixedTest.fixedTest`). Consequently, the conditional energy laws fail tightness in probability and cannot converge weakly in probability (nor on probability-$1 - o(1)$ good sets of $\omega$) to the universal Gaussian GOE/GUE variance limits.

## Proof Architecture (`PROOF.md` §§1–7)

1. **Level-5 quaternion hyperbolic surface and primitive trace multiplicity (§1)**: Uses the $\mathbb Z$-order of $(2, 3)_{\mathbb Q}$ ($N(a, b, c, d) = a^2 - 2b^2 - 3c^2 + 6d^2$, ramified at $2$ and $3$) and its torsion-free level-5 congruence kernel to construct a closed hyperbolic surface with $\ge c T^{-1} e^{13 T / 16}$ oriented primitive closed geodesics in $[3T/4, 7T/8]$ distributed over only $O(e^{T/2})$ distinct integral traces.
2. **Separating short-orbit coverage from the deterministic trace horizon (§§2–3)**: Places $h^\beta$-scale random bumps along retained arcs of all periodic geodesics up to $c_{\mathrm{cov}} \log(1/h)$ while avoiding the $10 h^\beta$-neighborhood of every primitive geodesic of length in $[T/2, T]$ ($c_{\mathrm{cov}} \log(1/h) < T/2 < T \le c_{\mathrm{tr}} \log(1/h)$). Because distinct lifts in the fixed arithmetic lattice cannot stay within $10 h^\beta$ over length $\ge h^{\beta/2}$ without commuting, at least half of every short geodesic's arclength is covered with uniform sign, satisfying Condition IV(4) and Definition 1.3 in `arXiv:2610.09869`.
3. **Untouched band variance explosion and single fixed Schwartz test (§§4–6)**: Evaluates the energy-centered trace of individual packet components $G_T(z) = e^{-\sqrt{T}} g(z/T)$ at fine resolution $\eta = h/T^2$ via Moy's deterministic logarithmic Gutzwiller trace formula (`arXiv:2610.09046`, Theorem 1.1; only packet duration $L = T \le c_{\mathrm{tr}}\log(1/h)$ is required). Coherent addition across arithmetic trace multiplicities yields $L^2$ energy $D \gtrsim T^{-2} e^{T/4}$, overpowering the $e^{-\sqrt{T}}$ Schwartz damping, and an inductive sign choice (`PC2541.lean`: `selectParameter`, `positiveMass`, `chooseIncrement`, `fixedTest`) assembles a single fixed Schwartz test $f$ escaping to $\infty$ on joint probability $\ge p_*/2$ in both classes.

## Repository Contents & Verification Scope

- [`PROOF.md`](PROOF.md): Complete self-contained mathematical proof (§§1–7), taking J. Moy's deterministic logarithmic Gutzwiller trace theorem (`arXiv:2610.09046`, Theorem 1.1) as an external cited input.
- [`PC2541.lean`](PC2541.lean): Auxiliary Lean 4.35.0 / Mathlib formalization of 4 supporting probabilistic parameter-selection and inductive sign-assembly lemmas (`selectParameter`, `positiveMass`, `chooseIncrement`, `fixedTest`), verified with `-DwarningAsError=true` and standard axioms `[propext, Classical.choice, Quot.sound]` only.
- [`verify_pc2541.py`](verify_pc2541.py): Pure Python standard-library exact verifier checking quaternion norm nonvanishing mod 9, lattice multiplication closure and covolume 24, explicit finite coset representatives, level-5 torsion-free trace witnesses, and exact rational exponent and inductive sign-selection checks.
- [`check_lean.sh`](check_lean.sh), [`lakefile.toml`](lakefile.toml), [`lean-toolchain`](lean-toolchain), [`lake-manifest.json`](lake-manifest.json): Portable Lean 4.35.0 build configuration.
- [`outputs/verification_output.txt`](outputs/verification_output.txt): Recorded verification output.
- [`AI_TRAJECTORY.md`](AI_TRAJECTORY.md) & [`trace/session_trace.jsonl`](trace/session_trace.jsonl): Chronological session overview and redacted UTC event trajectory.
- [`SHA256SUMS.txt`](SHA256SUMS.txt): SHA-256 integrity manifest.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc2541.py
shasum -a 256 -c SHA256SUMS.txt
```
