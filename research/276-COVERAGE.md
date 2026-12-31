# Eight leading digits and five more records on the orbit of 276

Write $n_0=276$ and $n_{i+1}=s(n_i)=\sigma(n_i)-n_i$. The [FactorDB export][export] used here gives **one more exact term** than the [previous snapshot](276-SUPPLIERS.md): $N=n_{2170}$. It does not give $n_{2171}$. We can nevertheless prove:

- $n_{2171}$ is the **first 217-digit term**. It starts with `11149210` and ends with `4`. The next term also has 217 digits.
- **All five terms $n_{2171},\ldots,n_{2175}$ are strict records.** Through 2174 the orbit is still $6\bmod12$; 2175 is divisible by 3 but might be odd.
- A record above $2.989\times10^{216}$ must occur before the run of increases can end. If the next departure from multiples of 6 is even, the record must exceed $3.985\times10^{216}$, and even the term right after that departure exceeds $2.283\times10^{216}$.

These are finite results. Neither the exact next divisor sum nor escape is established. No RH, distribution hypothesis or assumed number of prime factors of the residual composite is used.

[What happens after the fifth record?](276-RETURNS.md) The next export lists a 52-digit prime factor of $C$ below, leaving a 142-digit composite. A parity and inverse-image argument excludes a return at 2177 to any of indices 0–1664, but not all shorter cycles.

## The known term and the first unknown term

The two additional prime labels at index 2169 are [recorded here](certificates/coverage_276.py). Their product equals the former 134-digit residual. Applying the divisor sum gives this exact value (join the lines):

```
698070379564923272422760671097763579691639447643196449691875651807420206
954144690313067403712259154146592744310886054454716634933651155515890283
429048602904320329130039492646026792636864063489360442159214545652533706
```

Put $D=1782\cdot19\cdot107\cdot5485708464809393$, $C=N/D$ and $G=\sigma(D)=51614811517052995770240$. The [table][table] gives $C$ separately. It has 194 digits and $\gcd(C,D)=1$. Thus

$$n_{2171}=G\sigma(C)-N.$$

**Size.** With $B=2^{30}$, one finite coprimality check gives

$$\gcd\left(C,\prod_{1\le d<B,\ d\text{ odd}}d\right)=1.$$

As $C$ is odd, all its prime factors exceed $B$. There are at most 21 with multiplicity since $(B+1)^{22}>C$. Each prime contributes less than $p/(p-1)\le 1+1/B$ to $\sigma(C)/C$, so

$$1.11492106\cdot10^{216} < GC-N < n_{2171} < GC(1+1/B)^{21}-N < 1.11492110\cdot10^{216}. \tag{1}$$

The last bound is **strict**. The leading eight digits follow without rounding. Only the narrow upper bound here uses the large coprimality check; the record arguments below use the lower bound.

**Residue.** Since $C\equiv-1\pmod{24}$, it is nonsquare and each complementary divisor pair sums to zero modulo 24: every unit is its own inverse. Therefore

$$n_{2171}\equiv -N\equiv502201324147014218626614\pmod{1238755476409271898485760},$$

where the modulus is $24G$. Write $K=G/1782$. Then $n_{2171}=1782v$ with

$$v\equiv-N/1782\pmod{24K},\qquad (v,24K)=1,$$

$$v\equiv225\pmod{512},\quad v\equiv1\pmod{27},\quad v\equiv2\pmod5,\quad v\equiv8\pmod{11}.$$

In particular $v$ is nonsquare by its residue modulo 5.

## Three more forced multiples of 6

Each of the next divisions follows from multiplicativity. The factors of 3 beyond the displayed powers need **not** be known.

$$\begin{aligned}
n_{2172}&=198u,& u&=22\sigma(v)-9v,\\
n_{2173}&=18w,& w&=2\sigma(9u)-11u,\\
n_{2174}&=6z,& z&=\sigma(9w)/2-3w.
\end{aligned} \tag{2}$$

