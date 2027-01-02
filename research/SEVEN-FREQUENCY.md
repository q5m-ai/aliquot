# How often can an aliquot orbit afford to lose 3?

**Fixed-orbit result, not a proof of escape.** There is a three-level count modulo 7 that limits the number of costly losses of 3 between visits to $6\bmod12$. It allows **two** losses with no charge, even consecutive ones. The key is that using both levels forces the last recapture through a multiple of 28. The extra gain can come *after* the return, so we adjust the value at which the next excursion starts.

The test reads adjacent residues modulo 84. From index 636 through the proved visit at 2174 of **276**, it charges **nothing** despite 120 edges missing 3 at both ends. An all-even return from 2174 to any index before 793 would cost at least **457 units**, compared with 261 incurred in the whole prefix. These are not step counts. We have no bound yet on the rate at which the units recur on 276.

## 1. Counting the exceptions

Write $y=s(n)=\sigma(n)-n$. Use even segments above 6 and these four classes:

| | $3\mid n$ | $3\nmid n$ |
|---|---|---|
| $2\parallel n$ | $A$ | $C$ |
| $4\mid n$ | $B$ | $D$ |

A source in $A$ or $C$ negates residues modulo 3, since $\sigma(2)=3$. Thus **every $C$ source is a double miss** (both ends miss 3). Call a double miss *protected* if $28\mid n$, and *exposed* otherwise. The distinction matters: $s(28)=28$, and $s(n)/n$ strictly increases on passing to a proper multiple by summing reciprocals of divisors greater than 1.

Use the following level:

| $n\bmod7$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| $u(n)$ | 0 | 1 | 1 | 2 | 2 | 1 | 1 |

Here are all the charges. Sum them to get $Q$.

- **Leaving or staying in $A$:** zero. Let $L$ count departures $A\to B$, whether or not 3 is later lost.
- **Interior edge** (neither endpoint in $A$): put $d=1$ for an exposed double miss, zero otherwise. Charge $e=\max(0,d+u(y)-u(n))$.
- **Entering $A$ from outside:** one unit for a direct recapture $D\to A$, plus one if $7\mid n$ and $7\nmid y$ (from either $B$ or $D$).

Thus between visits to $A$, on *any* stretch of interior edges, the number $h$ of exposed double misses satisfies

$$\boxed{h\le u(\text{first term})-u(\text{last term})+E\le2+E,\qquad E=\sum e.} \tag{1}$$

This follows by summing $d\le u(n)-u(y)+e$. Starting at a multiple of 7 leaves **no** free loss. Each additional exposed loss beyond the two requires at least one more unit. There is no limit on the number of protected losses.

**What arithmetic produces a charge?** At $4\parallel n$, $7\mid\sigma(n)$, so $u(y)=u(-n)=u(n)$. At a multiple of 4, increasing the level requires $8\mid n$. At a prime-shaped $C$ source, $s(2p)=p+3$, so the charge is exactly

| $p\bmod7$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| $1+u(p+3)-u(2p)$ | 3 | 2 | 0 | 1 | 0 | 0 | 1 |

If no three consecutive terms miss 3, the successor of $2m\in C$ must be in $D$ and immediately recover 3. That successor is $1\bmod3$: its 2-exponent must be even and any prime $2\bmod3$ to odd exponent would annihilate its divisor sum modulo 3. Hence $m\equiv1\pmod3$. Also $\nu_2(\sigma(m))=1$ since $4\mid s(2m)$. Thus $m=q^{4a+1}b^2$ with $q$ prime, $q\equiv1\pmod4$, $q\nmid b$: each odd exponent supplies at least one factor of 2, and an exponent or prime $3\bmod4$ supplies at least two for such a factor. Consequently $m\equiv1\pmod{12}$. A composite exception needs a square factor. A prime exception must be **$1,13,73\bmod84$**, of respective costs 2, 1, 1. No primality test is needed to compute $Q$.

## 2. Why using both levels need not cause a drop

At visits to $A$ put

