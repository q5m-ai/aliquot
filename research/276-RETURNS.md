# How far could 276 fall after the fifth record?

**No new complete term.** In the updated [FactorDB export][export], the last exact value is still $N=n_{2170}$, with $n_0=276$. There is one more published prime factor, not enough to evaluate $n_{2171}$. Three proof attempts give the following combined conclusions for this seed:

- **None of steps 2171 through 2177 can revisit any of steps 0 through 1664.** In particular, step 2177 cannot close a cycle back to that part of the orbit, even after a drop. A return to a later term is not excluded.
- If $n_{2176}$ is even, then $n_{2176}>2N$ and $n_{2177}>N$, even if both steps decrease. If the sixth record fails, one of two explicitly defined cofactors must have very few primes occurring to odd exponent.
- On an all-even continuation, a return to the published prefix requires at least three edges missing 3 at both ends. Under the restrictions below it requires at least eight. A whole-excursion growth theorem allows repeated losses of 3, including some consecutive double misses.

The first two conclusions do **not** assume an all-even future. None proves escape. The proofs use the ordinary divisor sum $\sigma$ and $s(n)=\sigma(n)-n$; there is no analytic hypothesis.

## Inputs and indexing

Use the notation and [five-record proof](276-COVERAGE.md). Write

$$U=n_{2172}=198u,\quad W=n_{2173}=18w,\quad X=n_{2174}=6z,\quad Y=n_{2175},\quad Z=n_{2176},\quad T=n_{2177}.$$

The capital $W$ in this note denotes a **term**, not a weight. We write $p^e\parallel n$ for $\nu_p(n)=e$ at prime $p$. Through $X$ all terms are even. We know $n_{2171}=1782v$, $Y$ is divisible by 3, and

$$u=22\sigma(v)-9v,\qquad w=2\sigma(9u)-11u,\qquad z=\sigma(9w)/2-3w.$$

The previous bounds give

$$n_{2171}<1.115\cdot10^{216},\quad U<5.88\cdot10^{216},\quad Y>X>2.56206\cdot10^{216},\quad Z>L:=9.9635\cdot10^{215}>N.$$

For the upper bound we need only the first 101 primes, through 547. Their product exceeds $10^{221}$; over the first 100 the product of $p/(p-1)$ is below 12. Thus below $10^{221}$ we have $s(n)/n<11$, improved to $<8$ when $2\parallel n$ by replacing the factor 2 with $3/2$. Apply the latter successively at $U,W,X$, and the former at $Y$:

$$Y<5.88\cdot 8^3\cdot10^{216},\qquad Z<5.88\cdot8^3\cdot11\cdot10^{216}<10^{221}.$$

### What changed in the export

The old residual $C$ is $pR$, with the newly listed prime

```
4743191254009393170253819550665752020805247638343087
```

and a [142-digit composite](certificates/coverage_276.py) $R$ coprime to $p$. Since $R\equiv-1\pmod6$, complementary divisor pairing gives $6\mid\sigma(R)$. With $K=\sigma(D)/1782$ from the earlier note,

$$v=K(p+1)\sigma(R)-N/1782\equiv-N/1782\pmod{6K(p+1)}.$$

In particular $v\equiv1249\pmod{2048}$, $v\equiv1\pmod{27}$, and its residues at $5,11,17,31,557$ are $2,8,3,21,419$, respectively, **all nonsquares**. The factor 31 in the modulus comes from the new $p+1$. We still lack $\sigma(R)$.

## 1. Two consecutive changes of parity protect the next two heights

Suppose $Z$ is even. If $Y$ is even, then it is a multiple of 6, so $Z>Y>X$. Otherwise $X=18t^2$ with $t$ odd and **$Y$ must also be a square**: the divisor sum of an odd number is odd exactly for a square. Write $X=2a^2$, $Y=b^2$, with $3\mid a,b$.

For any prime $q$ at which $-2$ is a nonsquare,

$$q\mid\sigma(X)=2a^2+b^2\quad\Longrightarrow\quad q^2\mid X,\ Y. \tag{1}$$

Indeed the congruence forces $q\mid a,b$. This uses the shared-prime argument for opposite-parity amicable pairs (compare [Yi Yu, §4][yu]) on a **single edge**: no return identity $s(Y)=X$ is needed.

