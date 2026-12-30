# Can prime distribution turn the supplier recurrence into an orbit?

**No conclusion about escape.** We tried to construct an infinite growing orbit by choosing prime partners that satisfy both the real and the local requirements of the [3-adic recovery argument][recovery]. The proposed construction below shows a problem with that approach: **one infinite sequence** can predict every next step to within a polynomial in the index, agree eventually modulo every fixed integer, and supply the specified next prime exactly once, yet underestimate the second iterate by an **unbounded factor**. These are not successive terms of an aliquot orbit.

The prime approximation result is **conditional** on the [December 11 extended Riemann hypothesis manuscript][erh] (ERH). Only the cyclotomic case is needed. We inspected the statement and the [short-interval argument][short], not a verification of the announced proof. The almost-everywhere calculation below is our application, not a claim of the manuscript. First there is an unconditional issue with trying to prove the opposite conclusion by $abc$.

## Why the direct radical comparison gives no contradiction

Write $s(n)=\sigma(n)-n$. For primes $r_i\equiv5\pmod{27}$, $x_i\equiv1\pmod9$, put

$$u_i=r_ix_i,\qquad A_i=(4r_i+7)/3,\qquad B_i=7(r_i+1)/3,\qquad F_i(z)=A_i z/r_i+B_i.$$

Then $s(12u_i)=12F_i(u_i)$, with $9\mid A_i$. If $u_{i+1}=F_i(u_i)$ held indefinitely we would have an escaping orbit, since $F_i(u_i)>(4/3)u_i$.

Try to exploit the accumulated powers of 3 in a block of **exact** steps. Clearing denominators gives

$$\left(\prod_{i=j}^{h-1}r_i\right)u_h
=\left(\prod_{i=j}^{h-1}A_i\right)u_j+
\sum_{i=j}^{h-1}B_i\left(\prod_{k=j}^{i}r_k\right)\left(\prod_{k=i+1}^{h-1}A_k\right).$$

If $r_j,\ldots,r_h$ are distinct, the left side is squarefree: $x_h$ cannot equal any supplying prime by its residue modulo 9. Group the positive summands into two sums and divide out the common gcd. The largest entry of the resulting $a+b=c$ is still squarefree. Thus $\operatorname{rad}(abc)\ge c$ **before using any theorem**. This also defeats a height-versus-joint-radical test on the ungrouped positive identity, since its primitive maximum occurs on the same side. This concerns this particular use of [the new height estimates](VOJTA-ALIQUOT.md), not all choices of variety or boundary.

## Can a shared spectral target recover the missing information?

Here is a test using the [absolute spectral height inequality][spectral] from the arithmetic tensor geometry work. **This time the suppliers may repeat.** Use a genuine block ending at $U=u_h$. For every $j<h$ write

$$F_{h-1}\circ\cdots\circ F_j(z)=\frac{P_j}{D_j}z+w_j,\qquad w_j=a_j/b_j,$$

both fractions reduced with positive denominators. All prime divisors of $D_j$ are suppliers, so $g_j=\gcd(D_j,u_j)$ divides $r_j$. Reducing $U-w_j=P_ju_j/D_j$ gives

$$|Ub_j-a_j|=P_j u_j/g_j,\qquad v_3(Ub_j-a_j)=v_3(P_j)\ge2(h-j).$$

In particular **the determinant also contains the entire partner $x_j$**. Give the target $[U:1]$ the flag at 3, or use the same target at any finite set $S$ avoiding the partners, for example 3 and all the supplying primes. Put $c_{p,j}=v_p(Ub_j-a_j)\log p$. For any real determinant-one matrix $L$, write $h_L$ for the log Euclidean length of a primitive integral row multiplied by $L$. The area of two rows is at most the product of their lengths, hence

$$h_L(U)+h_L(w_j)\ge\log|Ub_j-a_j|\ge\sum_{p\in S} c_{p,j}+\log x_j.$$

One must still account for the gains from **combining** the approximations. In the manuscript's notation, use any allowed order profile $a(z)$ with marks $w_j$ of masses $m_j=\int_{w_j\text{ marked}}a(z)\,dz/z^2$. Give the flags total weight $R=\sum m_j$, distributed on $S$. This is stable: the target differs from all marks and has half the total mass. Set $B=\int a(z)\,dz/z$, $C^0=\sum_p C_p^0(a)$ (the scalar contact term), $\mathcal A=C_P(a)+D_P(a)$ (the archimedean interaction), and $\mathcal G=\sum_p G_p$. The proposed comparison is

