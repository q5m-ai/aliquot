# Can a Hecke trace control the next aliquot index?

**Not a proof or disproof of Catalan–Dickson.** There is an exact realization of one aliquot step using **cusp forms**. The problem is iteration: a trace value determines the index of the next operator. We tried to remove this dependence by expressing even the decision “does the orbit drop below its seed by step $h$?” in Hecke coefficients at the seed. For every fixed $h\ge2$, **no finite linear combination of multiplicative coefficients can make that decision by its sign**. This obstruction is unconditional. The last section tests the announced joint Langlands equidistribution statement separately.

## The cuspidal calculation on one orbit

Write $s(n)=\sigma(n)-n$. The obvious Euler product for $\sigma$ is $\zeta(w)\zeta(w-1)$, not the standard $L$-function of a unitary cusp form. Centering gives local parameters $p^{1/2},p^{-1/2}$, not a pair of unit complex numbers. The [Ramanujan statement][ram] requires cuspidality and unitarity. Instead use a **second moment**.

Let $T_m$ be the Hecke operator on level-one holomorphic cusp forms of even weight $k$, normalized by $m^{-(k-1)/2}$ relative to the classical operator. Write $\tau$ for the limit as $k\to\infty$ of the trace divided by the dimension, on each fixed Hecke polynomial. Then

$$T_aT_b=\sum_{d\mid(a,b)}T_{ab/d^2},\qquad
\tau(T_m)=\frac{\mathbf 1_{m\text{ a square}}}{\sqrt m}.$$

Indeed, in the [Eichler–Selberg trace formula, Conrey–Duke–Farmer, Lemma 1][trace], after normalization the square term is $(k-1)/(12\sqrt m)$ when present. The other terms are $O_m(1)$: the two roots in each elliptic summand have modulus $\sqrt m$ and the divisors in the hyperbolic sum are at most $\sqrt m$. Taking $m=1$ gives the dimension. The Hecke relation reduces every fixed polynomial to a finite sum.

Consequently, with $I=T_1$,

$$B_n=T_n^2-I=\sum_{d\mid n,\ d>1}T_{d^2},\qquad
\tau(B_n)=\sum_{d\mid n,\ d>1}\frac1d=\frac{s(n)}n.$$

For any actual positive block $n_0,\ldots,n_h$,

$$\frac{n_h}{n_0}=\prod_{j<h}\tau(B_{n_j})\ \le\ \tau\!\left(\prod_{j<h} B_{n_j}\right).$$

For the inequality, products of square-index operators have nonnegative coefficients, and $\tau(T_{a^2}T_{b^2})=\sigma(\gcd(a^2,b^2))/(ab)\ge1/(ab)$. But on the fixed orbit $6\to6$, the left side is 1 while

$$\tau(B_6^{2r})\ge\tau(T_4^{2r})\ge\tau(T_4^2)^r=(7/4)^r.$$

The first inequality keeps the $T_4$ choice in every factor; the second follows from the same product inequality. The common trace overcounts even on this orbit. Using independent copies of the spectrum instead gives the exact product back, with no bound. No limit uniform in $h$ was used.

## Why the descent decision does not reduce to finitely many coefficients

For every $k\ge1$ there are distinct primes $p_1,\ldots,p_k$ with the following property. For **every** $h\ge2$ and subset $S\subseteq\{1,\ldots,k\}$ there are arbitrarily large primes $q$ giving the following behavior simultaneously for $n_i=20p_iq$:

- If $i\in S$, the first $h$ steps strictly increase, with $s^2(n_i)>2n_i$.
- If $i\notin S$, then $s(n_i)>n_i$ but $s^2(n_i)<9n_i/10$.

Here $s^2$ denotes composition. Suppose a score $\sum_{j=1}^r c_j f_j(n)$ with real multiplicative $f_j$ were positive for no drop by step $h$ and negative for a drop. For $q$ outside the row primes and $2,5$, the column of scores belongs to the span of the $r$ vectors $(f_j(20p_i))_i$, because $f_j(20p_iq)=f_j(20p_i)f_j(q)$. Take $k>r$ and a nonzero vector perpendicular to the span. Choose the outcome signs to agree with this vector on its nonzero entries. The dot product is strictly positive, a contradiction. Even if zero scores are allowed on one side, orient the perpendicular vector to have an entry on the strict side. Taking real parts of complex scores at most doubles the rank bound. This includes standard Euler-product coefficients of fixed functorial lifts; products of multiplicative functions are still multiplicative. It does not cover an arbitrary algorithm given the integer $n$.