- If $9\parallel X$, then $13=\sigma(9)\mid\sigma(X)$. Apply (1) at 13. The divisors $18\cdot13^2$ of $X$ and $9\cdot13^2$ of $Y$ give $Y/X\ge35/26$ and $Z/Y\ge22/39$. Thus $Z/X\ge385/507$.
- Otherwise $81\mid X$ since the odd part is a square, so $162\mid X$. Also $9\mid Y$. These give $Y/X\ge67/54$ and $Z/Y\ge4/9$.

In both cases the bound comes from the fact that $s(n)/n$ increases on passing to a proper multiple. Since $T>Z/2$ at an even $Z>2$,

$$\boxed{Z\text{ even}\quad\Longrightarrow\quad Z>1.4128\cdot10^{216}>2N,\qquad T>7.064\cdot10^{215}>N.} \tag{2}$$

The key comparison is $Z/X\ge134/243$, not merely $7/18$ as for an unrestricted drop. If $Y$ is odd and $Z$ even then $Y>3.1788\cdot10^{216}$ as well.

## 2. Ruling out a return at 2177 to any index through 1664

Suppose $T=n_i$ with $0\le i\le1664$. All these targets are even. By (2), $Z$ must be odd, so **$Z=b^2$** for an odd $b$. We can split the inverse problem without knowing any factorization of $Z$.

1. **$b$ prime.** Then $T=b+1$. On the entire verified prefix the only indices with $L<(n_i-1)^2<10^{221}$ are 1137 through 1178. At all 42, $2^{n_i-2}\not\equiv1\pmod{n_i-1}$. This is a compositeness proof for every candidate, not a probable-prime test for the others.
2. **At least three prime factors of $b$ counting multiplicity.** Its least prime is at most $b^{1/3}$, so one proper divisor already gives $T\ge Z^{5/6}>L^{5/6}$. This exceeds every term through 1766.
3. **$b=p^2$ for a prime $p$.** Then $T=(p+1)(p^2+1)$ is divisible by 4. But $T>Z^{3/4}>L^{3/4}$ exceeds all terms through 1661, and the remaining candidates are $6\bmod12$.
4. **$b=pr$ for distinct primes.** The proper divisors $Z/p,Z/r$ and AM–GM give $T>2Z^{3/4}>2L^{3/4}$, excluding all indices through 1663. For the last target $n_{1664}\equiv1\pmod5$. Neither prime can be 5, since $Z/5$ already exceeds the target. For units $p,r\bmod5$ the expression

   $$(p^2+p+1)(r^2+r+1)-p^2r^2$$

   takes only the residues $0,2,3,4$. This excludes index 1664.

The height comparisons and 42 witnesses are [exact replay checks](certificates/coverage_276.py), using integer powers, not decimal approximations. A return to **1665–1766** would still require the fourth case. Both primes would be $2\bmod3$ since $3\mid T$ and $3\nmid Z$ (else $T\ge Z/3$). One must be $1\bmod4$ and the other $3\bmod4$ since $T\equiv2\pmod4$. Thus they are 5 and 11 modulo 12 in some order.

This does not exclude $T=1$: that would require $Z$ itself to be prime, **not** a prime square.

## 3. What is left of a repeat at 2176?

Neither $Y$ nor $Z$ can be an odd perfect number by the [Ochem–Rao bound][opn] $10^{1500}$. An even $Y$ increases. An even perfect $Z$ would have form $2^{k-1}(2^k-1)$ for a prime $k$ by Euclid–Euler. The bounds on $Z$ put $359<k<367$, impossible. Thus no adjacent equality occurs at these steps.

If $Z$ is odd it cannot repeat anything through $X$, all even. If even, (2) also puts it above $n_{2171}$. So a first repeat at 2176 would have to be **$Z=X,W$ or $U$**, of period 2, 3 or 4. All require $Y$ odd, $X=2a^2$, $Y=b^2$ as in §1. In every case $Z\le X$. Neither 5 nor 7 can divide $\sigma(X)$: (1) would give a common square factor, forcing

$$Z/X\ge(\tfrac{13}{6}\tfrac{57}{49}-1)(\tfrac{13}{9}\tfrac{57}{49}-1)>1$$

even using the weaker factor at 7.