Indeed $\gcd(v,66)=1$, and $\sigma(v)$ is even, so $u\equiv3\pmod4$ and $u\equiv5\pmod{11}$. This permits the split $198u=22\cdot9u$ into coprime factors. For an odd number $m\equiv3\pmod4$, complementary pairs give $4\mid\sigma(m)$. Apply this first to $9u$, giving $w\equiv3\pmod4$, then to $9w$, giving **odd** $z$. Consequently $n_{2171},\ldots,n_{2174}$ are all $6\bmod12$ and $n_{2175}=3\sigma(3z)-6z$ is a multiple of 3.

For a proper multiple of $d$, the ratio $s(n)/n$ strictly exceeds $s(d)/d$ by the reciprocal-divisor formula. Use $d=1782,198,18,6$ successively after (1):

| Index | Lower multiplier from previous term | Strict lower bound in units of $10^{216}$ |
|---:|---:|---:|
| 2171 | $(G-D)/D$ | 1.11492106 |
| 2172 | $13/9$ | 1.61044 |
| 2173 | $15/11$ | 2.19605 |
| 2174 | $7/6$ | 2.56206 |
| 2175 | $1$ | 2.56206 |

The lower bounds use the unrounded product. Since $N$ is a record by replay, these are five further records. For the digit count at 2172, list the primes coprime to $24K$ in order. The first 95, through 541, have product greater than $10^{217}/1782>v$. Thus $v$ has at most 94 distinct prime factors. The product of $p/(p-1)$ over the first 94, through 523, is below $2.5662$ and bounds $\sigma(v)/v$. By (1) and (2), $n_{2172}<(22\cdot2.5662/9-1)n_{2171}<5.88\cdot10^{216}$.

## What the coverage bound buys after these records

Put $X=n_{2174}$. Every multiple of 6 above 6 increases. Consider the first $n_j$ after $X$ not divisible by 6. If it never occurs, this increasing integer tail crosses every height. Otherwise consider the first exit from $6\bmod12$ up to and including $n_j$.

The source of that exit must be a multiple of 18. Indeed, for $6r$ with $(r,6)=1$ the successor $6(2\sigma(r)-r)$ is still $6\bmod12$. Thus the first exit already sets a record above $7X/6>2.989\cdot10^{216}$. If this exit is odd, the source has to be $18t^2$ for odd $t$: an odd divisor sum of an odd number requires a square.

