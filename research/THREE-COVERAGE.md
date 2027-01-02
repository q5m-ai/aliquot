# Trying to make the signal at 3 persist on one seed

**Sufficient condition for escape, not a divergent seed.** A multiple of 6 need not keep its factor of 3 permanently. If an orbit above 6 stays even and **every adjacent pair contains a multiple of 3**, it escapes at least quadratically. This allows losing 3 every other step and allows actual decreases. A second criterion below tolerates even consecutive misses. Its cumulative factor exceeds 40 on the published prefix of 276, but I cannot control the rest of that orbit.

The [previous test](SYNTHETIC-SUCCESSORS.md) gave a necessary correlation on an escape. For the reverse direction there is a trap: a large divisibility bias alone does not prevent cycling. For example, the fixed point 6 is always divisible by 3. Its far-pair test eventually vanishes because there are no distant values. Here we first force separation of the values by an arithmetic inequality, **not** by assuming nonrepetition. Then a single prime-power label suffices in the spectral test.

## The cost of losing 3 is paid on the way out

Let $y=s(n)=\sigma(n)-n$. For positive $n$ put

$$W(n)=\begin{cases}n&3\mid n,\\3n/4&3\nmid n.\end{cases}$$

Call the edge covered if $n$ is even, $n>6$ and $3\mid ny$. Then

$$W(y)\ge W(n). \tag{1}$$

Indeed, if $n=2^a u$ with $u$ odd and $a$ odd, then $3\mid 2^{a+1}-1=\sigma(2^a)$, so $y\equiv-n\pmod3$. Thus **both losing and acquiring 3 require $4\mid n$** at an even source. Also, $s(n)/n=\sum_{d\mid n,d>1}1/d$ strictly increases on passing to a proper multiple. Consequently:

- Keeping 3 gives $y/n\ge s(6)/6=1$.
- Losing 3 requires $12\mid n$, hence $y/n\ge4/3$.
- Acquiring 3 requires $4\mid n$, hence $y/n\ge3/4$.

The last two bounds cancel exactly. The step that regains 3 can decrease the ordinary value; it cannot erase the preceding gain.

### Quantitative gain even at the neutral threshold

For **every block of $h$ covered edges** starting at $n_0$,

$$\boxed{\quad n_h\ge W(n_h)\ge\left(\sqrt{W(n_0)}+\tfrac13\lfloor h/3\rfloor\right)^2.\quad} \tag{2}$$

Call a gain of at least $1/3$ in $\sqrt W$ strong. Here is why at least one in three covered steps is strong.

1. **Acquiring 3 is strong.** If $16\mid n$ then $y/n\ge15/16$, giving a gain at least $\sqrt{15}-\sqrt{12}>1/3$. Otherwise the even exponent of 2 is exactly two. Write $n=4u$, $u>1$ odd. Then $y=3u+7s(u)$, so $u$ cannot be prime: that would give $y\equiv1\pmod3$. Thus $s(u)\ge\sqrt u$ by taking the complementary divisor of a smallest prime factor. Now $W(y)\ge3u+7\sqrt u>(\sqrt{3u}+1/3)^2$.
2. **Keeping 3 is strong except possibly at $6p$ with $p>3$ prime.** At multiples of 12 or 18 the respective gains are at least $\sqrt{16}-\sqrt{12}$ and $\sqrt{21}-\sqrt{18}$, both greater than $1/3$. Otherwise $n=6u$ with $(u,6)=1$, giving $y=6u+12s(u)$. Again $s(u)\ge\sqrt u$ suffices when $u$ is composite.
3. **Weak steps cannot fill a triple.** A loss cannot be followed by another weak covered step, since the next covered step must reacquire 3. Nor can a weak loss directly follow a weak retention: $s(6p)=6(p+2)$ is not divisible by 4. This leaves three consecutive prime cases, requiring $p,p+2,p+4$ all prime above 3, impossible modulo 3.

