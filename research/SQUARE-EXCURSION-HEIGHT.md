# A peak bound after a prime square, and a mixed class that cannot escape

The [prime-arrival argument](HIGH-CORE-PRIME-ARRIVALS.md) left an exception: a high-core prime square $p^2$ drops to $p+1$, but the largest prime might recover during the ensuing small-core steps. Compare the **whole excursion with the square**, not the largest primes at its two ends. Write $P(n)$ for the largest prime factor, $c(n)=n/P(n)$ for the core, and $\Omega(n)$ for the number of prime factors **with multiplicity**. Call $c(n)\le19$ low and $c(n)\ge20$ high. We only need these definitions for $n>1$.

**An exclusion.** An aliquot orbit which eventually satisfies, at each term, **either** $c(n)\le19$ **or** $\Omega(n)\le3$ must terminate or repeat. There is no cap on the core in the second alternative and no restriction on switching. More strongly, an escape needs infinitely many high sources $n$ with $\Omega(n)\ge4$ that either grow ($s(n)>n$) or feed directly into one of the low cores $6,12,18$.

There is also a [consequence without either restriction](#what-if-the-high-sources-stop-introducing-larger-primes): if large local prime increases at high sources are bounded on an escape, an unbounded total logarithmic gain must instead come from direct high-to-high steps with comparatively small largest primes at **both** ends. We do not exclude those steps. Neither result is a resolution or a claim of historical novelty.

## How much of a square can the low cores recover?

Put $\gamma=\log 7/\log 6<2$. There is an absolute $K$ with this property: if a large prime square $p^2$ is followed by low terms, the largest value from $p+1$ **through the first subsequent high term, inclusive**, is at most $Kp^\gamma$, provided the low cofactor primes exceed 50. In particular this entire block stays below $p^2$ for all sufficiently large $p$. On a putative escape the size proviso is automatic sufficiently late: all terms are distinct, hence tend to infinity, and a low cofactor is at least one nineteenth of the term. High terms occur infinitely often by [issue #22](https://github.com/q5m-ai/aliquot/issues/22).

Here is the peak calculation. For a low source $au$ with prime $u>50$ the step is $s(a)u+\sigma(a)$. Outside cores $6,12,18$, low sources decrease strictly, including on exit. While still low, they cannot enter those three cores: odd cores stay odd, and the other even cores $2,4,8,10,14,16$ have even successors nonzero modulo 3. (Core 1 terminates.) These are the [small-core cases already checked](HIGH-CORE-PRIME-ARRIVALS.md). Thus only a starting growing part of a low block needs estimating.

* **Core 6 into core 18.** From $6u$ the successor is $6(u+2)$. If low it has core 6 or 18, and two consecutive $6\to6$ edges would require $u,u+2,u+4$ all prime above 3. So only a bounded number of initial steps precedes core 18 or exit.
* **A consecutive stretch of returns to 18.** The [two exact return formulas](approaches/size-change-termination/REPORT.md#51-reduction-of-a-hypothetical-tail-with-cores-at-most-19) within $\{6,18\}$ are $6(v+d)=7(u+d)$ with $d=13$ (A) or $17$ (B). The intermediate prime in B must also be tested. In the modulo-5 graph of #22 the only loops are $2\xrightarrow{A}2$ and $3\xrightarrow{B}3$; the only off-loop edges are $2\to1$, $3\to4$, $4\to1$, and 1 has no exit. Thus a **finite** stretch consists of an initial run of one type and at most two further complete returns. If the initial prime is $u$ and the run length is $h$, then $6^h\mid u+d$ and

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

**Stopping point.** The peak bound and height remove square excursions as a source of uncompensated growth in this argument. They do not uniformly bound high-source local increases (see the [fixed-largest-prime example](HIGH-CORE-PRIME-ARRIVALS.md#why-this-is-not-yet-a-proof-of-catalandickson)), or rule out growth when a high successor has a smaller largest prime. For example $3162=6\cdot17\cdot31\to3750=2\cdot3\cdot5^4$ grows with both terms high and the largest prime dropping from 31 to 5. No bound on repeated gains of these types at a fixed seed, no divergent seed and no solution of the general core-20 problem follows. [Replays of actual edges and the modular orders](../tests/test_square_excursion_height.py) check finite arithmetic, not an infinite orbit or the proof by descent.