The [three-edge gain](THREE-COVERAGE.md#quantitative-gain-even-at-the-neutral-threshold) gives an explicit, though very large, deadline for crossing $2.989\cdot10^{216}$. Take $h=117\cdot10^{106}$. If there is no exit from $6\bmod12$ in the next $h$ steps from $X$, all those edges are covered, so

$$\sqrt{n_{2174+h}}\ge\sqrt{X}+h/9>(1.6+0.13)\cdot10^{108}.$$

Squaring suffices. If the exit happens sooner, its gain already suffices. This bounds the **first crossing**, not the value at the deadline after a possible drop.

**If $n_j$ is even**, it has lost 3. By the [loss bound](THREE-COVERAGE.md#the-cost-of-losing-3-is-paid-on-the-way-out), $12\mid n_{j-1}$, so the first exit from $6\bmod12$ has already happened. The two gains are on different edges:

$$n_j>\frac43\cdot\frac76 X>3.985\cdot10^{216}.$$

Even a double miss of 3 cannot erase all this gain over the last published term. If $4\mid n_j$, then $n_{j+1}>3n_j/4>7X/6$. If $2\parallel n_j$, then $\sigma(n_{j-1})\equiv2\pmod4$. The exponent of 3 in $n_{j-1}$ must be even since an odd exponent gives a factor $1+3=4$ in the divisor sum. Hence $36\mid n_{j-1}$ and the $4/3$ multiplier improves to $55/36$. In either case

$$n_{j+1}>\frac12\cdot\frac{55}{36}\cdot\frac76 X=\frac{385}{432}X>2.283\cdot10^{216}.$$

This does **not** bound an arbitrary string of later misses. On the exact prefix the [credits](THREE-COVERAGE.md#a-lower-score-that-allows-failures) give $302<P_{2170}<303$. The next four sources are multiples of 18 but not 4 and their successors are divisible by 3, so $560<P_{2174}=(7/6)^4 P_{2170}<561$. This fixed product says nothing about the limiting average.

## Can the sixth record fail?

If $n_{2176}\le n_{2175}$, the multiple of 3 at 2175 must be odd. By the formula for $n_{2175}$, this oddness is equivalent to $3z$ being a square, so $X=18t^2$ with $t$ odd. Oddness alone need not cause a drop. Even then $n_{2175}>7X/6$ and its proper divisor $n_{2175}/3$ gives $n_{2176}>7X/18>9.9635\cdot10^{215}$. Thus even a failed sixth record cannot yet take the orbit back to $N$ or earlier values.

There is a test at the **first unknown cofactor** that can rule out this square. If $3\nmid uw$, then $13=\sigma(9)$ divides both $\sigma(9u)$ and $\sigma(9w)$. Reducing (2) gives

$$u\equiv9s(v),\qquad w\equiv2u,\qquad z\equiv-3w\equiv-54s(v)\pmod{13}.$$

So $3z\equiv-2\cdot9^2 s(v)\pmod{13}$. Since $-2$ is a nonsquare modulo 13, **if $s(v)$ is a nonzero square modulo 13 and $3\nmid uw$, the sixth record follows**. For example, $v$ prime would suffice: $s(v)=1$ and $u=13v+22\equiv2\pmod3$, giving $3\mid\sigma(u)$ by pairing and then $w\equiv2\pmod3$.

The obstruction is real on a different seed. Take $v=568357\equiv1\pmod4$, $v\equiv2\pmod5$, $(v,66)=1$. The same divisibility proof applies, but $s(v)\equiv7\pmod{13}$ and the actual path is

$$1782v\to1530028962\to2671023582\to18\cdot13245^2\to5626047519\to2500465577.$$

It does **not** match the whole residue modulo $24K$ or the incoming history of 276. For 276 itself we lack $\sigma(C)$ to determine $v$, and have not excluded $3z$ square or proved the sixth record by another route.

## Reproduction

The [finite audit](certificates/coverage_276.py) reuses the [earlier prefix audit](certificates/suppliers_276.py), verifies the completed product and successor at 2169, checks the new row and credits, and calls FLINT's `is_prime` proof path on 7,166 distinct prime labels including the known part of row 2170. The residual $C$ is not among them: $2^{C-1}\not\equiv1\pmod C$. The separate `--rough` run checks all odd integers below $2^{30}$ by one product modulo $C$ in chunks, not a probable-prime assumption.

```sh
curl -fsSL 'https://factordb.com/elf.php?type=1&aq=276' -o /tmp/276.elf
uv run --isolated --no-project --with python-flint==0.9.0 python -m research.certificates.coverage_276 --export /tmp/276.elf --rough
python3 -m unittest discover -s tests -p 'test_276_coverage.py' -v
```

The downloaded export had SHA-256 `9f673cc530a187e3e7705ef36e8ac5ad2768ad9f37b2b3e74802f01e9683a7c6`; subsequent updates to the partial row need not change the value. The [offline tests](../tests/test_276_coverage.py) independently enumerate divisors from the given labels, check the rational bounds and verify the comparison paths by divisor pairs. They do not repeat the large coprimality check, FLINT proofs or whole-prefix replay.

[export]: https://factordb.com/elf.php?type=1&aq=276
[table]: https://factordb.com/sequences.php?se=1&aq=276&action=last20&fr=0&to=100
