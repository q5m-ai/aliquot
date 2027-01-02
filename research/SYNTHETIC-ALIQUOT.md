# Can the nonzero zeta frequencies bound one aliquot orbit?

**They can measure its growth. I did not get an independent bound on that growth.** The distinction here is between following one seed indefinitely and restarting at a different seed for each finite test. This is a conditional argument for review, not a proof or disproof of Catalan–Dickson.

Write $n_0=N$, $n_{i+1}=s(n_i)=\sigma(n_i)-n_i$ while $n_i>0$. Three results of the attempt:

1. On **one fixed seed**, a single smooth test on the zeta zeros, with a polynomial number of copies of the first $h$ steps, recovers $n_h/N$ to relative error $o(1)$. No zero is picked to suit the orbit. Even escape much slower than exponential would be detected.
2. **Without extra copies**, the same test on just the steps setting records recovers the logarithmic record gain up to $O_N(r\log\log r/\log r)$ after $r$ records. This would detect sustained exponential growth per record, in particular the [proposed supplier escape](TWELVE-SUPPLIER-RENEWAL.md).
3. **Let the seed vary** and for any fixed $h$ there are actual blocks with all $h$ ratios tending to 2 for which the first test tends to zero, and others for which it tends to $2^h$. Both can start at $1$ modulo every fixed integer eventually. The two starting numbers can have ratio tending to one. Even adding the ordinates of the zeros of every fixed Dirichlet $L$-function gives the same two extremes.

## The test and the bound that would settle the question

Use the [two-axis Riemann–Roch formula][rr] of *Synthetic arithmetic cohomology I* at zero adjusted widths. For a smooth compactly supported nonnegative function $f$ use the seam $p(t)=e^{-t/2}f(t)$, subtract it from a rectangle of widths $\int p,\int e^t p$, and write

$$Q(f)=\ell H^1=\tfrac12\sum_\gamma |\widehat f(\gamma)|^2,\qquad \widehat f(u)=\int f(t)e^{iut}\,dt.$$

The ordinates $\gamma$ of the nontrivial zeta zeros include multiplicities. **Zero is not an ordinate** ([source][zeros]). For signed tests use the quadratic form on the right. A shift by $\log d$ multiplies each coordinate by $d^{i\gamma}$. Use the following operator for a source $n$:

$$T_n f(t)=\sum_{d\mid n,\ d>1} d^{-1} f(t-\log d),\qquad K_n(u)=\sum_{d\mid n,\ d>1}d^{-1+iu}.$$

Put $T=T_{n_{h-1}}\cdots T_{n_0}$ and $P(u)=\prod_{i<h}K_{n_i}(u)$. At the **missing** frequency, complementary divisors give $K_n(0)=s(n)/n$, so $P(0)=n_h/N$. At every other frequency $|P(u)|\le P(0)$.

**Fixed-seed estimate.** There is one $f$ specified below, independent of $N$ and $h$, for which, with $m=h^5$,

$$B_h=\left(\frac{Q(T^m f)}{Q(f)}\right)^{1/(2m)},\qquad
 (1-o(1))\frac{n_h}{N}\le B_h\le\frac{n_h}{N}. \tag{1}$$

Here $T^m$ reuses the **same** finite list of operators, not $mh$ orbit steps. Equivalently $B_h$ is the $L^{2m}$ norm of $P$ for the fixed probability weights $|\widehat f(\gamma)|^2/(2Q(f))$. The idea is to find zeros at which the divisor phases nearly agree, then prove that their total weight is large enough to survive taking this root. The weights are not adjusted to pick out those zeros.

The error is uniform for $N\le h$ as $h\to\infty$ whenever the endpoint exists. Set $B_h=0$ on and after termination without applying $s$ to zero.

Consequently a sufficient target is

$$\boxed{\displaystyle \liminf_{H\to\infty}\frac1{H^3}\sum_{h=1}^H B_h^2=0\quad\text{for each fixed } N.} \tag{2}$$