Sum over disjoint triples and apply (1) to any remainder. This proves (2) without an assumption about returns to the starting value.

## A lower score that allows failures

For one actual orbit write $n_{i+1}=s(n_i)$ until termination. Assign the following multiplicative credits $k(n,y)$ in order, using the first applicable row. For bookkeeping, from the first term at most 6 onward use only factors $1/2$: every such input terminates or stays at 6. This does not require evaluating $s(0)$.

| Source and successor, for $n>6$ | Credit |
|---|---:|
| $n$ odd | $3/(4n)$ |
| $12\mid n$ and $3\mid y$ | $4/3$ |
| $18\mid n$ and $3\mid y$ | $7/6$ |
| $3\nmid ny$ and $4\mid n$ | $3/4$ |
| $3\nmid ny$ and $4\nmid n$ | $1/2$ |
| Otherwise | $1$ |

For even sources above 6 this reads only $n\bmod36$ and $y\bmod3$. The deliberately pessimistic odd debit needs no factorization. Before the bookkeeping cutoff,

$$\frac{W(y)}{W(n)}\ge k(n,y),\qquad P_H=\prod_{i=0}^{H-1}k(n_i,n_{i+1}).$$

For covered edges use (1) and the gains at 12 and 18. If neither endpoint is divisible by 3, use the ratio at 4 or 2. For odd sources use $W(y)\ge3/4$ and $W(n)\le n$. **Every credit below 1 is a strict underestimate** at $n>6$: the even source is a proper multiple of 4 or 2, and equality in the odd case would require $3\mid n$ and $s(n)=1$, impossible here.

**Escape criterion.** Even the boundary case suffices:

$$\boxed{\qquad\limsup_{H\to\infty}\frac{\log P_H}{H}\ge0\quad\Longrightarrow\quad n_i\to\infty.\qquad} \tag{3}$$

A positive upper limit forces unboundedness directly. To include zero, rule out every bounded tail. Reaching a value at most 6 gives a negative limiting rate. On any other cycle, the product of actual $W$ ratios is 1. If any credit is below 1, strictness makes the credit product strictly less than 1 over that cycle. Otherwise every edge is covered, impossible by (2). This proves (3) since a nonterminating, nonrepeating integer orbit eventually leaves every finite interval. The condition is sufficient, **not known to be necessary**. It does not require that the credit product itself grow without bound.

### Forcing the spectral signal, not assuming it