$$\mathcal G-\mathcal A/2\le R h_L(U)+\sum_j m_j h_L(w_j).$$

Grant just the [single-column bound][column] and [scalar comparison][scalar] from that manuscript. At a weighted prime the former gives $G_p\le C_p^0/2-w_p B/2+\sum_j m_j c_{p,j}$, with $w_p$ the flag weight. Elsewhere use the unshifted unit column bound $G_p\le C_p^0/2$. Since $C^0-RB\le\mathcal A$, we obtain

$$\mathcal G-\mathcal A/2\le\sum_jm_j\sum_{p\in S}c_{p,j}
\le R h_L(U)+\sum_j m_j h_L(w_j)-\sum_jm_j\log x_j.$$

Thus this shared-target test is already satisfied with slack at least the weighted log size of the partners, independently of the metric, spectral intervals and orders. This is a limitation of **these marks and flags**, not of the full theorem. The determinant calculation is elementary; the comparison of spectral terms is conditional on the cited inputs.

## A false prediction with the correct next supplier

For example, take $N=12\cdot113\cdot31033$ and predict $N'=12\cdot5\cdot949699$. Both sources have the required prime forms. In fact

$$s(N)=12\cdot5\cdot949663,\qquad 949663=11\cdot13\cdot29\cdot229.$$