In fact a terminating or eventually periodic orbit has bounded $B_h$. An escape would have distinct positive terms, so the liminf is at least $1/(3N^2)$ by (1) and the sum of the first $H$ squares. Removing finitely many initial terms does not affect this lower bound. No monotonicity or rate of escape was assumed.

[Attacking (2) with the actual successors](SYNTHETIC-SUCCESSORS.md) gives a negative term in an upper bound for the log gain. Only correlations of the same prime power at steps far apart in both time and value can offset it. A fixed-seed estimate for those correlations remains open.

## How to see the missing frequency

The following quantitative use of the [profile explicit formula][explicit] is the main step. Take a nonzero smooth nonnegative bump supported in $[-1/8,1/8]$, convolve with its reflection and normalize the result $g$ to have $L^2$ norm one. Thus $\widehat g\ge0$. Put

$$g_j(t)=e^{j/2}g(e^jt),\qquad f=\sum_{j\ge1} e^{-j\log(j+2)}g_j.$$

This is smooth with compact support: at each fixed derivative order the growth is only exponential in $j$. Its transform dominates each summand's transform pointwise.

**Short pulse estimate.** For $D(u)=\sum_{a\le X}b_a a^{iu}$ with real coefficients, $X\ge2$ and integer $j\ge C\log(2X)$ for a sufficiently large absolute constant (with $g$ fixed),

$$\tfrac12\sum_\gamma |\widehat g_j(\gamma)D(\gamma)|^2\asymp j\sum_a b_a^2. \tag{3}$$

Apply the explicit formula to $\sum b_a g_j(t-\log a)$. Here are the three terms, with $\delta=e^{-j}$:

* The product of the two pole masses is $O(\delta X^{3/2}\sum b_a^2)$ by Cauchy–Schwarz, since a translate has masses $O(\sqrt{\delta/a})$ and $O(\sqrt{\delta a})$.
* Each diagonal archimedean term has coefficient $j/2+O_g(1)$: integrate $\tfrac12\log(2+|u|)+O(1)$ against $|\widehat g_j(u)|^2du/(2\pi)$ and substitute $v=\delta u$. The log singularity at $v=0$ is integrable. Different centers are separated by at least $1/X$. The [off-origin kernel][arch] is $O(X)$ between their supports, giving total off-diagonal error $O_g(\delta X^2\sum b_a^2)$.
* A prime power $d$ can overlap two translates only when their indices are $a,ad$: if $ad\ne b$ with $b\le X$, then $|\log(ad/b)|\ge1/(2X)$. So the subtracted term is exactly $\sum_{ad\le X}\Lambda(d)b_a b_{ad}/\sqrt d$, where $\Lambda(p^k)=\log p$ for $k\ge1$ and is zero otherwise. Bound twice the absolute summand by $\Lambda(d)(b_a^2/d+b_{ad}^2)$. Now $\sum_{d\mid b}\Lambda(d)=\log b$ and $\sum_{d\le X}\Lambda(d)/d\le 2\log X$ by expanding $\log(\lfloor X\rfloor!)$.

This proves (3), including the lower bound. In particular $0<Q(f)<\infty$ by Fourier domination and the [zero count][zeros].

### A probability measure used only in the proof

For a finite set $S$ of primes and integer $K\ge1$, set $W=\prod_{p\in S}p^K$ and $D(u)=\sum_{a\mid W}a^{iu}$. Take $X\ge2W$, $j=\lceil C\log(2X)\rceil$. Give the zeros probabilities proportional to $|\widehat g_j(\gamma)D(\gamma)|^2$. For $d$ supported on $S$ with $dW\le X$, (3) applied also to $(1-d^{iu})D$ gives

$$\mathbb E|1-d^{i\gamma}|^2\ll 1-\prod_{p\in S}\left(1-\frac{v_p(d)}{K+1}\right)_+\le\frac{\Omega(d)}{K+1}, \tag{4}$$

where $\Omega$ counts prime factors with multiplicity. Indeed the squared coefficient sum of the difference counts the symmetric difference of the divisor box and its translate. Their intersection has the indicated fraction of the box.

