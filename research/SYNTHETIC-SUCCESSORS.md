# Bounding the amplified test by correlations between distant successors

**Partial result, not a solution.** I tried to prove [the fixed-seed spectral estimate (2)](SYNTHETIC-ALIQUOT.md). The upper bound below has a strictly negative term. The only contribution that could offset it in the limit measures correlations between **different steps**. Neither the diagonal nor pairs close in time or in value can pay for escape. The unresolved contribution comes from the **same prime power at distant steps**. A single entry into divisibility by 3 can produce a large contribution for arbitrarily long growing blocks on changing seeds.

[Trying the reverse direction](THREE-COVERAGE.md) gives an arithmetic condition that would force escape and a large contribution at 3 on one seed, even if it repeatedly loses 3. No seed has been proved to maintain the condition.

Write $n_0=N>0$, $n_{i+1}=s(n_i)=\sigma(n_i)-n_i$, and put $x_i=s(n_i)$ for $0\le i<H$. Use natural logs. The target concerns $B_h$, an amplified norm on the nonzero zeta frequencies, with $B_h\le n_h/N$. Here we first bound the actual endpoint, without RH. The [short-pulse formula](SYNTHETIC-ALIQUOT.md#how-to-see-the-missing-frequency) then gives a test on the same zeros **without taking powers or multiplying steps together**.

## A bound with negative drift

For a modulus $d$ put $r_d=\gcd(2,d)/d$, the frequency of multiples of $d$ among the even integers. This is only a numerical reference; the path need not be even or random. Write $[3,q]=\operatorname{lcm}(3,q)$. Throughout, $q$ runs over prime powers **at least 3**, including powers of 2 from 4 on. Define

$$\begin{aligned}
 U_q(x)&=\tfrac94\mathbf1_{q\mid x}-\tfrac7{12}\mathbf1_{[3,q]\mid x}, &
 m_q&=\tfrac94 r_q-\tfrac7{12}r_{[3,q]},\\
 v_{iq}&=U_q(x_i)-m_q, &
 V_H&=\sum_{q\le H}\frac{(\log q)^2}{q}\left(\frac1H\sum_{i<H}v_{iq}\right)^2.
\end{aligned}$$

**Upper estimate.** For a fixed seed with $n_{H+1}>0$,

$$\boxed{\quad \frac1H\log\frac{N B_{H+1}}{n_1}\ \le\ \frac1H\log\frac{n_{H+1}}{n_1}\ \le\ -\frac9{1000}+\sqrt{\frac45 V_H}+O_N\!\left(\frac{\log\log H}{\log H}\right).\quad} \tag{1}$$

The measurements start with the output of the first step, so the telescoping product starts at $n_1$. The middle quantity is at least $-H^{-1}\log n_1$ by integrality. Even a very slow escape must therefore maintain a positive bias. We will remove the standing signal from periodic paths below.

### Why split at 3?

For $t=\log I(x)$ with $I(x)=\sigma(x)/x$, the log gain is $F(t)=\log(e^t-1)$. It is concave for $t>0$. Use the tangent at $I=9/5$ if $3\nmid x$, and at $I=5/2$ otherwise. Their slopes are $9/4$ and $5/3$ and their intercepts are

$$A=\log(4/5)-\tfrac94\log(9/5),\qquad C=\log(3/2)-\tfrac53\log(5/2).$$

The second tangent charges *less* for further prime factors when 3 is already present. This is why we need the joint test at $[3,q]$. Put

$$a_{p^k}=\log\frac{I(p^k)}{I(p^{k-1})}=\log\left(1+\frac{p-1}{p(p^k-1)}\right)\le p^{-k}.$$

Use $\log I(x)\le\log(3/2)+\sum_{q\mid x,\ q\ge3}a_q$, giving even the odd inputs the first factor of 2 for free. Set

$$c=A+\tfrac94\log(3/2),\qquad b_q=a_q\ (q\ne3),\qquad b_3=a_3+\tfrac35\left(C-A-\tfrac7{12}\log(3/2)\right).$$

Since $U_3(x)=\tfrac53\mathbf1_{3\mid x}$, the two tangents give, for **every** $x>1$,

$$\log\frac{s(x)}x\le c+\sum_q b_q U_q(x). \tag{2}$$

The reference mean and the squared norm needed for Cauchy–Schwarz satisfy

$$\mu=c+\sum_q b_q m_q<-\frac9{1000},\qquad K=\sum_q\frac{q b_q^2}{(\log q)^2}<\frac45. \tag{3}$$

Here are reproducible bounds. Through $L=4096$ the two upper bounds are $-101/10000$ and $66/100$ respectively, and $0<b_3<1$. Use $m_q=\tfrac53 r_q$ at powers of 3 and $\tfrac{37}{18}r_q$ otherwise. The tails are bounded by $37/(9L)$ and $1/\log L$, by comparison with integrals over **all** integers above $L$. For a rational $y\ge1$, reduce by powers of 2 to $1\le z\le2$ and use, also at $z=2$,

$$0\le\log z-2\sum_{k=0}^{11}\frac{u^{2k+1}}{2k+1}\le\frac{2u^{25}}{25(1-u^2)},\qquad u=(z-1)/(z+1).$$

[The rational check](../tests/test_synthetic_successors.py) rounds outwards and uses lower bounds in the denominators. These are bounds for the constants, not a sample of orbits.

### Why the cutoff can be the number of steps

For $i<H$, first use $s(n)/n\le\log n$ to get $\log x_i=O_N(H\log H)$ as in the [original height estimate](SYNTHETIC-ALIQUOT.md#proof-of-1). In $\log I(x_i)$ the primes through $H$ cost at most $\sum_{p\le H}1/(p-1)=O(\log\log H)$ by $\pi(t)\ll t/\log t$. Those above $H$ cost at most $\log x_i/(H\log H)=O_N(1)$, counting the possible prime divisors. Summing the resulting log gain bounds improves the height to $O_N(H\log\log H)$. Thus primes above $H$ actually cost $O_N(\log\log H/\log H)$ per step. The powers above $H$ of primes at most $H$ cost at most $2\pi(H)/H$ by geometric summation.

Average (2) at $x_0,\ldots,x_{H-1}$. The left side telescopes. Bound the omitted tail as above, add and subtract $m_q$ through $H$, and use the nonnegative tail of the reference mean. The centered sum is at most $\sqrt{K V_H}$. This proves (1). No distribution of divisors along the path has been assumed.

## The remaining spectral estimate involves only far pairs

Put $L_H=H/(\log H)^3$ for $H\ge3$. Keep ordered pairs $i,k<H$ only if **both** $|i-k|>L_H$ and $|n_i-n_k|>L_H$; call these pairs far. Define the arithmetic overlap

$$R_H^{\rm ar}=\frac1{H^2}\sum_{i,k\ \rm far}\ \sum_{q\le H}\frac{(\log q)^2}{q}v_{iq}v_{kq}.$$

For the spectral version use the [same normalized pulse $g_j$ and Fourier convention](SYNTHETIC-ALIQUOT.md#how-to-see-the-missing-frequency), with $j=\lceil4\log(2H)\rceil$. Put

$$D_i(u)=\sum_{q\le H}\frac{\log q}{\sqrt q}v_{iq}\,q^{\mathrm i u},\qquad
 R_H=\frac1{jH^2}\sum_{i,k\ \rm far}\Re\sum_\gamma |\widehat g_j(\gamma)|^2 D_i(\gamma)\overline{D_k(\gamma)}.$$

Set both tests to zero after termination. The arithmetic version needs no hypothesis about zeros. For the spectral comparison I assume [the scalar explicit formula on the critical line](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L1981-L2020), including RH. I have not independently verified the cited manuscript.

**Gap.** For either test $R$, a bounded path has $R_H=0$ eventually. On an escaping path,

$$\boxed{\qquad\liminf_{H\to\infty} R_H\ \ge\ \frac{81}{800000}\ >\ \frac1{10000}.\qquad} \tag{4}$$

Thus a subsequence with limiting upper bound $10^{-4}$ for either far-pair test suffices for [the requested estimate](SYNTHETIC-ALIQUOT.md#the-test-and-the-bound-that-would-settle-the-question). A bounded path has bounded $B_h$ and hence $H^{-3}\sum_{h\le H} B_h^2\to0$. The converse obstruction on an escape also follows from the earlier reconstruction: in fact the [linear-scale block bound](ORBIT-LINEAR-BLOCKS.md) and $B_h\sim n_h/N$ make that normalized sum tend to infinity, since for any fixed $C>0$ all but $o(H)$ indices $1\le h\le H$ satisfy $n_h>CH$.

### Proof of the gap

First include all pairs. The arithmetic result is exactly $V_H$. For a polynomial $D(u)=\sum_{q\le H}d_q q^{\mathrm i u}$ with real coefficients on these prime powers, the short-pulse calculation sharpens to

$$\frac1j\sum_\gamma |\widehat g_j(\gamma)D(\gamma)|^2=\left(1+O(1/j)\right)\sum_q d_q^2. \tag{5}$$

Indeed the diagonal before dividing by $j$ has coefficient $j+O(1)$, and the pole and off-center archimedean errors are $O(e^{-j}H^2\sum d_q^2)$ by the [explicit-formula calculation](SYNTHETIC-ALIQUOT.md#how-to-see-the-missing-frequency). The only prime-power ratios of distinct labels are **within the same prime**. At prime $p$, the absolute contribution is at most

$$2\sum_{r\ge1}\frac{\log p}{p^{r/2}}\sum_{a\ge1}|d_{p^a}d_{p^{a+r}}|
 \le \frac{2\log p}{\sqrt p-1}\sum_{a\ge1} d_{p^a}^2,$$

with missing entries zero. The coefficient is bounded independently of $p$. Applying (5) to the **average** of the $D_i$ gives $(1+O(1/\log H))V_H$ for the full spectral sum. Estimating the error separately on every pair would not give this conclusion.

Each single row has squared norm $O(\log^2 H)$ in both calculations by (5), boundedness of the $v_{iq}$, and $\sum_{q\le H}(\log q)^2/q\ll\log^2 H$ (partial summation for primes; higher powers give a convergent sum). On a nonrepeating path, each $i$ loses only $O(1+L_H)$ partners: the indices are distinct and the sources are distinct integers. By Cauchy–Schwarz, deleting all those pairs costs $O(1/\log H)$ after normalization. Therefore

$$R_H^{\rm ar}=V_H+O(1/\log H),\qquad R_H=(1+O(1/\log H))V_H+O(1/\log H).$$

Now (1) and positivity of the integer endpoint give (4). For a bounded path the value separation eventually removes every pair, even on a cycle with several different values.

## Trying to cancel the remaining same-power terms

Here the exact choice of each successor matters. Put $\Delta_d=H^{-1}\sum_{i<H}(\mathbf1_{d\mid x_i}-r_d)$. The mean of $v_{iq}$ is $\tfrac94\Delta_q-\tfrac7{12}\Delta_{[3,q]}$. For each $d$, mark exactly the indices $i$ with $d\nmid\sigma(n_i)$. At every unmarked step the residue is negated and the divisibility bit is **copied**. At a mark, a hit requires the nonzero congruence $n_i\equiv\sigma(n_i)\pmod d$. For a marked $i$, let $\ell_i$ be the distance to the next mark, or $H-i$ for the last one. Put $\ell_*$ equal to the first marked index or $H$ if none. Grouping the outputs by the last mark gives

$$H\Delta_d=\ell_*(\mathbf1_{d\mid N}-r_d)+
 \sum_{i\ \rm marked}\ell_i\big(\mathbf1_{n_i\equiv\sigma(n_i)\bmod d}-r_d\big). \tag{6}$$

So even estimating the frequency of hits **among the marks** would miss their durations. And fixed moduli alone need not justify summing in (1): if all fixed $\Delta_d\to0$ on an escape, then $V_H\to\infty$. In fact every fixed initial part of the centered sum tends to zero; the remainder must still contribute at least $9/1000-o(1)$ by (2)–(3) and integrality. Cauchy–Schwarz now uses only the tail of the convergent series $K$, as small as desired.

**A stress test of (6) on actual growing blocks.** For each $H$, choose increasing primes $q_1,\ldots,q_H>31$ with $q_1\equiv-1\pmod{36}$ and $q_{j+1}\equiv-1\pmod{q_j^2}$. Take a prime $p>q_H$ with

$$p\equiv7\pmod9,\qquad 136p+248\equiv q_j\pmod{q_j^2}\quad(1\le j\le H).$$

These choices use Dirichlet's theorem and CRT: $q_j$ divides neither 136 nor 248. Start at $N=112p$. Since $\sigma(112)=248$, the first successor is $136p+248$, divisible by 12 and exactly once by 3. This first step is a mark at 3, starting from $3\nmid N$. While the first $b\ge1$ supplying primes divide a term exactly once, its divisor sum is a multiple of 36 and of $q_j^2$ for $j<b$. Subtraction preserves the first $b-1$ exact exponents and negates the residue modulo 36. Hence there are no further marks at 3 through the block. The first step grows by more than $17/14$, and all subsequent steps through $n_{H+1}$ grow by at least $4/3$ because their sources are multiples of 12.

Here $\ell_0=H$ at 3 and every $v_{i,3}=10/9$. This one coordinate contributes $100(\log 3)^2/243$ to $V_H$. The far-pair comparison still applies: it used distinctness but **not** a bound on the seed. For example $p=57859,q_1=71$ gives $6480208\to7869072\to12754608$. This is not a counterexample to the fixed-seed estimate: the construction changes $N$ with $H$.

**Stopping point.** The explicit formula controls interference between different prime-power labels. It cannot cancel a label against itself. I have no bound forcing the duration-weighted discrepancies in (6), jointly over $q$ and $[3,q]$, below the threshold of (4) on one nonrepeating path. Nor do I have one seed sustaining them indefinitely. The [finite checks](../tests/test_synthetic_successors.py) certify the numerical inequalities in (3) and check the arithmetic of the selection and example; they do not verify the spectral formula or settle Catalan–Dickson.