With **liminf** in place of limsup in the hypothesis of (3), the [far-pair test](SYNTHETIC-SUCCESSORS.md#the-remaining-spectral-estimate-involves-only-far-pairs) satisfies

$$\liminf_{H\to\infty} R_H^{\rm ar}\ \ge\ \frac{25(\log3)^2}{972}\ >\ 0.031. \tag{4}$$

The same bound holds for the unamplified zeta test $R_H$ under the explicit-formula assumptions of that note. Only this last comparison uses RH. With just (3) the same argument gives the bound along a subsequence.

Indeed, let $J$ count edges with both ends divisible by 3 and $B$ those with neither end divisible by 3. Positive log credits require a double hit, and a double miss costs at least $\log(4/3)$. Thus $\log P_H\le(J-B)\log(4/3)$. The fraction $f_H$ of successors divisible by 3 satisfies $2H f_H=H+J-B+O(1)$ by counting both ends. Hence $\liminf f_H\ge1/2$. The $q=3$ summand alone in the earlier $V_H$ is

$$\frac{(\log3)^2}{3}\left[\frac53\left(f_H-\frac13\right)\right]^2.$$

Now (3) has already established distinctness, so deleting nearby pairs costs $o(1)$ and the short-pulse comparison applies. This order of proof matters: the frequency lower bound alone does **not** imply escape.

## Trying to construct a seed at the boundary

I tried alternating $228p\to124q\to228p'$ with $p,q,p'$ primes above 31. Each step loses or reacquires 3; both credits are 1. Since $\sigma(228)=560$ and $\sigma(124)=224$, the exact equations are

$$31q=83p+140,\qquad 57p'=25q+56.$$

The return step is a real decrease for $q>10$. The following two returns are actual aliquot steps, with the terms written in factored form:

$$\begin{aligned}
228\cdot48813866209&\to124\cdot130695190177\to228\cdot57322451833\\
&\to124\cdot153476242009\to228\cdot67314141233.
\end{aligned}$$

In decimal, the path is `11129561495652 → 16206203581948 → 13069519017924 → 19031054009116 → 15347624201124`.

**Why the repeat cannot last.** The shifts $q+41$ and $p+17$ give

$$31(q+41)=83(p+17),\qquad 1767(p'+17)=2075(p+17).$$

Since $\gcd(1767,2075)=1$, $h$ such returns require $1767^h\mid p_0+17$. The example exhausts its budget after two returns. Four more actual steps reach $27364638072326\to14685690187642$, a double miss. This is a concrete instance of the [periodic prime-core obstruction](RECOVERY.md#proposition-p--periodic-fixed-core-schedules-cannot-escape), not an obstruction to changing how 3 is recovered.

**Even the simultaneous prime tests do not see this deadline if the seed moves.** For fixed $h\ge1$ put

$$\begin{aligned}
 p_i&=1767^{h-i}2075^i t-17 &&(0\le i\le h),\\
 q_i&=4731\cdot1767^{h-1-i}2075^i t-41 &&(0\le i<h).
\end{aligned}$$

These satisfy the equations identically; the example takes $h=2,t=15634$. For every prime there exists a residue of $t$ avoiding zero in **all** the forms. Use $t=0$ except at 17 and 41. At either exceptional prime all slopes are units. One family forbids just zero. The other forbids at most two residues at 17 and five at 41, since $2075/1767$ reduces to $-1$ and $-4$ respectively, with $(-4)^5\equiv1\pmod{41}$. The forms have positive slopes and distinct roots (the slopes contain neither 17 nor 41, and increase within each family). Thus **conditional on Dickson's prime-tuples conjecture only**, every fixed number of returns is realizable with arbitrarily large starts. The budget obstruction and the displayed finite example are unconditional.

## One fixed candidate: 276

On the **published** [OEIS A008892 b-file](https://oeis.org/A008892/b008892.txt), through index 2157, every term is even and above 6. The counts of the credits $4/3,7/6,1,3/4,1/2$ are respectively $282,501,921,393,60$. In particular there are 453 double misses. Using just the two residue tests gives

$$40<P_{2157}=(4/3)^{282}(7/6)^{501}(3/4)^{393}2^{-60}<41.$$

This is a **lower factor for $W$**, not a prediction of the actual size. It is tiny compared with the observed growth. It can be erased by six further factors of $1/2$. Replay with `python3 research/certificates/three_coverage.py /path/to/b008892.txt` on the [same file as the checked-in excerpt](results/lehmer-276-published-prefix.json). The [replay](certificates/three_coverage.py) pins the file digest and uses exact fractions; it does not re-prove the historical factorizations. [Local tests](../tests/test_three_coverage.py) independently check the prime partners, the steps of the example and the bounds at small inputs.

[Beyond the OEIS file](276-COVERAGE.md), replaying the FactorDB export gives $302<P_{2170}<303$. Four more credits are forced without knowing the exact next term: $560<P_{2174}<561$. The orbit must set five more records after 2170.

[Counting entire returns instead](276-RETURNS.md#5-an-escape-criterion-allowing-consecutive-misses) gives a repeatable rule allowing two consecutive double misses in certain positions, and a three-edge argument can also pay for an isolated odd term. It is not known that 276 can keep making these returns.

**Open step.** It would suffice to show for 276 that the future losses from double misses and odd inputs do not outweigh the credits at 12 and 18 by a fixed positive amount per step forever. The finite prefix cannot do this: its contribution to the average tends to zero. I have neither proved that future balance nor found a renewable construction at the neutral boundary. No escaping seed is claimed.