Any event of probability at least $1/2$ here has probability at least $\exp(-O(j\log(j+2)))$ under the **fixed** weights $|\widehat f(\gamma)|^2/(2Q(f))$. This follows from (3), $|D|\le W$, and $\widehat f\ge e^{-j\log(j+2)}\widehat g_j$. We pay this cost once, not at each step.

### Proof of (1)

Assume all sources exceed one. For $N\le h$ we have $\max_{i\le h}\log n_i=O(h\log(2h))$. Indeed $s(n)/n\le\log n$ by the harmonic sum, so starting at log height at most $\log h$, the increments before reaching $h^2$ in **log height** are at most $2\log h$; that barrier cannot be reached in $h$ steps for large $h$.

Put $A=\prod_{i<h} n_i$. Take $S$ to be its prime divisors, $K=\lceil h^2\log^3(2h)\rceil$ and $X=AW$. Then $\log A=O(h^2\log h)$ and $j=O(h^4\log^4 h)$. The polynomial $P(u)/P(0)$ is a convex combination of $d^{iu}$ with $d\mid A$. By (4) and $1-\Re z=|1-z|^2/2$ on the unit circle,

$$\mathbb E\left(1-\Re\frac{P(\gamma)}{P(0)}\right)\ll\frac{\log A}{K+1}\ll\frac1{\log^2 h}.$$

On a set of probability at least half we therefore have $|P(\gamma)|\ge (1-O(1/\log^2 h))P(0)$. Pass to the fixed weights and take the $2m$-th root of the moment. The additional factor is at least $\exp(-O(j\log(j+2)/m))=1-o(1)$. This proves (1) with no choice of zeros in the test itself.

### What survives without amplification?

At the first $r$ strict records after the seed, let $x_i$ be the source and $M_i$ the maximum just before the step. Put $M$ equal to the last record and $U=\prod_{i=1}^r (x_i/M_i)T_{x_i}$. Its multiplier at zero is $M/N$. Then, as $r$ grows,

$$0\le\log(M/N)-\tfrac12\log\big(Q(Uf)/Q(f)\big)\ll_N r\frac{\log\log r}{\log r}. \tag{5}$$

The same log-height argument works counting records only, since the next maximum is at most $M_i(1+\log M_i)$. Take $S$ to be all primes through $y=r/\log^{10}r$, $K=\lceil\log^6 r\rceil$, $X=2yW$. Then $j=O(r/\log^3 r)$ even using $\log W\le Ky\log y$. By (4) and Cauchy–Schwarz the expected sum $\sum_{p\le y}|1-p^{i\gamma}|/(p-1)$ is $O(\log r/\sqrt K)$. Use twice this bound on an event of probability at least half.

For **every** $x_i$, the further sum of $2/(p-1)$ over prime factors above $y$ is $O_N(\log\log r/\log r)$. Up to $r\log^2 r$ this follows by summing $O(1/\log y)$ on each dyadic interval, using $\pi(t)\ll t/\log t$; above that cutoff use $\log x_i=O_N(r\log r)$. The elementary prime bound follows by counting primes between $k$ and $2k$ in $\binom{2k}{k}\le4^k$ and summing dyadically.

Finally $|K_x(\gamma)-K_x(0)|\le(1+K_x(0))\sum_{p\mid x}|1-p^{i\gamma}|/(p-1)$ by telescoping the phases of each divisor and summing the geometric series for its exponents. At a record $K_x(0)>1$. Multiply the resulting relative lower bounds and pay the fixed-weight cost once to obtain (5). The loss in (5) alone could swallow all the gain of a slowly growing orbit.

## Trying to prove the upper bound

An attractive estimate is $\sum_{d\mid n,d>1}d^{-2}\le\zeta(2)-1<3/4$ at every source. But this counts equal choices, not equal **products** of choices. We can check the cost of keeping the latter exactly using the [abelian code formula of arithmetic tensor geometry][cut].