- **Period 2.** Here $\sigma(X)=\sigma(Y)$. Either $81\mid\gcd(X,Y)$, or one term has exact 3-exponent two, forcing $13^2$ into both by (1). In the latter case either both contain $13^4$ or $\sigma(13^2)=3\cdot61$ forces $61^2$ into both by (1).
- **Periods 3 and 4.** Neither allows $13\mid\sigma(X)$, hence both require $81\mid X$. To see this, suppose $13\mid\sigma(X)$. We have $Z/X\ge385/507$, and $X/U>(15/11)(7/6)=35/22$, excluding $Z=U$. If $Z=W$ and $13\mid W$, then $X/W\ge4/3$, also too much. If $13\nmid W$, neither $W$ nor $Y$ can have exact 3-exponent two: since $13\mid X,Y$, either would give $13\mid W$ by the successor equation. Thus $27\mid W$ and $81\mid Y$, giving

  $$Z/W\ge\frac{11}{9}\frac{35}{26}\left(\frac{121}{81}\frac{183}{169}-1\right)>1.$$

- **Period 4 further requires** either $9\parallel Y$ and $3\mid uw$, or $729\mid Y$ and $3\nmid uw$. In fact if $9\parallel Y,U,W$ (exactly two factors of 3 in each), then $X\equiv U\equiv-Y\pmod{13}$, already excluded. If $81\mid Y$ and $27$ divides $U$ or $W$, then $X/U\ge\min\{(47/33)(7/6),(15/11)(11/9)\}=329/198$. This gives $Z/U\ge(329/198)(67/54)(40/81)>1$. Finally $81\parallel Y$ would force $121\mid Y+U$, impossible since $11\parallel U$ and $Y$ is a square.

These conditions do not exclude all three periods. The use of the odd perfect number theorem is confined to excluding fixed points, not the height or backward bounds.

## 4. A sixth-record test using only odd exponents

For an odd integer $m$, count the distinct primes occurring to **odd** exponent. If at least two occur in $v$ and at least three in $w$, then **$Z>Y$**. In fact failure requires one of the following more restrictive forms. The primes $q,r$ in the form column are coprime to $b$ and distinct when both occur.

| Case | Necessary form | Restrictions |
|---|---|---|
| V | $v=q^{4j+1} b^2$ | Composite, $q\equiv1\pmod{24}$, $q$ a nonsquare at all five primes listed above |
| W1 | $9w=q^{8j+3} b^2$ | $q\equiv3\pmod8$; some prime $\ell\equiv5\pmod8$ divides both $b$ and $q^2+1$ |
| W2 | $9w=q^{4j+1}r^{4k+1} b^2$ | $q\equiv3\pmod8$, $r\equiv1\pmod8$ |

Here $j,k\ge0$. Failure requires $Y$ odd, so $z=3t^2$ with $t$ odd, giving $\sigma(9w)=6(w+t^2)$. Put $\beta=\nu_2(\sigma(v))\ge1$. Since $v\equiv1\pmod8$ and $4\mid\sigma(9u)$, the formulas for $u,w$ give

| | $u\bmod8$ | $w\bmod8$ | $\nu_2(\sigma(9w))$ |
|---|---:|---:|---:|
| $\beta=1$ | 3 | 7 | at least 4 |
| $\beta\ge2$ | 7 | 3 | 3 |