The last factors differ by 36. The prime 5 really does occur exactly once, but $s^2(N)=137765820$ whereas $s(N')=102567660$. The following question is not about this one pair: can errors behave this way forever while passing progressively stronger tests?

### Conditional result

Let $Z_i=(4/3)^i$. There is a single polynomially bounded list of distinct suppliers $r_i$ for which **no positive integral tail** of the formal recurrence exists, even with composite partners allowed. Under ERH there are prime partners $X_i\equiv1\pmod9$ giving $U_i=r_iX_i$ and $N_i=12U_i$ such that, for all sufficiently large $i$,

1. $N_i\asymp Z_i$, $N_{i+1}/N_i\to4/3$, and $s(N_i)=12r_{i+1}Y_i$ with $Y_i$ composite and $\gcd(Y_i,6r_{i+1})=1$.
2. $Y_i\equiv X_{i+1}$ eventually modulo **each fixed integer**, and $0<|s(N_i)-N_{i+1}|\le i^K$ for some fixed $K$. In particular the relative errors are summable.
3. Nevertheless
   $$\frac{s^2(N_i)}{N_{i+2}}\sim\frac{s^2(N_i)}{s(N_{i+1})}\sim\frac74\frac{\sigma(Y_i)}{Y_i}\longrightarrow\infty.$$

Here and below $s^2$ means composition. We prove a version with two controls: choose the initial value $V_0=\theta>0$ of the **real** recurrence $V_{i+1}=F_i(V_i)$, and prescribe $0\le\delta<1/2$. Put

$$M_i=9\cdot3^{\lfloor\delta\log_3 Z_i\rfloor}\operatorname{lcm}(1,\ldots,\lfloor\log\log(i+3)\rfloor),$$

with empty lcm 1. We get $Y_i\equiv X_{i+1}\pmod{M_i}$ and

$$|U_i-V_i|+|F_i(U_i)-U_{i+1}|\le i^K\begin{cases}
Z_i^{1/2+\delta}&\text{for every fixed }\theta>0,\\
Z_i^{2\delta}&\text{for almost every }\theta\in[1,2].
\end{cases}$$

The two lines allow different choices of partners. The second at $\delta=0$ gives the polynomial error. The first allows a prescribed **integer** real starting value, but it does not assign that starting value to the local recurrences. With $\delta>0$ even the number of correct 3-adic digits grows linearly in $i$.

## The construction

**Choose the schedule once.** In the [nonrealizable schedule construction][schedule], when choosing $r_i$ additionally exclude

$$r_i\equiv-7/4,-1\pmod\ell\qquad (11\le\ell\le\log(i+3),\ \ell\text{ prime}).$$

This makes $A_i B_i$ a unit at these primes. Here are the changes needed in that sieve proof. At most four of the $\ell-1$ reduced classes are now forbidden, still at most two below 11. The product estimate in the fundamental lemma now has exponent 4 instead of 2. Take the fixed polynomial degree sufficiently large for this dimension. In the same notation the remainder weights are at most $4^{\omega(d)}$; Cauchy–Schwarz now uses $\sum_{d\le D}16^{\omega(d)}/d\ll(\log(2D))^{16}$ by the Euler product. Bombieri–Vinogradov with arbitrarily large log saving still makes the error $o(X/(\log X)^5)$. No new large-modulus exclusions arise. Thus the sieve leaves $\gg X/(\log X)^5$ before the same negligible deletions. In particular $r_i\asymp i^b$ for a fixed $b>1$, and the exclusion of divisors of the recovered $c_i$ is unchanged. By [recovery][recovery] this rules out every positive integral tail **unconditionally**.

At each prime $\ell$, the finite unit witnesses in that construction give a single infinite list $\xi_{i,\ell}\in\mathbb Z_\ell^\times$ satisfying

$$A_i\xi_{i,\ell}+B_i=r_{i+1}\xi_{i+1,\ell},\qquad \xi_{i,3}\equiv1\pmod9.$$

Indeed in the compact product of the unit groups the conditions through any fixed index are closed, nested and nonempty. These are separate witnesses for separate primes.

**Impose the actual next divisor, but make its partner abundant.** For sufficiently large $i$ form

$$L_i=\prod_{\log\log(i+3)<\ell\le\log(i+3),\ \ell\ \mathrm{prime}}\ell.$$

The primes here are eventually all at least 11 and below $r_{i+1}$. Impose on $X_i$ the local values $\xi_{i,\ell}$ modulo each prime power in $M_i r_{i+1}^2$, and impose $A_iX_i+B_i\equiv0\pmod{L_i}$. These are compatible reduced classes by the additional exclusions. The combined modulus is $q_i=M_i r_{i+1}^2 L_i\le i^B Z_i^\delta$ for fixed $B$, by Chebyshev's estimate. The class is fixed **before** choosing $\theta$.

For any prime choices in those classes, division by $r_{i+1}$ gives

$$Y_i=\frac{A_iX_i+B_i}{r_{i+1}}\equiv X_{i+1}\pmod{M_i},\qquad r_{i+1}\nmid Y_i,\qquad L_i\mid Y_i.$$

Here $M_i\mid M_{i+1}$, and the extra power of $r_{i+1}$ preserves its unit test. In fact $Y_i$ is a unit at every prime dividing $M_i$. Also $U_i$ agrees with the earlier $c_i$ modulo the 3-part of $M_i$: apply the $9$-fold divisibility of differences to the local witness $r_j\xi_{j,3}$ over the last $\lfloor3i/4\rfloor$ steps. This is **not** the full precision of the recovery formula.

Mertens' theorem gives

$$I(Y_i)=\sigma(Y_i)/Y_i\ge\prod_{\ell\mid L_i}(1+1/\ell)\sim\frac{\log\log(i+3)}{\log\log\log(i+3)}\to\infty.$$

In particular $Y_i$ is composite eventually. As soon as the real estimates hold, $U_i\sim V_i$ and $V_{i+1}/V_i\to4/3$. Hence $s(N_i)\sim N_{i+1}$, but

$$\frac{s^2(N_i)}{s(N_i)}=\frac73(1+1/r_{i+1}) I(Y_i)-1.$$

This proves the claimed divergence of the **prediction error ratio**, not of an orbit.

### Using the released prime theorem

The derivative $\partial V_i/\partial\theta=\prod_{j<i}(4/3+7/(3r_j))\asymp Z_i$ since $\sum1/r_j<\infty$. The inhomogeneous sum after division by this derivative converges because $B_j$ grows polynomially. Thus $V_i\asymp Z_i$ uniformly for $1\le\theta\le2$, and also for each fixed positive $\theta$. It suffices to find the prime $X_i$ near $x=V_i/r_i$; linearity and bounded slopes give the asserted step errors after increasing $K$.

For prescribed $\theta$, the [short-interval corollary][short] in $\mathbb Q(\zeta_{q_i})$ gives a prime in the required class within $O(\sqrt x\,q_i\log(2q_i x))$ above $x$. Indeed its degree is $\varphi(q_i)$, its log discriminant is at most $\varphi(q_i)\log q_i$, and a reduced residue is a Frobenius class. This length is $o(x)$ because $\delta<1/2$.

For the almost-everywhere statement, we give the mean square step explicitly. Write $x\asymp X$ on a fixed compact range of $x/X>0$, $1\le h\le X$, $\eta=h/X$, $q\le X$, and fix a reduced residue $a\bmod q$. For $w$ nonnegative smooth of integral one supported inside $(0,1)$ put

$$S(x)=\sum_{n\equiv a\ (q)}\Lambda(n)w((n/x-1)/\eta),$$

where $\Lambda$ is the von Mangoldt function. Under Dirichlet GRH, implied by the assumed ERH,

$$\int_{x\asymp X}\left|S(x)-\frac{\eta x}{\varphi(q)}\right|^2\frac{dx}{X}\ll h\log^2(2qX).$$

To see this, use character orthogonality and the triangle inequality in $L^2$ for the character average. For a primitive character the [smoothed explicit formula][explicit] subtracts the main term $\eta x$ for the trivial character only. The remaining zero sum is, up to sign,

$$\sqrt x\sum_\gamma x^{i\gamma}W(1/2+i\gamma),\qquad W(s)=\int_0^\infty w((v-1)/\eta)v^{s-1}\,dv.$$

As in the cited contour shift to $-1/2$, the residue at zero and new line cost $O(\log(2qX))$; replacing an induced character by the primitive one costs $O(\log(2qX))$ since only powers of primes dividing $q$ contribute in a bounded ratio interval. We have $|W(1/2+it)|\ll\eta(1+\eta|t|)^{-3}$. The standard unit interval zero count for one primitive Dirichlet character is $O(\log(2q(2+|t|)))$, by the logarithmic derivative of its completed function at $2+it$ (or pair it with its conjugate). Use a smooth majorant of the integration range in $x/X$. After squaring, integration by parts gives kernel $O(X(1+|\gamma-\gamma'|)^{-2})$. Grouping ordinates into unit intervals and summing the kernel by $2ab\le a^2+b^2$ bounds the contribution by

$$\ll X\sum_{m\in\mathbb Z}\frac{\eta^2\log^2(2q(2+|m|))}{(1+\eta|m|)^6}\ll h\log^2(2qX).$$

Proper prime powers contribute $O(h X^{-1/2}\log^2(2X))$ in $L^1(dx/X)$ even without the residue condition: each occurs over relative length $O(\eta)$ and their total weight is $O(\sqrt X\log^2(2X))$. Thus the measure in $dx/X$ with no prime in the indicated class in $(x,x+\eta x)$ is

$$\ll\left(\frac{\varphi(q)^2}{h}+\frac{\varphi(q)}{\sqrt X}\right)\log^2(2qX)$$

by the second moment and Markov's inequality. Take $X=Z_i/r_i$, $q=q_i$, $h=i^{2B+6}Z_i^{2\delta}$. Eventually $h,q\le X$. The exceptional measures are summable, and $dx/X\asymp d\theta$. Borel–Cantelli gives primes at **all sufficiently late indices for the same real parameter**. No independence of the events or simultaneous prime-tuples conjecture is used.

## The precise threshold we could not reach

With the local matching above, the defect $F_i(U_i)-U_{i+1}$ belongs to $r_{i+1}M_i\mathbb Z$. A bound **strictly below** $r_{i+1}M_i$ in absolute value at every late step would force equality and give a genuine tail. Our deliberately obstructed schedule cannot do this. Even without forcing $L_i$, the real parameter for eventual equality with $U_i-V_i=o(Z_i)$ would be exceptional: from that point the difference evolves by the homogeneous slope product, so it must already be zero. Inverting the rational affine maps makes $\theta$ rational, and recovery permits at most one such parameter for any given schedule.

The missing argument has to find that exact match for **one** schedule or exclude it for **all** schedules. Neither strong prime distribution in the specified progressions nor the direct radical comparison decides it. Even excluding this whole family would not exclude other ways of regenerating old record gains.

[A direct attempt to force equality](EXACT-SUPPLIER-EQUALITY.md) finds another incompatibility even after removing the two deliberate obstructions: matching all-time local units requires each actual partner prime to divide infinitely many later slopes, contrary to the small-prime sieve exclusions. This extra matching is not required of an arbitrary actual orbit.

[Finite arithmetic checks](../tests/test_twelve_supplier_renewal.py) cover the displayed pair and block identity only. This argument is unformalized and for review.

[recovery]: TWELVE-SUPPLIER-RENEWAL.md
[spectral]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L675-L855
[column]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L1516-L1557
[scalar]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L1597-L1615
[schedule]: TWELVE-SUPPLIER-RENEWAL.md#one-schedule-that-passes-every-finite-local-test-but-cannot-lift
[erh]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex#L104-L117
[short]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex#L11479-L11523
[explicit]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex#L11525-L11594