Write $P(u)^m=\sum_w c_w w^{iu}$. A left and a right list of $mh$ chosen divisors have the same product if their exponent sums agree in

$$L=\prod_{p\mid A}\mathbb Z/(1+m v_p(A))\mathbb Z.$$

There is no wraparound ambiguity. On the unrestricted $2mh$ registers over $L$, equality of the two sums defines a subgroup. Every nontrivial cut has rank $|L|$: either projection is onto, and the whole subgroup has size $|L|^{2mh-1}$. Thus the planar Gaussian cut formula gives half the perimeter of the placement's convex hull times $\log_2|L|$ (integrate over the cuts separating the points). Contracting each register with the allowed divisor weights $1/d$, zero elsewhere, gives $\sum_w c_w^2$. The geometric cost measures shared indices, **not** this scalar.

In fact $\log |L|\le (\log_2 A)\log(1+m\log_2 A)=o(m)$ for the $m$ of (1). Already the equal-product contribution satisfies

$$\frac{P(0)^{2m}}{|L|}\le\sum_w c_w^2\le P(0)^{2m}$$

by Cauchy–Schwarz and positivity. Even replacing the zero average by ideal orthogonality of **different products** recovers the same endpoint to relative error $o(1)$ after taking roots. For $6\to6\to6$ with one copy the two calculations give $49/324$ for identical choices versus $49/216$ for identical products. There is no assertion that off-diagonal terms in the zeta average have positive sign.

## Can a uniform bound on genuine growing blocks replace that argument?

Even requiring every step to set a record does not give a useful bound independent of the initial size. Fix $h\ge1$ and any positive integer $m$, even one chosen as a function of $h$. There are two families of **actual** $h$-step aliquot blocks. In both, at every position $0\le i\le h$ the integers tend to $(-1)^i$ modulo each fixed modulus, and $n_{i+1}/n_i\to2$ for $i<h$. Yet on the first family $B_h\to0$ and on the second $B_h\to2^h$ with this $m$.

More precisely, for every fixed Dirichlet character $\chi$ and every ordinate $\gamma$ of its primitive $L$-function, simultaneously in the sense of pointwise limits,

$$\sum_{d\mid n_i,d>1}\frac{\chi(d)d^{\mathrm i\gamma}}d\longrightarrow
\begin{cases}0&\text{first family},\\2&\text{second family}.\end{cases} \tag{6}$$

This includes $\gamma=0$ for a nonprincipal character if present. The trivial character at zero is **not** tested. The limit passes through the fixed smooth zeta weights by dominated convergence, since the multipliers are bounded by the real ratios. The same applies to any fixed cyclotomic packet with summable squared weights. This is not convergence in operator norm.

### Choosing the primes

At stage $k$ handle the first $k$ character–ordinate pairs in an enumeration. Let $b$ be a multiple of $k!$ and their moduli. Consider the compact group

$$(\mathbb Z/b)^\times\times\overline{\{(e^{it\gamma})_\gamma:t\in\mathbb R\}}$$

using just the chosen ordinates. Every neighborhood of any point contains primes $(p\bmod b,(p^{i\gamma})_\gamma)$ with divergent reciprocal sum. Indeed, normalize the weights $p^{-s}$ on primes away from $b$ as real $s\downarrow1$. Consider products of a character $\psi$ of the unit group and integer powers of the circle coordinates. Each such product that is nontrivial on the group has mean tending to zero: its numerator is $\log L(s-iu,\psi)+O(1)$ by the Euler product, with $u$ an integer combination of ordinates, and either $u\ne0$ or $\psi$ nonprincipal. Use nonvanishing at $1-iu$ (already the line-one case of the [Dirichlet result][alpoge]) and a continuous local logarithm. The denominator diverges by the pole of zeta. Finite sums of these characters approximate continuous functions by Stone–Weierstrass, giving Haar probability in the limit. A positive bump in a neighborhood proves the assertion. No independence of the ordinates is needed.