An even exponent contributes zero to the valuation of the divisor sum. For an odd prime $q$ and odd exponent $e$, the contribution is $\nu_2(q+1)+\nu_2(e+1)-1$ by factoring the geometric sum into repeated differences of squares. Thus $\beta=1$ forces V, with the residue restrictions inherited from $v$ and the prime case excluded by the [modulo 13 test](276-COVERAGE.md#can-the-sixth-record-fail).

Otherwise $9w\equiv3\pmod8$. Exactly one odd-exponent prime is $3\bmod4$: each such prime costs at least two of the available three factors of 2. With just one odd exponent this gives W1; with two it gives W2. In W1, $(q^2+1)/2\equiv5\pmod8$ and all its prime divisors are $1\bmod4$. Some $\ell\equiv5\pmod8$ divides it, hence divides $\sigma(9w)$. At $\ell$, $q$ has order four. Since $\ell\equiv5\pmod8$, the square subgroup has order $2\bmod4$ and contains $-1$ but not $q$, so $-q$ is a nonsquare. Writing $w=qy^2$ gives $t^2+qy^2\equiv0\pmod\ell$, forcing $\ell\mid y,t$ and hence $\ell\mid b$.

**Combining the tests.** Suppose $\beta\ge2$ and $27\mid\sigma(v)$. Then failure requires $81\cdot11\mid w$. Indeed $u=9d$ with $d\equiv2\pmod3$ and $d\equiv3\pmod{11}$. Thus $w=11h$ where $h=22\sigma(d)-9d\equiv6\pmod{11}$. Pairing gives $3\mid\sigma(d)$ and hence $3\mid h$. Since $11\parallel w$, only W2 with $q=11$ is possible, forcing $\nu_3(h)$ even. If it were two, then $121=\sigma(81)\mid\sigma(9h)$, so $t^2=2\sigma(9h)-11h$ would have 11-exponent one, impossible. In particular **a squarefree $w$ would prove the sixth record in this branch**. Even without squarefreeness, if $Z$ is even this branch rules out the period-four return: $1782\mid U,W$, so by §1

$$Z/U\ge (13/9)^2(134/243)>1.$$

**A real drop with the W2 shape.** The comparison $v=266227057$ agrees with the actual class modulo 7920, **not** modulo 31. Its path from $1782v$ is

$$474416615574\to706062869226\to1156315309974\to1680615444978\to2024196947901\to899643087969.$$

Here $w=3^4\cdot11\cdot72098473$ and $X=18(59\cdot5179)^2$. It shows why sparseness cannot simply be dismissed, not that this happens on 276.

## 5. An escape criterion allowing consecutive misses

Let $A$ denote the class $6\bmod12$ and $B$ the multiples of 12. Take successive visits $x,x'$ to $A$ on an even segment above 6. Call this a loss excursion if any intervening term misses 3. For edges with neither endpoint divisible by 3 (double misses), count $c$ with $2\parallel n$ at the source and $d$ with $4\mid n$. Define two exceptional cases, with indicators $f,g$:

- $f=1$ if the first $B$-term loses 3 and has exact 3-exponent one.
- $g=1$ if the penultimate term misses 3, so the recapture returns directly to $A$.

For each loss excursion,

$$\boxed{\frac{x'}x>\frac{K_*}{2^c(4/3)^d(55/48)^f(55/36)^g},\qquad K_*=\frac76\frac{55}{48}\frac{55}{36}=\frac{21175}{10368}>2.} \tag{3}$$

**Proof.** Use the [weight](THREE-COVERAGE.md#the-cost-of-losing-3-is-paid-on-the-way-out) equal to $n$ on multiples of 3 and $3n/4$ otherwise. Every edge other than a double miss preserves or increases it. A double miss retains at least $1/2$ or $3/4$ according to its source. Three distinct edges supply extra gains:

1. The first step goes from $A$ to $B$: it cannot lose 3 and cannot return immediately. It requires $18\mid x$ and gives strictly more than $7/6$ since 18 itself has odd successor.
2. The first $B$-source either retains 3, earning $4/3$, or loses it from a multiple of 36, earning $(55/36)(3/4)=55/48$, unless $f=1$.
3. Unless $g=1$ the last source is in $B$. To land in $A$ its divisor sum must be $2\bmod4$, so its exponent of 3 is even. Thus it is a multiple of 36 and earns $55/36$.

**Either exception forces a fourth power of a prime $1\bmod3$.** For $g=1$ the last source is $2^{2a}b$, $(b,6)=1$, since an odd exponent of 2 would prevent recapture. Then $\nu_2(\sigma(b))=1$ and $\sigma(b)\equiv b\pmod3$. A divisor sum nonzero modulo 3 forces all primes $2\bmod3$ to have even exponents, hence $b\equiv1\pmod3$. For $f=1$ write $x=2\cdot3^{2a}b$, $(b,6)=1$. The exponent of 3 is even and $\nu_2(\sigma(b))=1$ since $y=s(x)\in B$. As $y$ loses 3, $3\nmid\sigma(y)$, hence $y/3\equiv1\pmod3$ by the same even-exponent argument. But $y/3\equiv\sigma(b)\pmod3$.

Thus in both cases $\nu_2(\sigma(b))=1$ and $\sigma(b)\equiv1\pmod3$. Exactly one prime occurs to odd exponent $e\equiv1\pmod4$, and it is $1\bmod3$. Either $e\equiv9\pmod{12}$, or its divisor sum is $-1\bmod3$, requiring another prime $1\bmod3$ to exponent $4\bmod6$. Either way the fourth power follows.

**A repeatable rule.** Suppose an even tail above 6 visits $A$ infinitely often. It escapes if each sufficiently late loss excursion avoids the terminal exception $g$ and has at most one double miss, or two double misses both from multiples of 4 (with $g=0$ in either case). Indeed:

- For $c=0,d\le2$, even discarding the middle gain in (3) leaves $(7/6)(55/36)(3/4)^2=385/384>1$.
- For $c=1,d=0$, entry into the single $2\parallel n$ double miss must be from a multiple of 36 losing 3: the predecessor cannot itself miss 3, and its divisor sum is $2\bmod4$. This earns $55/48$ even if the first $B$-source did not. The ratio exceeds $K_*/2>1$.

Returns without loss strictly increase as well. Increasing successive visits rule out a bounded tail; a nonrepeating positive integer orbit eventually leaves every finite interval. More generally, for infinitely many loss excursions it suffices that the liminf of the geometric mean of the denominators in (3) be at most $K_*$: on a cycle their geometric mean would be strictly greater by multiplication over a period.

**Even the all-even assumption can be relaxed.** In the preceding growth rule, allow disjoint additional blocks of three edges between visits to $A$:

$$18w\longrightarrow18t^2\longrightarrow Y\text{ odd}\longrightarrow Z\in A,\qquad 3\nmid wt,$$

where $w,t$ are odd and these are actual successors. Since $Z$ is even, §1 gives $13\mid18t^2$ and $Z/(18t^2)\ge385/507$. Since $9\parallel18w$, its divisor sum is a multiple of 13 as well. **Propagating backwards** gives $13\mid w$, so the first multiplier is at least $s(234)/234=4/3$. The entire block grows by at least $1540/1521>1$. Thus if the tail can be partitioned into these and the growing even returns, its block endpoints increase strictly and it escapes. This is a sufficient condition, not an assertion that such odd blocks occur on 276.

**Why count whole returns?** On the actual comparison

$$89514\to104472\to178668\to338212\to355292\to355348\to389718$$

the original per-edge credit product is $7/8$. Here $g=1$ really occurs ($355348=4\cdot7^4\cdot37$). Counting both the $4/3$ retention at 104472 and the $55/48$ loss at 178668 gives $(7/6)(4/3)(55/48)(3/4)^2=385/384>1$ despite the two consecutive double misses. Using only (3) without that extra retention would not suffice in this example.

**For 276.** From $X$ to any subsequent $A$-term at most $N$, on an all-even segment, the total counts satisfy $2^c(4/3)^d>(367/100)(7/6)>4$ since $X/N>367/100$ and there must be at least one loss excursion. Thus at least three double misses are necessary. If neither exception occurs, the lower bound improves to $(367/100)K_*>(4/3)^7$: when $c=0$ at least **eight** are necessary. With neither exception, if there are just three, all must have $2\parallel n$ and be consecutive. Otherwise entry into a second run supplies another $55/48$ on a distinct loss edge, pushing the bound above $2^3$. This covers reentry at indices 793–2170 since they all belong to $A$. Earlier targets are smaller than $L^{3/4}<10^{162}$ by §2. Even without a complete return, the weight can shrink by at most a factor two per double miss and not at all elsewhere. Since $X>2^{180}\cdot10^{162}$, an all-even reentry at an earlier index needs more than 180 double misses.

[Charging every run separately](LOSS-EXCURSIONS.md) gives a stronger balance test. If all recaptures are into $B$ and double misses are isolated, it excludes all-even returns from $X$ to indices 0–2170 before step 2188. Two isolated double misses in one excursion can already cause a net drop on a different seed, without either fourth-power exception.

**Stopping point.** We cannot force another return to $A$, bound the costs on indefinitely many such returns, or exclude prolonged odd stretches. Nor do the known residues eliminate all three sparse forms in §4. The missing complete value is still $n_{2171}$.

## Checks

The [updated audit](certificates/coverage_276.py) checks 2,170 transitions, the new partial product and 7,167 distinct prime labels using FLINT's proof path, and runs the prefix tests of §2. The export used here has SHA-256 `dad22f4e944e797fe67c3c1a8540b3d1b72dc542502a5089585f79d11da19d4e`. The [offline regressions](../tests/test_276_returns.py) check the finite valuation patterns, the bounds and the comparison paths independently by divisor pairs. They do not replace the full export replay, prove the cited literature or certify the general arguments.

```sh
curl -fsSL 'https://factordb.com/elf.php?type=1&aq=276' -o /tmp/276.elf
uv run --isolated --no-project --with python-flint==0.9.0 python -m research.certificates.coverage_276 --export /tmp/276.elf --rough
python3 -m unittest discover -s tests -p 'test_276_returns.py' -v
```

[export]: https://factordb.com/elf.php?type=1&aq=276
[yu]: https://doi.org/10.5281/zenodo.24773284
[opn]: https://doi.org/10.1090/S0025-5718-2012-02563-4