Even an infinite expansion of the form $\langle u(p),v(q)\rangle$ in a real Hilbert space with both norms bounded by $C$ cannot separate the two outcomes by a uniform margin $\delta>0$. For every choice of signs $\epsilon_i$ the corresponding column would give $k\delta\le C\|\sum_i\epsilon_i u(p_i)\|$. Squaring and averaging over the signs gives $k^2\delta^2\le C^4k$ for all $k$.

### Proof of the simultaneous choices

We state explicitly the prime input so we can later impose additional spectral conditions. Fix an integer $m_0\ge1$. Use a set of eligible primes $q$ such that for some $c>0$, for every **fixed** modulus $m$ divisible by $m_0$ and reduced class $a\equiv1\pmod{m_0}$,

$$\liminf_{X\to\infty}\frac{\#\{q\le X:\ q\text{ eligible},\ q\equiv a\pmod m\}}{X/\log X}\ \ge\ \frac{c}{\varphi(m)}.\tag{1}$$

Unconditionally take all primes, $m_0=c=1$, by the prime number theorem for arithmetic progressions.

Choose $M$ divisible by $m_0,8,37^2$ and every prime through $\max(k+1,7)$. Choose the $p_i>1000$ distinct and $1\bmod M$ by Dirichlet. Require $q>1000$ distinct from them and $1\bmod M$. Since $\sigma(20)=42$,

$$y_i=s(n_i)=L_i(q)=(22p_i+42)q+42(p_i+1),\qquad
\frac{y_i}{n_i}=\frac{11}{10}+\frac{21}{10}\left(\frac1{p_i}+\frac1q+\frac1{p_iq}\right)<\frac{111}{100}.$$

All first steps rise. Also $y_i\equiv148\pmod M$, so $v_2(y_i)=2$, $v_{37}(y_i)=1$ and no other prime of $M$ divides $y_i$.

**Force the rises.** Outside finitely many primes the $L_i$ have distinct nonzero roots: the determinant of two coefficient pairs is $-840(p_i-p_j)$. Use only primes outside these exceptions and $M$. For each $i\in S$ choose a separate squarefree product $D_i$ with $\prod_{r\mid D_i}(1+1/r)>3$, possible by divergence of the reciprocal prime sum. Force $D_i\mid y_i$ by prescribing $q$ at its primes. Every multiple $z$ of $D_i$ satisfies $s(z)>2z$ by the prime-power formula.

For each such row also take $h-2$ fresh primes $r_1,\ldots,r_{h-2}$, the first $-1\bmod D_i$ and each later one $-1\bmod r_{j-1}^2$, by Dirichlet. All primes used for the different products and chains are disjoint. Force $r_j\parallel y_i$ (exponent one) by lifting the root modulo $r_j$ to any of the lifts except the unique root modulo $r_j^2$. None of the forced primes divides another row. While the first $b\ge1$ of these primes divide the current value exactly once, their plus-ones divide its divisor sum. Subtraction preserves divisibility by $D_i$ and the first $b-1$ exact exponents. Thus $D_i$ persists at every required source from step 1 through step $h-1$, including when the chain is empty. This is the [finite supplier argument](GLOBAL.md#1-the-classical-benchmark-is-already-stronger-than-finite-survival), not an infinite chain.

**Force the drops.** Take $Y$ larger than all primes used so far and all coefficients. At every remaining prime $r\le Y$ choose a nonzero residue for $q$ avoiding all roots. Indeed $r-1>k$ and no $L_i$ is identically zero there: the gcd of its two coefficients divides 840. CRT gives one reduced class $a\bmod m$ satisfying all prescriptions. In every drop row $y_i=148t_i$ with all prime factors of $t_i$ greater than $Y$.

We still have to control those factors: roughness alone, with unbounded $q$, is insufficient. After fixing $Y$ and hence $m$, send $X\to\infty$. For $Y<r\le X^{1/3}$ prime, imposing $r\mid L_i(q)$ selects one reduced class modulo $mr$ among primes $q\equiv a\bmod m$. The Brun–Titchmarsh inequality bounds its count through $X$ by $O(X/(\varphi(m)(r-1)\log X))$, since $mr\le X^{1/2}$ eventually. Hence over all primes in the original progression the sum of the contributions $1/(r-1)$ from these factors is

$$\ll\frac{X}{\varphi(m)\log X}\sum_{r>Y}\frac1{(r-1)^2}\ll\frac{X}{Y\varphi(m)\log X}.$$

Factors above $X^{1/3}$ contribute $o(1)$ per prime $q\le X$ since $L_i(q)=O_{p_i}(X)$. As $\log(\sigma(t_i)/t_i)\le\sum_{r\mid t_i}1/(r-1)$ over prime divisors, (1) and Markov's inequality let us choose arbitrarily large eligible $q$ with $\sigma(t_i)/t_i\le201/200$ in **all** drop rows: choose $Y$ sufficiently large in terms of $k,c$ before taking the limit in $X$. For those rows

$$\frac{s(y_i)}{n_i}<\frac{111}{100}\left(\frac{266}{148}\frac{201}{200}-1\right)<\frac9{10},$$

using $\sigma(148)=266$. This proves the assertion.

## Testing joint Langlands equidistribution

Here is the **conditional input**, stated separately from the proof above. For a fixed finite tuple of normalized Satake parameters at unramified primes $q$, assume joint natural equidistribution with every finite cyclotomic quotient: the tuple $g_q$ and $q\bmod m$ are equidistributed for continuous class functions in compatible compact subgroups

$$H_m\subseteq G\times(\mathbb Z/m)^\times$$

with Haar probability and surjective projections. Here $G$ is the joint compact matrix group, $g_q$ is taken up to conjugacy, and compatibility means reduction to any divisor of $m$ gives the corresponding joint image. This is the input sought from the [joint Frobenius clauses][joint] with [natural equidistribution][natural], adjoining the Dirichlet characters. We assume just this formulation where applicable, not independence of the parameters. We inspected the [announced theorem][main], not its proof; the challenge file gives specifications. For finite Galois images the input is classical Chebotarev.

**Every pattern occurs with $g_q$ in any prescribed nonempty open set $U\subseteq G^0$ invariant under conjugation by $G$.** Here $G^0$ is the identity component. In fact take eligible primes to be those with $g_q\in U$. To verify (1), set

$$C_m=\{a:(1,a)\in H_m\}.$$

The index of $C_m$ in the unit group is at most $[G:G^0]$: the map sending $g$ to the coset of any lift $(g,a)$ is a continuous surjection onto that finite quotient. The component group is finite since $G$ is a compact Lie group. Choose $m_0$ to be a modulus attaining the maximum index. For $m_0\mid m$, compatibility puts $C_m$ inside the preimage of $C_{m_0}$, and maximality forces equality since reduction of unit groups is surjective. Thus $a\equiv1\bmod m_0$ gives $(1,a)\in H_m$.

The fiber over this $a$ has mass $1/\varphi(m)$. On the $G$ coordinate its conditional Haar law is Haar on the kernel of the coset map, a subgroup containing $G^0$. Take a nonzero continuous class function $0\le f\le1$ supported inside $U$, obtained by averaging a bump over conjugation. Its conditional integral is at least its positive Haar integral $c$ on $G$. Equidistribution applied to $f$ times the indicator of $a$ now proves (1) with $c$ independent of $m$. The row primes were chosen using $m_0$, not $U$.

In particular, even with one row fixed, both outcomes are dense in the space of $G$-conjugacy classes in that component. A continuous real class function of those normalized parameters cannot have strictly opposite signs on them. This is different from the finite-rank argument, which needs no equidistribution of Satake parameters and allows unbounded coefficients.

**Stopping point.** The exact trace identity works along a prescribed orbit. The joint trace loses the needed bound, and a finite coefficient formula for deciding descent at the original index fails even with a fixed horizon. The prime construction changes $q$ when the requested duration changes. It supplies neither a single indefinitely increasing orbit nor a proof that every nonrepeating orbit eventually drops below its own seed. A seed-dependent descent argument or a different, nonuniform use of the spectrum remains possible.

[trace]: https://arxiv.org/pdf/math/9609214#page=2
[ram]: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23632
[joint]: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L33190-L33241
[natural]: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19936-L19939
[main]: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L178-L185