Each tested function $(a,z)\mapsto\chi(a)z_\gamma$ has Haar mean zero. For the first family approximate Haar by finitely many point masses to error $1/k$ on these functions; for the second use just the identity. Choose neighborhoods on which all tested functions vary by at most $1/k$. In each take distinct primes above $b+k$ with reciprocal sums approximating the masses times $\log3$, to total error $o(1)$. This is possible by taking the primes large enough to make each final overshoot negligible. Let $D$ be their squarefree product. Thus $\sum_{p\mid D}1/p\to\log3$ and each tested twisted sum tends to zero or $\log3$ respectively. The total of $1/p^2$ tends to zero. Expanding the log of the product $\prod_{p\mid D}(1+\chi(p)p^{-1+i\gamma})$ now gives (6) for $D$, with real ratio tending to 2 in both cases.

### Keeping that product on the same orbit for all $h$ steps

For both families use the same integer $Z$ larger than all chosen primes and $b$, and put $J=b\prod_{p\le Z}p^2$. Starting with $q_0=1$, choose increasing primes $q_j>Z$ congruent to $-1$ modulo $Jq_{j-1}^2$, for $1\le j\le h$. For modulus $a=Jq_{j-1}^2$ use the [short-interval corollary][short] for $\mathbb Q(\zeta_a)$ in $(a^4,2a^4]$: the log discriminant is $O(a\log a)$. Thus $\log q_j=O_h(Z)$ since $\sum_{p\le Z}\log p=O(Z)$. Controlling the size, not just finding a prime, matters here.

Take $n_0=D c\prod_{j=1}^h q_j$. By CRT choose $c$ so $n_0\equiv1\pmod b$ and $c\equiv1$ modulo each $q_j$ and each prime through $Z$ not dividing $b$. For each family the resulting seeds form a progression with step $D\,(\prod q_j)$ times the CRT modulus, whose log is $O_h(Z)$. Take the first seed in each progression above $2^Z$ times the larger step. Then $\log n_0=O_h(Z)$ in both families and their ratio tends to one.

Initially the $q_j$ divide exactly once. While the first $l$ of them do so, $q_1+1$ forces $J\mid\sigma(n_i)$ and $q_{j+1}+1$ forces $q_j^2\mid\sigma(n_i)$ for $j<l$. Subtraction keeps the first $l-1$ exponents exact and negates the residue modulo $J$. This is the [finite supplier argument](GLOBAL.md), not perpetual renewal.

It follows that the entire part through $Z$ of every $n_i$ is exactly $D$. Also $\log n_i=O_h(Z)$ by $s(n)\le n^2$. Larger prime factors contribute at most $O_h(1/\log Z)$ to the sum of $1/(p-1)$, so their full Euler factors change the products by $1+o(1)$ uniformly in the phases. This proves (6) and the asserted block limits.

**Stopping point.** The second family rules out sublinear bounds in the length alone even on strictly increasing, odd, distinct blocks. The first shows why a small signal on any one such block cannot rule out large real growth. Neither family keeps $N$ fixed. The missing estimate is (2) for the successive products selected by one orbit, or a positive liminf for one seed. The profile estimate and the code calculation work just as well for unrelated lists of sources of comparable size; neither exploits $n_{i+1}=s(n_i)$ beyond the height budget and telescoping. I have no independent control of that selection.

**Sources and checks.** These deductions assume the indicated formulas and prime estimates, not a verification of the manuscripts. The estimates (1) and (5) need only the scalar explicit formula with RH and the indicated zero count; identifying it with a cohomology length uses the additional synthetic theorem. The prime construction uses only cyclotomic fields. The [GLn statements][gln] concern specified automorphic families; no identification of the iterated divisor operators with one such family is assumed. [Finite checks](../tests/test_synthetic_aliquot.py) cover the arithmetic identities, not the analytic estimates or infinite conclusions.

[rr]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L820-L863
[zeros]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L1836-L1877
[explicit]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L1981-L2020
[arch]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L2108-L2139
[cut]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L6991-L7044
[short]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex#L11501-L11523
[alpoge]: https://math.mit.edu/~drew/grh/
[gln]: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23628-L23640
