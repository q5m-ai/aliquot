# A peak bound after a prime square, and a mixed class that cannot escape

The [prime-arrival argument](HIGH-CORE-PRIME-ARRIVALS.md) left an exception: a high-core prime square $p^2$ drops to $p+1$, but the largest prime might recover during the ensuing small-core steps. Compare the **whole excursion with the square**, not the largest primes at its two ends. Write $P(n)$ for the largest prime factor, $c(n)=n/P(n)$ for the core, and $\Omega(n)$ for the number of prime factors **with multiplicity**. Call $c(n)\le19$ low and $c(n)\ge20$ high. We only need these definitions for $n>1$.

**An exclusion.** An aliquot orbit which eventually satisfies, at each term, **either** $c(n)\le19$ **or** $\Omega(n)\le3$ must terminate or repeat. There is no cap on the core in the second alternative and no restriction on switching. More strongly, an escape needs infinitely many high sources $n$ with $\Omega(n)\ge4$ that either grow ($s(n)>n$) or feed directly into one of the low cores $6,12,18$.

There is also a [consequence without either restriction](#what-if-the-high-sources-stop-introducing-larger-primes). Suppose that, on an escaping orbit, the target prime is bounded on high-source steps where the largest prime increases. Then **the same orbit** must accumulate divergent total logarithmic gain on two eventually disjoint sets of steps: one with relatively small largest primes, the other with a large prime entering from outside the source. A [range of intermediate prime sizes](#gains-across-a-range-of-prime-sizes) is required as well. The [consecutive-block theorem](PRIME-REPLACEMENT-BLOCKS.md) forces arbitrarily long even high-core stretches on this orbit: the largest prime drops at every step while the value gains a fixed power over the whole block. This does not exclude escape or settle the conjecture; no historical novelty is claimed.

[One step before the square](PRIME-SQUARE-PREDECESSORS.md), an even predecessor of $p^2$ forces $p>5P(n)$; an actual odd predecessor instead lowers the largest prime. A separate construction of arbitrarily large prime recovery at the exit of a **finite** window assumes Schinzel's Hypothesis H. None of these assertions replaces the term-size estimate below.

## How much of a square can the low cores recover?

Put $\gamma=\log 7/\log 6<2$. There is an absolute $K$ with this property: if a large prime square $p^2$ is followed by low terms, the largest value from $p+1$ **through the first subsequent high term, inclusive**, is at most $Kp^\gamma$, provided the low cofactor primes exceed 50. In particular this entire block stays below $p^2$ for all sufficiently large $p$. On a putative escape the size proviso is automatic sufficiently late: all terms are distinct, hence tend to infinity, and a low cofactor is at least one nineteenth of the term. High terms occur infinitely often by the [core-19 theorem](approaches/size-change-termination/REPORT.md#the-core-19-theorem).

Here is the peak calculation. For a low source $au$ with prime $u>50$ the step is $s(a)u+\sigma(a)$. Outside cores $6,12,18$, low sources decrease strictly, including on exit. While still low, they cannot enter those three cores: odd cores stay odd, and the other even cores $2,4,8,10,14,16$ have even successors nonzero modulo 3. (Core 1 terminates.) These are the [small-core cases already checked](HIGH-CORE-PRIME-ARRIVALS.md). Thus only a starting growing part of a low block needs estimating.

* **Core 6 into core 18.** From $6u$ the successor is $6(u+2)$. If low it has core 6 or 18, and two consecutive $6\to6$ edges would require $u,u+2,u+4$ all prime above 3. So only a bounded number of initial steps precedes core 18 or exit.
* **A consecutive stretch of returns to 18.** The [two exact return formulas](approaches/size-change-termination/REPORT.md#51-reduction-of-a-hypothetical-tail-with-cores-at-most-19) within $\{6,18\}$ are $6(v+d)=7(u+d)$ with $d=13$ (A) or $17$ (B). The intermediate prime in B must also be tested. In the [modulo-5 graph](approaches/size-change-termination/REPORT.md#the-core-19-theorem) the only loops are $2\xrightarrow{A}2$ and $3\xrightarrow{B}3$; the only off-loop edges are $2\to1$, $3\to4$, $4\to1$, and 1 has no exit. Thus a **finite** stretch consists of an initial run of one type and at most two further complete returns. If the initial prime is $u$ and the run length is $h$, then $6^h\mid u+d$ and

  $$v+d=(7/6)^h(u+d)\le(u+d)^\gamma.$$

  Every intermediate core-6 term is a fixed affine function of its preceding cofactor. The at most two extra returns, and an unfinished return on exit, add only a constant factor to this bound. A low exit from this subsystem can only be to 12: $s(18u)=21u+39$ is divisible by 6, and a $6\to6$ step after $18\to6$ is impossible by the intermediate prime's residue modulo 3.
* **A second long run cannot start at core 12.** A $12v\to12v'$ self-return satisfies $v'+7=(4/3)(v+7)$; the only other low target is 4 since $s(12v)=4(4v+7)$ has exact 2-adic valuation two. If the entry was $18u\to12v$, then $4(v+7)=7u+41$. In particular $v+7\not\equiv0\pmod{41}$. The ratio $4/3$ has order 40 modulo 41 (its powers 20 and 8 are $-1$ and 18). Forty consecutive primes at core 12 would therefore give a zero cofactor: the 40 successive residues of $v_i+7$ include 7. There are at most **38 self-returns**, plus the exit step. If the square entered 12 directly, then $p=12(v+7)-85$ implies $v+7\not\equiv0\pmod5$. Here $4/3$ has order four, giving at most **two self-returns**, plus the exit.

This covers every entry from a square. The initial low value is $p+1$; all bounded pieces above have fixed affine coefficients, and subsequent deficient steps only decrease the value. This gives one absolute $K$, independent of the square and of the number of deficient steps. It is **not** a claim that the largest prime must decrease over the block, nor does the modulus-41 argument constrain an arbitrary entry into 12.

## Why arbitrary mixing with three-factor terms is impossible

All high $n$ with $\Omega(n)\le3$ are deficient. For odd $n$ on at most two distinct primes, $\sigma(n)/n<(3/2)(5/4)<2$. For three distinct odd primes with $\Omega(n)=3$, the bound is $(4/3)(6/5)(8/7)<2$. An even high source with $\Omega(n)\le3$ must be $2rt$ with primes $11\le r\le t$: any extra factor of 2 or smaller $r$ would give core below 20. Its abundancy is at most $(3/2)(1+1/r)(1+1/t)\le(3/2)(12/11)^2<2$, also when $r=t$. Moreover $s(2rt)\equiv-2rt\not\equiv0\pmod3$, since $rt$ is odd, so it cannot feed $6,12,18$. An odd source with an even successor is a square, since its divisor sum is odd. With $\Omega(n)\le3$ this means a **prime square**.

Suppose the stronger condition in the opening were false on an escape. Start at any sufficiently late high term. Its step decreases: a strict increase would require $\Omega(n)\le3$ by supposition, which we just ruled out; equality would cycle. If it enters a deficient low core the decrease continues through the next high term. If it enters $6,12,18$, the supposition again gives $\Omega(n)\le3$, so the source was a prime square. By the peak bound the next high term is strictly **below that square**, even if some intervening steps grew. Thus the successive high values would form an infinite strictly decreasing sequence of positive integers. This proves the exclusion. No S-unit theorem or statistical assumption is needed here.

## What if the high sources stop introducing larger primes?

Let $\theta=\gamma/2=0.543016\ldots$. There is an absolute $C$ such that every escaping orbit satisfies at least one alternative:

1. $P(s(n))$ is unbounded on high-source steps with $P(s(n))>P(n)$; or
2. on direct high-to-high steps $n\to m$ with
   $$m>n,\qquad P(m)\le P(n)\le C m^\theta,$$
   the sum of $\log(m/n)$ **diverges**. In particular both primes are at most $C(n\log n)^\theta$ on these steps, since $s(n)/n=\sum_{d\mid n,\,d>1}1/d\le\log n$.

For the proof assume the first alternative fails with bound $B$. Eventually every high-source step has $q=P(m)\le p=P(n)$: an increase with $q\le B$ makes *both* endpoints supported on primes at most $B$, and [Proposition K](GLOBAL.md#proposition-k--finitely-many-adjacent-pairs-with-fixed-prime-support) allows only finitely many such distinct sources. For a high-to-low entry $n\to bq$ with $q\le p$, recall the [entry classification](HIGH-CORE-PRIME-ARRIVALS.md): if $b\in\{6,12,18\}$ then $n=p^2$ on this tail. Otherwise the deficient low block ends at a high $z\le 19p<n$, with $P(z)\le19p/20<p$.

At the high terms only, use the height

$$H(n)=\max\{\lambda P(n),\ n^\theta\},\qquad 0<\lambda<\min(1,20/K).$$

For an excursion from $p^2$ the returning high term $z$ satisfies $z<p^2$, and $\lambda P(z)\le\lambda z/20<p^\gamma=(p^2)^\theta$. So $H(z)<H(p^2)$: the prime-square exception costs height even if it restores a larger prime. Deficient low excursions decrease both components. On a direct high-to-high edge the prime component cannot increase. Hence a strict height gain requires $m>n$ and $\lambda p<m^\theta$, and $H(m)/H(n)\le(m/n)^\theta$ on each such gain. Take $C=1/\lambda$. Telescoping along successive high terms and discarding the losses shows that the sum in alternative 2 cannot be finite: $H(n)\ge n^\theta\to\infty$. This is a restriction on **one orbit**, not a density estimate over integers.

### Gains across a range of prime sizes

The following refinement is due to [omr-oai's comment on PR #23](https://github.com/q5m-ai/aliquot/pull/23#issuecomment-7321600846). Keep the same escaping orbit and assume the first alternative fails. Fix $D>\max(1,K)$, where $K$ is the square-excursion constant. Each row below describes **even-to-even, direct high-to-high** steps $n\to m=s(n)>n$ with $p=P(n)$, $q=P(m)$ and $q\nmid n$. In **each** row the sum of $\log(m/n)$ diverges on that orbit.

| Prime size | Required range |
| --- | --- |
| Large-prime end | $D^{-1/\gamma}n^{1/\gamma}<q<p$ |
| Each fixed $1<u\le 2/\gamma$, with $v=\gamma u$ | $n^{1/v}<q<p<Dm^{1/u}$ |

At $u=2/\gamma$ the second row gives $\sqrt n<q<p<Dm^{\gamma/2}$, sharpening the small-prime bound above. The first row instead has $1/\gamma=\log_7 6=0.920782\ldots$. Those **two endpoints** are eventually disjoint: $m\le n\log n$ and $\gamma/2<1/\gamma$ (indeed $7^3<6^4$ gives $\gamma<4/3$). The statement for intermediate $u$ is for each fixed parameter, not that a single step satisfies all the bands. Here an entering prime need only be absent from $n$, not from every earlier term.

**Proof.** Include the large-prime end by taking $u=1$. Put $v=\gamma u$, and set $\kappa=1$ for $u>1$ but $\kappa=D$ for $u=1$. Use an upper bound $U(r)=\kappa r^v$ and a lower bound $L(r)=(r/D)^u$ to define a height at high visits:

$$
J(n)=\begin{cases}
U(p) & n\text{ odd},\\
\min\{U(p),\max(n,L(p))\} & n\text{ even}.
\end{cases}
$$

Eventually $q\le p$ at every high source, as above. In fact $p\to\infty$ along the high visits: visits with $p$ below any fixed bound would also bound $q$ and so give only finitely many distinct sources by Proposition K. Since also $n\to\infty$, we have $J(n)\to\infty$ there.

* **Square excursion.** If $p^2\to p+1$ enters core 6, 12 or 18, the next high term $z$ is even. Every late low source $ar$ has even divisor sum $\sigma(a)(r+1)$, so parity is preserved up to and including the exit. The peak bound gives $z\le Kp^\gamma<U(p)$ eventually. For $u>1$ this uses $v>\gamma$; for $u=1$ it is precisely why we chose $\kappa=D>K$. Also $L(P(z))\le(K/(20D))^u p^v<U(p)$. Thus $J(z)<J(p^2)$ even if the largest prime has recovered.
* **Other low excursions and parity changes.** A deficient excursion lowers both the value and the largest prime at the next high visit. For even endpoints the even height is nondecreasing in each of those inputs, so cannot gain. An odd source is already at $U(p)$, and the endpoint height is at most the cap for its largest prime. If an even high source leads to an odd high endpoint, directly or through low terms, its **first** step must change parity. Its divisor sum is then odd, so its odd part is a square. For large $p$ this gives $n\ge p^2\ge U(p)$: either $v\le2$ and $\kappa=1$, or $v=\gamma<2$ and $\kappa=D$ is fixed. This source too is at its cap. Hence a strict gain is possible only on a direct even-to-even edge.
* **A direct gain.** If $J(m)>J(n)$, then $J(n)<J(m)\le U(q)\le U(p)$, so the minimum at the source did not cut off $\max(n,L(p))$. At the target, $L(q)\le L(p)\le J(n)<J(m)$, hence $J(m)\le m$. In particular $m>n$, $n<U(q)$, $p<Dm^{1/u}$, and $J(m)/J(n)\le m/n$. Telescoping $\log J$ between high visits and dropping the losses now forces divergent total $\log(m/n)$ on these gains. At $u=1$ the upper bound $p<Dm$ is automatic.

Finally $n<q^2$ on all sufficiently late gains: if $u>1$ then $n<q^v\le q^2$, including the endpoint $v=2$; for $u=1$, $n<Dq^\gamma$ forces $q\to\infty$ and $Dq^\gamma<q^2$ eventually. If $q<p$ divided $n$, then $pq\mid n$ would contradict this inequality. If $q=p$, write $n=ap$ with $a<p$; $p\mid s(n)$ implies $p\mid\sigma(a)$ by multiplicativity. Some prime power $r^e\parallel a$ satisfies $p\mid\sigma(r^e)<2r^e\le2a<2p$. Hence $r^e>p/2$, forcing $a=r^e$ and $\sigma(a)=p$. But then $m=p(s(a)+1)\le pa=n$ since a prime power is deficient. Thus $q<p$ and $q\nmid n$ on the gains being counted. ∎

**Stopping point.** The heights rule out square excursions as a source of uncompensated growth in this argument. They do not bound high-source local prime increases (see the [fixed-largest-prime example](HIGH-CORE-PRIME-ARRIVALS.md#why-this-is-not-yet-a-proof-of-catalandickson)), or forbid the gains required in their absence. For instance $1272=24\cdot53\to1968=48\cdot41$ grows with a smaller but newly entering largest prime; $3162\to3750$ grows while the largest prime drops from 31 to 5. The [fixed-window argument](PRIME-REPLACEMENT-BLOCKS.md#the-window-from-two-thirds-to-three-quarters) isolates what must supply the net gain on one such block: the product of the changing core multipliers, not the small corrections from the primes. No bound on that product is known here for **one fixed seed**. [Exact replays](../tests/test_square_excursion_height.py) check the example edges, parity cases and modular orders, not an infinite orbit.
