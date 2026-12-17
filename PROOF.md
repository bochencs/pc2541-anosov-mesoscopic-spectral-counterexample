# A counterexample with spatially localized perturbations

## Result

The proposed conclusion fails in **both** symmetry classes. We use the orbit hypothesis on the level $p^{-1}(E)$, as in [Condition IV(4) of the source](https://arxiv.org/html/2610.09869#S1.SS2). Section 7 gives a version that also covers every nonconstant periodic orbit at other energies. In fact one connected surface, one choice of scales and one fixed real test function suffice. For each class there is a sequence tending to zero along which the laws of the centered statistic, averaged over the perturbation and the energy, fail to be tight. This precludes convergence in probability of the conditional energy laws to *any* fixed probability law.

The construction exploits two features of the hypotheses. The orbit bound only concerns periods up to a specified multiple of the logarithm. There is room to leave a longer band of logarithmic periods entirely unperturbed. Also, a smooth compactly supported Fourier transform can have infinitely many small bumps tending to frequency zero. This allows a single test at a finer resolution to detect the exceptional fluctuations of that band. A sign selection will control possible cancellation by every other part of the test.

We give the geometric and probabilistic details below. The semiclassical input is the long-time trace formula of J. Moy. We state the precise form used in §4. No hypothesis about random matrix statistics, decorrelation of long orbits or a trace expansion at superlogarithmic times will be needed.

## 1. A surface and its geodesics

Use the curvature $-1$ hyperbolic plane. We first construct a cocompact, torsion-free group with integral traces. In the real two-by-two matrices let

$$
 I=\operatorname{diag}(\sqrt 2,-\sqrt 2),\qquad
 J=\begin{pmatrix}0&3\\1&0\end{pmatrix},\qquad
 \mathcal O=\mathbb Z 1+\mathbb Z I+\mathbb Z J+\mathbb Z IJ .
$$

Here $1$ denotes the identity matrix. We have $I^2=2$, $J^2=3$ and $JI=-IJ$, so this full lattice is a ring closed under adjugation. The determinant of $a+bI+cJ+dIJ$ is

$$
 a^2-2b^2-3c^2+6d^2.
$$

If it vanishes, reduction modulo $3$ first forces $3\mid a,b$ and then, after division by $3$, forces $3\mid c,d$. Descent excludes every nonzero singular element.

The group $G=\mathcal O\cap\mathrm{SL}_2(\mathbb R)$ is discrete and cocompact. Here is a compactness argument. For any $g\in\mathrm{SL}_2(\mathbb R)$ the lattice $\mathcal O g$ has fixed covolume since right multiplication has determinant $(\det g)^2$. A ball of volume larger than that covolume contains two different points congruent modulo the lattice, by integrating its multiplicity in a fundamental cell. Thus there is $u\in\mathcal O$ with $0<\|ug\|\le C$ for a uniform constant $C$. Its determinant $m$ is a nonzero integer of bounded size. For each possible $m$ and each occurring residue modulo $|m|\mathcal O$, fix a representative $u_0$ with that determinant. Then $u_0^{-1}u$ belongs to $G$ by the adjugate formula, and $u_0^{-1}ug$ is uniformly bounded. This proves compactness of the quotient.

Let $\Gamma$ be the kernel of reduction modulo $5\mathcal O$ on $G$. It has finite index. Its traces are integers congruent to $2$ modulo $5$. The only possible trace of absolute value at most $2$ is $2$, and in that case $\det(\gamma-1)=0$ implies $\gamma=1$. Thus all nonidentity elements are hyperbolic and the projection to the projective group is faithful. The quotient

$$
 M=\Gamma\backslash\mathbb H^2
$$

is a closed connected orientable hyperbolic surface. A translation of length $\ell$ has $2\cosh(\ell/2)=|\operatorname{tr}\gamma|$. Consequently there is a positive minimum length, there are at most $C e^{T/2}$ distinct lengths up to $T$, and different lengths up to $T$ are separated by at least $c_* e^{-T/2}$. The last fact follows from the mean value theorem. In estimates, constants such as $C,c_*$ may change from line to line and are independent of $T$ and the semiclassical parameter.

### Counting with multiplicities

Oriented periodic orbits, including iterates, correspond to nontrivial conjugacy classes in $\Gamma$ by lifting the orbit to the translation axis. The subgroup preserving an axis acts by translations since an orientation-preserving isometry of the plane interchanging its endpoints would be a half-turn, excluded by torsion-freeness. The translation subgroup is discrete and cyclic. Its generator in a chosen direction gives the primitive orbit. These observations also show that a projected primitive geodesic has the same tangent orientation at any two lifts to the same axis related by a deck transformation.

Fix $o\in\mathbb H^2$. The number of group elements with $d(o,\gamma o)\le S$ is comparable to $e^S$ for large $S$. Indeed the orbit is uniformly separated and uniformly dense up to a bounded distance by compactness. Disjoint small balls and covering balls of fixed large radius give the upper and lower bounds by hyperbolic area growth $2\pi(\cosh S-1)$. By conjugating an axis to meet a fixed compact set, the number of classes of length at most $S$ is at most $C e^S$.

We will need at least

$$
 c_* T^{-1} e^{(A+B)/2}
 \quad\text{primitive classes with}\quad A\le\ell\le B,
 \qquad A=3T/4,\quad B=7T/8.                         \tag{1}
$$

For a class of length $\ell\le B$, the number of its representatives moving $o$ by at most $B$ is bounded by

$$
 C(1+\ell)e^{(B-\ell)/2}.                         \tag{2}
$$

Indeed, for a representative $g$ with axis $D$, a conjugate $k^{-1}gk$ has displacement at $o$ equal to that of $g$ at $ko$. At distance $s$ from $D$ this displacement $d$ satisfies $\sinh(d/2)=\cosh s\,\sinh(\ell/2)$, by the hyperboloid coordinates $(\cosh s\cosh t,\cosh s\sinh t,\sinh s)$ along the axis. Hence $|s|\le (B-\ell)/2+C$. Multiplication of $k$ on the left by powers of $g$ allows the foot coordinate $t$ to be in an interval of length $\ell$. Count separated orbit points in this strip by disjoint balls. Enlarging both coordinate intervals by a fixed constant contains the balls, since the metric is $ds^2+\cosh^2 s\,dt^2$. Integrating the area element $\cosh s\,ds\,dt$ proves (2).

Summing (2) in unit length intervals below $A$ with the class upper bound gives at most $C(1+T)e^{(A+B)/2}=o(e^B)$ elements. There are at most $CTe^{B/2}$ imprimitive classes up to $B$ by the minimum length and the primitive length bound $B/2$ for their roots. In $[A,B]$ their representatives contribute at most $CT(1+T)e^{B-A/2}=o(e^B)$. At least $c_*e^B$ elements remain. Dividing by the upper bound $C(1+B)e^{(B-A)/2}$ from (2) gives (1).

## 2. Spatial separation after removing small pieces of each short geodesic

Put $r=h^\beta$. We will use $T$ tending to infinity with

$$
 e^T\sqrt r=o(1).
 \tag{3}
$$

Call the primitive unoriented geodesics of length at most $T/4$ short. For **each** short geodesic, we can keep at least half of its arclength so that a ball of radius $10r$ about any kept point meets no lift of a closed geodesic of primitive length $\le T$ other than the axis through the point. This is a statement in the plane about the ball centered at a chosen lift of the point. It includes other lifts of the same geodesic. We prove it next.

Divide the geodesic into at most $1+\ell$ arcs of length at most one, and lift each arc, translating its starting point into a fixed compact set. Write $D$ for the complete axis of the lifted arc. Any possible interfering axis $D'$ of primitive length at most $T$ meets a fixed bounded neighborhood of that compact set. A corresponding translating element moves $o$ by at most $T+C$, so the number of such axes is at most $Ce^T$.

For any distinct $D,D'$ in this count, the subset of the unit arc within distance $10r$ of $D'$ has diameter at most $\sqrt r$ in the arclength parameter, for all sufficiently small $h$. Otherwise choose two points of that subset spaced at least $\sqrt r$ apart, and corresponding points of $D'$ at distance at most $10r$ from them. Orient both pairs from first to second. Their initial unit tangent vectors, with base points, are within $C\sqrt r$ of one another in a smooth frame metric. In detail, the vector $\exp_x^{-1}y$ is smooth in the endpoints on the compact region under consideration, including at the diagonal. Perturbing the two endpoints changes its frame components by $O(r)$. Dividing by its length, at least $\sqrt r$ for the original pair, gives the stated bound.

To see the contradiction, identify the oriented unit tangent bundle of the plane with $\mathrm{PSL}_2(\mathbb R)$ by its simply transitive action on frames. Smooth local lifts to matrices on a finite cover of this compact region give matrices $U,V$ for the two initial frames with uniformly bounded entries and inverses and $\|U-V\|\le C\sqrt r$. A translation along the first axis has the form

$$
 \pm\big(\cosh(s/2)1+\sinh(s/2)U H U^{-1}\big),
 \qquad H=\operatorname{diag}(1,-1),
$$

using a standard reference frame along the upward vertical axis, with signed length $s$. The second translation has the analogous form with $V$. For the two deck translations $g,g'$ of length at most $T$, the difference $gg'-g'g$ has norm at most $Ce^T\sqrt r$, by taking the matrix commutator and using $U H U^{-1}-V H V^{-1}=O(\sqrt r)$. It belongs to the fixed lattice $\mathcal O$. By (3) it vanishes. Commuting hyperbolic translations have the same axis (they preserve the same two eigenlines), contradicting distinctness.

Thus the total discarded arclength is at most $C(1+\ell)e^T\sqrt r=o(\ell)$ uniformly by the positive minimum length. Projecting the remaining points to $M$ proves the claim. In particular no segment of a different primitive geodesic of length $\le T$ meets a radius-$r$ ball about such a point. Any visit of the same primitive geodesic in this ball has the same oriented tangent along the single lifted axis, in the sense explained in §1. Small balls lift isometrically by compactness.

## 3. The two random operators

Fix any admissible $\alpha,\beta$. Let $X$ run over sufficiently large powers of two, and use

$$
 X\le\lambda=1/h<2X,\qquad T=a\log X .
 \tag{4}
$$

We take $a>0$ sufficiently small, in particular $a<\beta/2$ and $a<1$, so (3) holds. Another smallness condition is specified in §4. On $M$ set

$$
 p(x,\xi)=|\xi|_g^2/2,\qquad E=1/2 .
$$

This elliptic symbol is even and strictly convex. The regular level is the unit cotangent bundle and the flow is the unit-speed geodesic flow. The transverse Jacobi equation $y''-y=0$ gives the invariant contracting and expanding lines, with rates $e^{-t}$ and $e^t$, so it is Anosov. For a period $\ell$ the action equals $\ell$ and the square root of the absolute transverse return determinant $|\det(1-P_\gamma)|$ is $2\sinh(\ell/2)$.

Take a maximal $r/4$-separated set of centers in the projected kept points of §2, across all short geodesics. Such a finite set exists by compactness and packing. The radius-$r$ balls have uniformly bounded overlap by comparing areas of disjoint radius-$r/8$ balls in a slightly larger ball. At each center $x_j$ choose a nonnegative smooth spatial bump $b_j\le1$ equal to one for $d(x,x_j)\le r/3$ and supported in $d(x,x_j)<r$. Rescale a fixed radial bump in normal coordinates. All spatial derivatives of order $k$ are bounded by $C_k r^{-k}$ in a fixed finite atlas. The bumps cover all kept points with sum at least one.

Fix an orientation independently on each short geodesic. Use a smooth radial cutoff $\chi(|\xi|_g^2)$ equal to one near $1$ and supported in $(1/4,4)$. In the ball of each center extend the chosen unit tangent at that center to $V_j(x)$ by radial parallel transport. This extension has uniformly bounded derivatives of each fixed order there by smoothness on a compact set below the injectivity radius. The two choices of symbols are

$$
 q_j^{\rm even}=b_j(x)\chi(|\xi|_g^2),\qquad
 q_j^{\rm odd}=b_j(x)\chi(|\xi|_g^2)\,\xi(V_j(x)).
$$

The products extend smoothly by zero, and satisfy the asserted derivative bounds even with no loss per momentum derivative. For visits to the ball by its short geodesic the geodesic segment follows the unique axis from §2. Parallel transport from the center along that segment is exactly the chosen tangent. Thus on a short oriented orbit the odd factor on each bump visited is identically $+1$ or identically $-1$, according to orientation. No other short geodesic visits the bump.

It follows for either choice, including repetitions of short orbits, that

$$
 \sum_j\left|\int_\gamma q_j\,dt\right|\ge T_\gamma/2 .
$$

For the odd choice the difference under reversal gives twice the left side. In particular both required bounds hold up to $c\log(1/h)$ with $c=a/8$ by (4). All primitive orbits with lengths in $[T/2,T]$ have a neighborhood disjoint from every bump.

For precision, fix the quantization of [Moy, Definition A.10](https://arxiv.org/pdf/2610.09046#page=83). In a finite atlas sending metric area to Lebesgue area, use real cutoffs $\theta_i$ compactly supported in the charts with $\sum_i\theta_i^2=1$. In each chart write the symbol in the corresponding cotangent coordinates, multiply by a smooth real spatial cutoff supported in the chart and equal to one near $\operatorname{supp}\theta_i$, and extend by zero to give a symbol $a_i$. The local operator has kernel

$$
 (2\pi h)^{-2}\int_{\mathbb R^2}
    e^{i(x-y)\cdot\xi/h} a_i((x+y)/2,\xi)\,d\xi
$$

in the oscillatory sense. Multiply on each side by $\theta_i$ and sum the resulting operators on the surface. This gives a linear quantization, symmetric on real symbols by conjugate symmetry of the kernel. Define

$$
 P_h^\omega=\operatorname{Op}_h\left(p+h^\alpha\sum_j\omega_j q_j\right).
$$

This uses the unperturbed symbol exactly as written. The real quadratic Weyl operator is self-adjoint on the order-two Sobolev domain by symmetry and elliptic regularity, and the perturbations for fixed $h$ are bounded self-adjoint operators. Take independent identically distributed real coefficients with common density proportional to $(1-4t^2)_+^3$, which is twice continuously differentiable and supported in $[-1/2,1/2]$. All estimates up to the sign selection will hold for *every* coefficient vector in the full cube $[-1,1]^{J_h}$.

## 4. The logarithmic trace and the untouched band

Use the Fourier convention

$$
 \widehat g(t)=(2\pi)^{-1}\int_{\mathbb R}e^{-itx}g(x)\,dx .
$$

Fix one real even $g$ with nonnegative smooth Fourier transform supported in $1/2<|t|<1$ and equal to one on $3/4\le |t|\le7/8$. Write $E'=E+uh/T$ with $u$ uniform on $[-\pi,\pi]$, independent of the coefficients.

**Trace input.** We use [Moy, long-time trace formula, Theorem 1.1](https://arxiv.org/html/2610.09046#S1.SS3), with the two signs of time made explicit in [Moy, spectral statistics, Proposition 1.9, equations (1.5)–(1.6)](https://arxiv.org/html/2610.09869#S1.SS8). In the special case used here, for a fixed elliptic Hamiltonian with a regular Anosov level on a closed orientable surface, a real perturbation $p_\delta=p+\delta q_h$ uniformly bounded in the order-two symbol class with at most $h^{-\beta}$ loss per derivative on $q_h$, $0\le\delta\le h^\alpha$, $2\beta<\alpha\le1$, and the free geodesic Hamiltonian above, the formula is

$$
 \operatorname{Tr}g\left(\frac{T(P_h^\omega-E')}{h}\right)
 =
 \sum_{\gamma}\sum_{\varepsilon=\pm1}
 \frac{\ell_\gamma^\#\,\widehat g(\ell_\gamma/T)}
      {T\,2\sinh(\ell_\gamma/2)}
 e^{i\varepsilon(S_\omega(\gamma)/h+u\ell_\gamma/T)}+O(1).
 \tag{5}
$$

Here $1\le T\le a_0\log(1/h)$ for a sufficiently small fixed $a_0>0$, $\gamma$ ranges over the unperturbed oriented periodic orbits, $\ell^\#$ denotes primitive length, and $S_\omega$ is the canonical action of their continuous deformation at fixed energy for $\delta=h^\alpha$. Reversing the convention for $u$ merely reflects its uniform law.

For clarity, $q_h=\sum_j\omega_j q_j$ has common symbol bounds by §3, including for all choices of centers and all $a$ under consideration. Higher $\delta$ derivatives vanish and the symbol remainder in that theorem is zero. Hence we may now fix $a<a_0$ in (4), taking common bounds for both families. The deterministic trace theorem imposes **no** orbit coverage condition. Theorem 1.1 fixes the time constant for the exponents and underlying flow, independently of the coverage cutoff. Were a bounded error to fail uniformly for these symbol sums, we could pick a sequence of distinct $h$ decreasing to zero along which the errors diverge. Taking just the selected sums at those values of $h$ and zero elsewhere gives a single family satisfying Assumption 2 there, contradicting the theorem. That assumption requires regularity in $\delta$ and symbol bounds uniform in $h$, with no continuity in $h$.

In the formula at energy $E$ the test is $g(\cdot-u)$. Its translates for $|u|\le\pi$ have uniformly bounded Schwartz seminorms. All Fourier derivatives at zero vanish, so the Weyl terms vanish. The Weyl remainder $O(h^{N(1-2\beta)-C_2})$ with $N$ large and the oscillatory remainder $O(h^\epsilon)$ in Theorem 1.1 are bounded uniformly.

To handle the signs explicitly, split the translated test into the parts with positive and negative Fourier support. They are conjugate since the translated test is real. Use the positive-time derivation in §6.7 (pp. 66–69, retaining the time-partition window factor $\omega_\nu(T_\gamma - t_n)$ on p. 68 until summing over $\nu$) for the one-sign expression in Theorem 1.1 on the corresponding half, then use self-adjointness for the conjugate half, as in the paired expression (1.5)–(1.6) of Proposition 1.9 in the second reference. The Maslov indices vanish for this geodesic Hamiltonian, as also recorded after Theorem 1.2 there. Indeed the weak unstable plane projects isomorphically to the base by the Jacobi description in §3. Formula (5) only requires a bounded remainder and uses no probabilistic conclusion of either paper.

For each primitive orbit in the support of (5), $p_\delta$ is unchanged on a neighborhood of the orbit by §3. It is therefore its own continuation, and $S_\omega(\gamma)=\ell_\gamma$ exactly. Uniqueness follows locally at every $\delta$ from the invertible transverse fixed-point equation for the hyperbolic return, so a continuous continuation starting at this orbit must stay on it.

The total absolute contribution of all iterates of order at least two is $O((1+T)^2)$, even without controlling their actions. In a unit interval $[m,m+1]$ there are at most $C(1+m)e^{(m+1)/2}$ such orbits by the bound in §1 applied to their primitive roots. Each term is $O(e^{-m/2})$ for the lengths in (5).

Group primitive terms of the same length and put

$$
 b_\ell=\frac{m_\ell\ell\,\widehat g(\ell/T)}{T\,2\sinh(\ell/2)},
 \qquad D=\sum_\ell b_\ell^2 ,
$$

where $m_\ell$ counts oriented primitive classes of length $\ell$ and the sum is over distinct lengths in the band. The coefficients are nonnegative. By (1) and the plateau of $\widehat g$,

$$
 \sum_\ell b_\ell\ \ge\ c_* e^{-B/2}T^{-1} e^{(A+B)/2}
 = c_* T^{-1}e^{A/2}.
$$

The length count and Cauchy–Schwarz give

$$
 D\ \ge\ c_* T^{-2}e^{A-T/2}
 = c_* T^{-2}e^{T/4}.                                      \tag{6}
$$

In particular, after subtracting the energy mean at each fixed coefficient vector, the trace in (5) is

$$
 F_\lambda(u)+O((1+T)^2),\qquad
 F_\lambda(u)=
 \sum_{\ell,\,\varepsilon=\pm1}
 b_\ell e^{i\varepsilon\lambda\ell}
 \left(e^{i\varepsilon u\ell/T}-\operatorname{sinc}(\pi\ell/T)\right),
 \tag{7}
$$

where $\operatorname{sinc}(s)=\sin(s)/s$ for nonzero $s$. This real function is the same in both classes. All errors are uniform in $u,\omega$ and $\lambda$ in (4).

## 5. Selecting a large fluctuation on a set of energies of positive measure

Denote normalized integration on $[-\pi,\pi]$ by $\mathbb E_u$ and normalized integration over $[X,2X)$ by $\mathbb E_\lambda$. The coefficients and the list of lengths in (7) stay fixed throughout that latter interval. With

$$
 M_\lambda=\mathbb E_u |F_\lambda|^2,\qquad
 H_\lambda=\mathbb E_u |\partial_u F_\lambda|^2,
$$

we have for all large $X$

$$
 \mathbb E_\lambda M_\lambda\ge D,\qquad
 \mathbb E_\lambda H_\lambda\le3D.                         \tag{8}
$$

To prove these inequalities use the distinct signed frequencies $\nu=\varepsilon\ell$. The average of $e^{i\lambda(\nu-\nu')}$ for unequal frequencies has absolute value at most $2/(X|\nu-\nu'|)\le C e^{T/2}/X$ by §1. The factors in parentheses in (7) and their first derivatives are bounded by two. Thus the total absolute off-diagonal error in each identity is at most

$$
 \frac{Ce^{T/2}}X\left(\sum_\ell b_\ell\right)^2
 \le C e^T D/X=o(D)
$$

by $a<1$. The diagonal in the first is
$2\sum_\ell b_\ell^2(1-\operatorname{sinc}^2(\pi\ell/T))\ge 2(1-4/\pi^2)D$,
and that in the second is $2\sum_\ell b_\ell^2(\ell/T)^2\le 2D$, proving (8).

There exists $\lambda\in[X,2X)$ with $M_\lambda-H_\lambda/8\ge D/2$ by (8). Fix this $\lambda$, hence $h=1/\lambda$. Write $M_*=M_\lambda$. Then $M_*\ge D/2$ and $H_\lambda\le 8M_*$. Starting from a point of absolute value at most $\sqrt{M_*}$ and integrating the derivative using Cauchy–Schwarz gives

$$
 \sup_u |F_\lambda(u)|\le K\sqrt{M_*},
 \qquad K=1+2\pi\sqrt8 .
$$

Consequently

$$
 \mathbb P_u\{|F_\lambda|\ge\sqrt{M_*/2}\}\ge 1/(2K^2)=:p_*,
 \tag{9}
$$

by bounding the contribution to the second moment below the threshold by $M_*/2$ and that above by $K^2 M_*$ times the probability. Thus the growth in (6) cannot be concentrated on an energy set of vanishing measure at this $h$. We select such an $h$ in each large dyadic interval for $\lambda$.

## 6. A single test at the requested resolution

For all sufficiently small $h$ define

$$
 \eta=h/T^2,\qquad \Delta E=\pi h/T,
 \tag{10}
$$

using (4). For the intermediate trace at resolution $h/T$, the energy averaging width is only $\pi$ times that resolution, so this step does not invoke the scale separation required for a logarithmic central limit theorem. At the resolution (10) the four ratios $h^2/\eta$, $\eta\log(1/h)/h$, $\eta/\Delta E$ and $\Delta E/h$ all tend to zero. Let $Z_h^\sigma(f)$ be the centered statistic of the question at (10), with $\sigma$ denoting the even or odd model. It is a random variable on the joint coefficient and energy space, with centering over the energy **alone** for each fixed coefficient vector.

For the moment consider

$$
 G_T(z)=e^{-\sqrt T}g(z/T).
$$

By linearity $Z_h^\sigma(G_T)$ is exactly $e^{-\sqrt T}$ times the centered trace in (7). Thus for the selected $h$ from each interval, simultaneously in the two classes, and uniformly for every coefficient vector, (6)–(9) give

$$
 \mathbb P_u\{|Z_h^\sigma(G_T)|>R_T\}\ge p_*,
 \qquad R_T=e^{T/16}                                         \tag{11}
$$

for sufficiently large $T$. Indeed on the event in (9) the lower bound after multiplication is $e^{-\sqrt T}(c_*e^{T/8}/T-C(1+T)^2)>R_T$.

We now remove all dependence of the test on $h$. Its Fourier packets are

$$
 \widehat G_T(t)=T e^{-\sqrt T}\widehat g(Tt).
$$

They have support in $1/(2T)<|t|<1/T$ and tend to zero in every smooth seminorm, since the order-$m$ bound is $C_m T^{m+1}e^{-\sqrt T}$. Equivalently $G_T$ tends to zero in Schwartz space. For a **fixed** $h$, $Z_h^\sigma$ is continuous from Schwartz space to bounded functions of $(\omega,u)$ with the supremum norm. To check this, the perturbation for that $h$ is bounded in operator norm uniformly over its finite cube, so the ordered eigenvalues differ from the unperturbed ones by at most a fixed constant by the min-max principle. The order-two elliptic Weyl bound in dimension two gives at most $C_h(1+s)$ unperturbed eigenvalues below $s\ge0$. Therefore the sum of $(1+|(E_j^\omega-E')/\eta|)^{-3}$ is uniformly bounded for this $h$ by dyadic summation, and centering costs at most a factor of two. The same bounds give measurability by continuity of the ordered eigenvalues and uniform convergence of the sums.

Choose an increasing subsequence $T_k$ of the selected scales, with corresponding $h_k$, and fixed signs $s_k\in\{-1,1\}$ inductively for $k=1,2,\ldots$. Let $\sigma_k$ alternate between the two models. At step $k$ take $T_k\ge k^2$ large enough that (11) holds, $R_{T_k}>k+1$, $T_k>2T_{k-1}$ when $k>1$, and

$$
 \sup_{\omega,u}|Z_{h_j}^{\sigma_j}(G_{T_k})|\le 2^{-k}
 \quad (1\le j<k).                                         \tag{12}
$$

There are only finitely many constraints of the last type, so fixed-$h$ continuity suffices. Let $f_0=0$, $f_{k-1}=\sum_{j<k}s_jG_{T_j}$. Pointwise, $\max(|x+y|,|x-y|)\ge |y|$. Apply this with $x=Z_{h_k}^{\sigma_k}(f_{k-1})$ and $y=Z_{h_k}^{\sigma_k}(G_{T_k})$. By (11) and the union bound at least one deterministic sign $s_k$ yields

$$
 \mathbb P_{\omega,u}\{|Z_{h_k}^{\sigma_k}(f_k)|>k+1\}
 \ge p_*/2,\qquad f_k=f_{k-1}+s_kG_{T_k}.
$$

This selection depends only on the laws, never on the sampled coefficients or energy.

The series defining the real even function

$$
 f=\sum_{k\ge1}s_kG_{T_k}
$$

converges in Schwartz space, since each fixed seminorm is bounded termwise by a polynomial in $T_k$ times $e^{-\sqrt{T_k}}$, summable for $T_k\ge k^2$. Its Fourier transform is smooth, supported in $[-1,1]$ and nonzero by disjointness of the packets. For each $j$, the total effect of terms $k>j$ on $Z_{h_j}^{\sigma_j}$ has supremum norm at most $\sum_{k>j}2^{-k}\le1$ by (12). Hence

$$
 \mathbb P_{\omega,u}\{|Z_{h_j}^{\sigma_j}(f)|>j\}
 \ge p_*/2
 \quad\text{for every }j.                                  \tag{13}
$$

Both alternating subsequences thus fail tightness.

If the conditional energy laws converged weakly in probability to the stated Gaussian, their integrals against each bounded continuous function would converge in probability to the corresponding constant. Boundedness then gives convergence of the expectations over the coefficients, hence weak convergence and tightness of the joint laws. The formulation via good coefficient sets of probability tending to one implies the same conclusion. Equation (13) contradicts it separately for both classes. In particular the argument uses tail probabilities and does not infer failure of weak convergence from large variance alone.

Finally, if a particular positive cutoff constant $c$ is specified in advance, multiply $p$, both families of $q_j$, $E$, $\eta$ and $\Delta E$ by the same fixed $v>0$ with $vc\le a/8$. Periods become $\ell/v$ and the lower bounds hold with constant $v/2$ up to $c\log(1/h)$. The scaled operator has eigenvalues multiplied by $v$, so all normalized counts and their centered laws are unchanged. The scale limits persist. If a lower constant $c_0$ is prescribed as well, use a fixed extra amplitude factor at least $\max(1,2c_0/v)$ on both bump families before the proof of (5). The fixed amplitude changes the seminorm bounds by constant factors only. The time constant of the deterministic theorem is unchanged, and the sign selection is made for these families. This finishes the disproof.

## 7. A variant with the orbit bound at all energies

Here is a modification if the quantifier on periodic orbits is read without an energy restriction. As usual a periodic orbit is nonconstant. Use the same metric, now with the order-one Hamiltonian

$$
 p=\sqrt{2}\sqrt{1+|\xi|_g^2},\qquad E=2 .
$$

It is even, elliptic and strictly convex. At momentum norm $s$ its fiber Hessian has radial and transverse eigenvalues $\sqrt 2(1+s^2)^{-3/2}$ and $\sqrt 2(1+s^2)^{-1/2}$. Being a function of the free Hamiltonian, it preserves $s$ and traverses geodesics at constant speed $v(s)=\sqrt 2 s/\sqrt{1+s^2}$. On $s=1$ the restricted flow, its transverse return maps and its actions are exactly those used in §§3–5.

Choose $a$ as before, including the trace-time restriction for this Hamiltonian, and put $c=a/(8\sqrt 2)$. Let $\ell_0>0$ be a common lower bound for closed geodesic lengths and set $\kappa=\ell_0/(\sqrt 2 c\log(1/h))$. With the same spatial bumps and tangent fields use

$$
 q_j^{\rm even}=b_j,\qquad
 q_j^{\rm odd}=b_j\frac{\xi(V_j)}{\sqrt{|\xi|_g^2+\kappa^2}}.
$$

These are symbols of order zero with the allowed losses. On bounded momentum sets one can write the quotient as a smooth function of $x$ and $\xi/\kappa$ with uniformly bounded mixed derivatives in those variables. Each momentum differentiation therefore costs at most $C/\kappa=O(\log(1/h))$, bounded by $C' h^{-\beta}$. On $|\xi|_g\ge1$ differentiating the quotient instead gains one inverse momentum power per momentum derivative, uniformly for $\kappa\le1$. The spatial bump estimates are unchanged.

A period $T_\gamma\le c\log(1/h)$ entails
$\ell_0\le v(s)T_\gamma\le\sqrt 2 c\log(1/h)\le T/4$. Thus the primitive geodesic is short, and $s\ge\kappa$. Half its arclength still accounts for at least half its traversal time. On each visited bump the directional factor has constant sign and magnitude $s/\sqrt{s^2+\kappa^2}\ge 1/\sqrt 2$. Both bounds follow with constant $1/(2\sqrt 2)$, including all repetitions. The rescaling at the end of §6 again allows any specified period cutoff constant, with speed factor $v$ chosen so that $v$ times the specified cutoff constant is at most $a/(8\sqrt 2)$. For a prescribed $c_0$ take the extra amplitude at least $\max(1,2\sqrt 2 c_0/v)$.

The general order-$m>0$ trace theorem cited in §4 applies with $m=1$. No amplitude or phase in the untouched band on $s=1$ changes. At fixed $h$ these perturbations are bounded operators by the order-zero calculus. The elliptic Weyl counting bound is now $C_h(1+s')^2$ below spectral parameter $s'\ge0$, still summable against the cubic weight by dyadic shells. Hence the parameter selection and single-test construction apply verbatim to this pair of models.