$$\Psi(x)=x\lambda^{\mathbf1_{7\mid x}},\qquad \lambda=6/5,\qquad F=\frac76\frac{55}{48}\frac12\frac{55}{36}=\frac{21175}{20736}>1.$$

For any segment between visits to $A$,

$$\boxed{\frac{\Psi(x')}{\Psi(x)}\ge F^L 2^{-Q}.} \tag{2}$$

On an unfinished excursion from $x\in A$ to a term $z$ outside $A$ before the next visit,

$$\boxed{z\ge\frac{385}{864}\,2^{-Q}\Psi(x).} \tag{3}$$

In particular these estimates do not assume isolated double misses, prime cofactors, or a bound on the length of the excursion.

### Proof

Use [the weight](THREE-COVERAGE.md#the-cost-of-losing-3-is-paid-on-the-way-out) $W(n)=n$ on multiples of 3 and $3n/4$ otherwise. It cannot decrease on an edge with at least one multiple of 3, or a protected double miss. An exposed double miss retains at least $1/2$, improved to $3/4$ from $D$.

A single $A\to A$ step strictly increases $\Psi$: if $7\mid x$ use $s(42)/42=9/7>\lambda$, otherwise use $6\mid x$, $x>6$. A departure $A\to B$ requires $18\mid x$ since exact 3-exponent one forces $4\mid\sigma(x)$. Its target is at least $(7/6)\Psi(x)$, using $s(126)/126=31/21>(7/6)\lambda$ when $7\mid x$. This explains the bonus: it is paid for on **either** next step out of a visit to $A$.

Consider just one departure and the subsequent interior edges through the last term outside $A$ under consideration. By (1), the only possibilities with more exposed losses than interior charges are $h=E+1,E+2$.

1. **In both cases there is a further factor $55/48$** over the baseline $2^{-h}$. If any exposed loss starts at $D$, the improvement $3/2$ suffices. Otherwise the first starts at $C$. It cannot have been entered from $C$ (an earlier exposed loss) or $D$ (a protected loss, starting at level zero, so the suffix from there gives $h\le E$). Thus it was entered from $B$. A $B\to C$ step requires $\nu_2(\sigma(n))=1$ and hence an even exponent of 3, so $36\mid n$ and the $W$ multiplier is at least $(55/36)(3/4)=55/48$.
2. **If $h=E+2$ the final level is zero.** Every inequality in (1) is an equality, so the level cannot decrease on an edge other than an exposed loss. From the target of the last exposed loss onwards all levels must therefore be zero. That target misses 3. While it still misses 3, $n=(4/3)W(n)$; if 3 is recaptured inside the segment, the recapturing source is a multiple of 28, so the $W$ multiplier there is at least $4/3$. Thus in either case the final ordinary value gains a further $4/3$ over the baseline in $W$. This proves (3), since $(7/6)(55/48)2^{-2}(4/3)=385/864$. For $h\le E+1$ even $(7/6)/2$ suffices.

Now append the final edge to $A$. Let $G=1$ for a direct recapture and zero otherwise, and $Z=1$ for losing 7 on this edge and zero otherwise. The usual final $W$ multiplier is at least $55/36$ from $B$ (again $36\mid n$), and 1 from $D$. These prove (2) for $h\le E+1$, since $1>(55/36)/2$ and $Q=E+G+Z$.

For $h=E+2$ the penultimate term is divisible by 7, in fact by **49** since $\nu_2(\sigma(n))=1$ precludes an odd exponent of 7. At the endpoint, $2^Z\Psi(x')/x'\ge\lambda$, even if 7 is lost. We need an extra factor of two over the one-loss calculation. There are two possibilities:

- From $B$, the interior recapture already gave $4/3$, and $36\cdot49=1764$ divides the final source. Together we get $(4/3)(163/84)\lambda>2(55/36)$, since $s(1764)/1764=163/84$.
- From $D$, the final source is a multiple of 196. The final $W$ multiplier times the endpoint bonus gives at least $(4/3)(29/28)\lambda>55/36$. This suffices because the direct return pays one unit $G=1$.

This proves (2) by multiplication. In particular, the argument for two losses uses both a forced recapture and a gain available at the *next* departure; merely counting returns with one or two losses would be false on the [known decreasing example](LOSS-EXCURSIONS.md#2-the-boundary-for-isolated-double-misses).

### Fixed-seed condition

Suppose a tail stays even above 28. For its first $H$ edges let $L_H,Q_H$ be the counts above. Then

$$\liminf_{H\to\infty}\frac{Q_H-L_H/34}{H}\le0\quad\Longrightarrow\quad n_i\to\infty. \tag{4}$$

In particular, it suffices that no edge costs a unit after some point. This permits **arbitrarily long** strings missing 3 and requires **no assumption of infinitely many returns**.

Indeed, a bounded tail would cycle. If a period visits $A$ and departs $L>0$ times, (2) forces $Q\ge L\log F/\log2>L/34$ since $F^{34}>2$ (whereas $F^{33}<2$). A period entirely in $A$ is impossible. If the period avoids $A$, zero cost would force no exposed double misses by (1) around the period. All other steps strictly increase $W$ above 28, also impossible. Thus every possible period has strictly positive mean in (4). A positive path without repeats leaves every finite interval. The cutoff matters: $28\to28$ has no cost.

## 3. Applying the count to 276

The [prefix replay](certificates/coverage_276.py) gives the first $A$ at index 793 and uninterrupted visits through the last complete term $N=n_{2170}$. So the prefix has **no completed loss excursion from $A$** on which to estimate the future rate. Of its 453 double misses, 228 are exposed and 225 protected. The total cost is 261.

From 636 to 637 the residues are $44\to28\bmod84$: an exposed loss uses the last level. Every term from 637 through 792 has $4\parallel n$ and $7\mid n$. The next 119 double misses are protected. The whole segment from 636 to 2170 has zero cost. The [proved visits](276-COVERAGE.md) through $X=n_{2174}$ extend this conclusion without requiring the missing decimal expansions.

Now $X>2.56206\cdot10^{216}$. On **any all-even continuation** returning to the indicated prefix, (2) and (3) give these necessary costs after 2174:

| Target indices | Minimum $Q$ |
|---|---:|
| 2170 | 2 |
| 793–2169 | 3 |
| 0–792 | 457 |

Indeed $X>2\Psi(N)$ and $X>4\lambda n_{2169}$, and $n_{2169}$ was the previous record. For a target before 793, end with (3) after the last completed return and discard the positive powers of $F$. The replay gives $n_i<5.24\cdot10^{78}$ in this range, whereas

$$\frac{385}{864}\,X>2^{456}\cdot5.24\cdot10^{78}.$$

There is a separate **raw count**: reaching an index before 793 would require at least **458 exposed double misses**, more than twice the 228 through 2170. Indeed the last display implies $X>2^{457}\cdot5.24\cdot10^{78}$. Only exposed losses can shrink $W$, by at most a factor two each. This count alone does not bound $Q$: one edge can cost three units, or an exposed loss can be free. Terms at most 6 cannot lead back to these targets. An odd exit takes the path outside the theorem.

**Other seeds.** The genuine return `1353042 → 1578588 → 2439972 → 3727826 → 1863916 → 1451844 → 2344410` uses one level and pays nothing. On the [two verified drops](LOSS-EXCURSIONS.md#2-the-boundary-for-isolated-double-misses), the 20% drop pays only the direct-return unit. The 10% drop pays three interior units: the two $C$ primes are $13,1\bmod84$, costing 1 and 2. It is possible for a second loss to replenish the level rather than consume it.

## 4. Two independent constraints on repeated losses

The next two arguments concern the [isolated, ordinary case](LOSS-EXCURSIONS.md#a-fixed-seed-criterion). Neither assumes that the exceptions in (1) are rare. They apply to **different factorization patterns**, not to all orbits. Here $L$ counts loss excursions, $H_L$ counts their double misses, and $a=\log(385/216)$, $b=\log(96/55)$. The target is $\liminf H_L/L\le a/b$.

### A three-bit loss on the shape of the decreasing witness

Assume each intervening $B$ in these excursions is $36q$ for a prime $q\equiv1\pmod4$, each double miss starts at $2p$ for a prime $p$, and each recapture starts at $4v$ with $v$ odd and cube-free. Every $B$ has divisor sum $2\bmod4$, so it either returns to $A$ or starts a passage

$$B=36q\to 2p\to D=4v\to B'=36q'.$$

Here letters $B,D$ also denote the terms themselves. Let $M$ count passages satisfying **either** $q\equiv225\pmod{256}$ **or** one of the following pairs:

| $\nu_2(\sigma(v))$ | $v$ |
|---:|---|
| 4 | $3\bmod8$ |
| 5 | $15\bmod16$ |
| 6 | $7\bmod32$ |

Then **$H_L\le L+M$**. In particular a cycle of this type must have $M/L>a/b-1$ over a period, by the strict [excursion inequality](LOSS-EXCURSIONS.md#1-charge-the-start-of-every-run).

**Proof.** Write $P(B)=\nu_2(127B+3492)$. From $2p=55q+91$ and $8v=55q+97$,

$$127D-3492=\frac{55}{72}(127B+3492),\qquad 127B'+3492=127\sigma(D)-(127D-3492).$$

The first expression has valuation $P(B)-3$. Unless $\nu_2(\sigma(v))=P(B)-3$, the second has valuation at most $P(B)-3$ as the sum of terms of unequal valuations.

Every passage starts with $P(B)\ge7$. To see this, $\sigma(v)\equiv v\pmod3$ and cube-freeness imply that first-power primes are $1\bmod3$, squared primes are $2\bmod3$, and there are evenly many first-power primes. If $v\equiv1\pmod4$, then $7\sigma(v)=4(v+9q')$ has valuation three. That would require exactly two first-power primes, one $1\bmod4$ and one $3\bmod4$, contradicting $v\equiv1\pmod4$. Thus $v\equiv3\pmod4$, giving $4\mid127v-873$ and proving the assertion.

For a nonfinal passage, $P(B')\ge7$. Thus either $P(B)\ge10$, the stated residue for $q$, or the valuation equality holds at depth 4, 5 or 6. Solving $2+\nu_2(127v-873)$ at those depths gives the three rows. This charges every nonfinal passage separately. In fact $k$ successive passages without equality at the first $k-1$ require $2^{3k+2}\mid127q_{\rm first}+97$ by iterating the drop.

The 10% drop attains equality: the three $B$ depths are $8,7,4$, and both recaptures have divisor-sum valuation 5. The first has $5=8-3$ and the second has no equality. Neither losing $q$ is $225\bmod256$. So $H_1=2$ with exactly one counted event, a genuine replenishment.

### A restriction on reusing the finite sharpness construction

Take one fixed starting value $x$ and suppose the [ordinary construction with isolated losses](LOSS-EXCURSIONS.md#the-sources-and-the-formal-steps) continues for $L$ consecutive excursions, each with at least one loss. **Allow reuse** of every prime across terms. We still require the factorizations in each individual source and a prime partner larger than the core primes in that source. There are $T=2L+2H_L$ sources other than the $2p$ sources. At each of those $T$ positions record just the **least core prime above 3**:

- the squared prime at an initial $18a_0^2 z$, a losing $36b_0^2 z$ or the final $36c_0^2 z$;
- the least of the seven $r_j$ at a recapture $4z\prod r_j$.

Let $f_p$ count these records and $m=\max_p f_p$. No restriction on repetition of the variable partners is needed. Then

$$\boxed{bH_L\le aL+\log x+24\sum_{p\ge5}\frac{f_p}{p-1}
\le aL+\log x+O\!\left(m\left[1+\log\log(3+T/m)\right]\right).} \tag{5}$$

Thus if $m=o(T)$, even the **limsup** of $H_L/L$ is at most $a/b$. A violation by a fixed positive margin along a subsequence requires some **fixed prime** to recur in a positive proportion of these particular core positions on a further subsequence. Repetition solely in the large prime partners cannot sustain it. This limits the frequency, but does not rule out cycles: a periodic tail necessarily reuses its primes.

**Proof.** Write $n=dr$ with $d$ its full 2,3-part. Each $d$ is even, so $s(d)/d\ge1/2$. Multiplicativity gives

$$\frac{s(n)/n}{s(d)/d}=1+\frac{\sigma(d)}{s(d)}\left(\frac{\sigma(r)}r-1\right)\le\prod_{p\mid r}\left(1+\frac3{p-1}\right).$$

For the last inequality expand the Euler-product upper bound for $\sigma(r)/r$; each nonconstant monomial gets a coefficient at least 3 on the right. A recapture has eight such primes, so its log correction is at most $24/(p-1)$ for its recorded minimum $p$. Each other recorded source has just two. Charge the $2p'$ source to its preceding losing $36b_0^2 z$: $2p'\ge(55/36)36b_0^2z$ implies $p'>b_0$, keeping the combined coefficient at most 9.

The multipliers $s(d)/d$ alone multiply to $\exp(aL-bH_L)$. The final value is at least 1, giving (5). Split the sum at $1+T/m$: the larger primes cost at most $m$ and for the rest use the reciprocal-prime bound $\sum_{p\le t}1/p\le\log\log t+O(1)$ for $t\ge3$. Since $m[1+\log\log(3+T/m)]=o(T)$ when $m=o(T)$, the claimed rate follows. For the fixed-prime assertion, if $H_L/L\ge a/b+\delta$ then $bH_L-aL\gg_\delta T$. The contribution past any fixed $Y$ is at most $24T/(Y-1)$, so some prime among a fixed finite set must account for a positive proportion.

**Even at the boundary**, if $m$ stays bounded then

$$\max_{0\le l\le L}(al-bH_l)\ge 8\log L-O_{x,m}(\log\log L),\qquad H_0=0.$$

Indeed (5) gives $T=O_{x,m}(L)$ for bounded $m$ as $L\to\infty$. At least $H_L/m$ distinct minima occur at recaptures; one corresponding term is at least $4(H_L/m)^8$. But up to any position the partial product of the $s(d)/d$ is at most twice the largest completed product, including the empty one: inside a return each full loss passage costs $55/96<1$, and before completion the largest initial gain is at most $(7/6)(55/36)<2$. The log corrections total $O_m(\log\log L)$. Comparing heights proves the claim. So the fresh-core construction cannot follow a schedule $H_l=(a/b)l+O(1)$ indefinitely from any fixed start. The obstruction does not assume Dickson's prime-tuples conjecture.

[Applying the truncated Vojta inequality to whole blocks](VOJTA-LOSS-FREQUENCY.md) gives a different restriction on the composite exceptions $2r^2p$. Under explicit size and background hypotheses their positive density would force a recurring polynomial relation. For prime sources $2p$ alone on that background, the resulting height bound is automatic.

## Checks and limit

[Residue counter](certificates/seven_frequency.py) and [offline tests](../tests/test_seven_frequency.py). A separate finite-state check keeps all even residue pairs modulo 84 except impossible changes at exact 2-exponent one. Given the forced source divisors, it relaxes the lower multipliers and verifies every edge against the resulting bounds, certifying closure for **all** lengths, not just sampled paths. The [decreasing examples](../tests/test_loss_excursions.py) have independent prime certificates and divisor enumeration. For the full prefix use the [same export](276-RETURNS.md#checks):

```sh
python3 -m unittest discover -s tests -p 'test_seven_frequency.py' -v
uv run --isolated --no-project --with python-flint==0.9.0 python -m research.certificates.coverage_276 --export /tmp/276.elf
```

**Still missing.** At $2p$ with $p\equiv73\pmod{84}$ the level stays at 1. Intervening steps with exact 2-exponent two preserve that level. [A conditional spectral bound](TENSOR-PRIME-SWITCHES.md) restricts switches between two long repeated recovery patterns at those losses. It still permits repeated charges, exact valuation cancellations and repeated use of a small core prime. We cannot establish (4) or exclude odd exits for the continuation of 276. The finite stretch without a charge contributes nothing to the limiting average.
