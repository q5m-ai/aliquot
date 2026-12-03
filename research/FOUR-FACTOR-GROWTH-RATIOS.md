# How sharply must the growth ratio turn upward?

**Theorem (Omar Ismail, [omr-oai's follow-up to #26][ratio], developed with
Codex).** Let $n_{i+1}=s(n_i)=\sigma(n_i)-n_i$ be one escaping ordinary
aliquot orbit. Assume that eventually $\Omega(n_i)\le4$ whenever
$n_i/P(n_i)\ge20$, where $P$ is the largest prime factor and $\Omega$ counts
with multiplicity. Write $R_i=n_{i+1}/n_i$. Either

* $\limsup_i(R_{i+1}-R_i)>0$, or
* $R_i\to1$ and, for **each fixed** $0<\epsilon<1$ and $0<\delta<1/1000$,
  infinitely many indices satisfy

  $$R_{i+1}-R_i>(1-\epsilon)(R_i-1)^2+n_i^{-1+\delta}. \tag{1}$$

In both cases the ratios also strictly **decrease** infinitely often, and
$n_i n_{i+2}-n_{i+1}^2>n_i^{1+\delta}$ infinitely often for each such $\delta$.
This is a necessary condition, not a proof against escape. It concerns
**relative** growth: on $4218\to4902\to5658$ the additive steps grow from
684 to 756, yet $5658/4902<4902/4218$.

The proof uses the [three-edge obstruction and within-term separation][jumps]
at `53c24380e0135b1cf10a1f75190ac265745acff1`. Below we prove the precise
special case needed from [omr-oai's first acceleration comment on #37][accel]:
an eventual $n_i^{1/1000}$ upper bound on second differences is impossible
on a whole tail of six times two distinct primes. We do not assume the general small-perfect-divisor
exclusion or the other proposed results of #37.

[ratio]: https://github.com/q5m-ai/aliquot/issues/26#issuecomment-7364794314
[accel]: https://github.com/q5m-ai/aliquot/issues/37#issuecomment-7357385032
[jumps]: https://github.com/q5m-ai/aliquot/blob/53c24380e0135b1cf10a1f75190ac265745acff1/research/HIGH-CORE-PRIME-JUMPS.md

## 1. When the ratios have no fixed-size upward turns

Assume the first alternative fails. The ratios are bounded: even at low
cores $n_i$ has at most five prime factors eventually, so $I(n_i)=\sigma(n_i)/n_i$
is bounded by $(3/2)^5$. The positive parts of the ratio increments tend to
zero. Every value strictly between the liminf and limsup would be a limit
point, by taking arbitrarily late upward crossings with vanishing overshoot.
But the limit set is countable. On any subsequence converging to a limit,
pass to high or low terms. At high terms, take a fixed number of ordered
prime factors and extract so each is constant or tends to infinity. At
least one tends to infinity since escape implies $n_i\to\infty$. The
constant factors give a product $d$ with $\Omega(d)\le3$; the remaining
factors are eventually coprime to $d$ and have abundancy tending to 1,
even with repetitions. At low terms fix the core $d\le19$ and the remaining
prime tends to infinity. Thus every ratio limit is $I(d)-1$. The interval
of limits is a singleton: $R_i\to C-1$, with $C\ge2$ to avoid eventual
strict descent.

For these $d$, the full list with $I(d)\ge2$ is

| $d$ | 6 or 28 | 12 | 18 | 20 | 70 | $6r$, prime $r\ge5$ |
|---|---|---|---|---|---|---|
| $I(d)$ | $2$ | $7/3$ | $13/6$ | $21/10$ | $72/35$ | $2+2/r$ |

This is just the core enumeration in [§1 of the jump note][jumps] for
$d\ge20$, and direct divisor sums for $d\le19$; no jump hypothesis is used.
For $C>2$ there is only one $d$: in $C=2+2/t$ the first four nonperfect
fixed-core choices give $t=6,12,20,35$, not primes. In each case with $C>2$,
$\Omega(d)=3$. Eventually $n_i=dp_i$ with $p_i$ a large prime, since a
subsequence of exceptions would admit the same extraction, with room for
only one remaining factor at high terms (and only one by definition at low
terms). Multiplicativity gives $p_{i+1}=(C-1)p_i+C$. Write $C-1=a/b$ in
lowest terms, $1<a/b<2$, so $b>1$. The positive integers
$U_i=(a-b)p_i+a+b$ satisfy $bU_{i+1}=aU_i$. An infinite tail would force
every power of $b$ to divide one fixed $U_i$.

Hence $C=2$. The same extraction shows that eventually every term is $6m$
with $\Omega(m)\le2$ or $28m$ with $m$ prime, and the least prime of $m$
tends to infinity: for each fixed cutoff, a subsequence failing both forms
with cofactors above that cutoff would contradict the list. For either
perfect $d=6,28$, coprimality gives $s(dm)=d(m+2s(m))$. The divisor $d$
therefore persists; the forms cannot switch since eventually the cofactors
are coprime to 42. Core 28 would give three primes $m,m+2,m+4$ above 3.
We are left with a whole tail satisfying

$$n=6m,\qquad m'=m+2s(m),\qquad R=1+2h,\qquad h=s(m)/m\to0,$$

where a prime on a variable denotes its value one step later. In particular
$R>1$ here. This already proves the assertion about decreases: otherwise
$R_i$ is eventually nondecreasing and bounded, so it converges and the
first alternative fails. It cannot increase to 1 from above.

## 2. Controlling very unequal primes

Suppose (1) holds only finitely often for some fixed $\epsilon,\delta$.
At a prime $m$, $h=1/m$ and $m'=m+2$. A composite successor would have
$h'\ge1/\sqrt{m'}$, giving a rise $2(h'-h)\gg m^{-1/2}$ while the right
side of (1) is $o(m^{-1/2})$. An all-prime continuation is impossible modulo
3. Thus no prime occurs late. At $m=r^2$, $h=(r+1)/r^2$ and $m'=(r+1)^2+1$
is not a square. Its two distinct primes give $h'\ge2/\sqrt{m'}$, again a
rise $\gg m^{-1/2}$ instead of $O(m^{-1+\delta})$. Hence the entire tail
has $m=rp$ for primes $3<r<p$.

Set $A=p/r=m/r^2$. Now $h=1/r+(r+1)/m$. If $r'<r$, subtraction gives

$$h'-h=(r-r')\left(\frac1{rr'}-\frac1{m'}\right)-\frac{2(r+1)h}{m'}.$$

Here $r-r'\ge2$, $m'>Ar^2$ and $rh\le1+2/A$. Consequently
$r^2(R'-R)\ge4-20/A$ (use $(r+1)h\le4$), whereas
$r^2(R-1)^2\le4(1+2/A)^2$. Choose $B$ so large in terms of $\epsilon$ that
$4-20/B>4(1-\epsilon)(1+2/B)^2+1/(6B)$. At every late source with

$$A\ge B n^\delta \tag{2}$$

we have $r^2 n^{-1+\delta}=n^\delta/(6A)\le1/(6B)$. A drop of $r$ would
force (1), so $r'\ge r$. This is a one-sided constraint only on these sources.

While $r$ stays fixed, $r(p'+r+1)=(r+2)(p+r+1)$. Since $r$ is coprime to $r+2$,
$L$ unchanged edges require $r^L\mid p+r+1$ at entry. In a nondecreasing run through
endpoint $M=m_T$, each prime $r$ can serve at most $1+\log(3M)/\log r$
**sources**, including the last edge which may change it. Each contributes
$\log(m'/m)\le 2h\le6/r$.

* An infinite tail of (2) from any late $j$ would give
  $\log(M/m_j)\le12\log(3M)\sum_{r\ge r_j,\ r\text{ prime}}1/(r\log r)$.
  The sum converges by the Chebyshev bound $\pi(x)\ll x/\log x$ (sum over
  dyadic ranges). Since $r_j\to\infty$, take $j$ making the coefficient of
  $\log(3M)$ less than $1/2$, then let $M\to\infty$: impossible.
* Discard any initial incomplete interval. Write $a=(1-\delta)/2$ and
  $D=(B6^\delta)^{-1/2}$, so (2) means $r\le Dm^a$. At entry $(m_0,r_0)$
  to a maximal interval of (2) we have $r_0\asymp m_0^a$. For the lower
  bound, the preceding $r>Dm^a$ gives $h=O(m^{-a})$; failure of (1) gives
  $h'\le h+2h^2+O(m^{-2a})$ and $m_0=m'\sim m$. Hence $1/r_0\le h'=O(m_0^{-a})$.
  Until the first step reaching $2m_0$, all interval sources have
  $r\in[r_0,D(2m_0)^a]=[r_0,O(r_0)]$ in nondecreasing order. Each such
  prime can serve only $O(1)$ sources, since its entry has $p+r+1\le6m_0$
  and $\log m_0/\log r_0=O(1)$. Their entire logarithmic gain, including
  the putative crossing step, is $O(\pi(C_0 r_0)/r_0)=O(1/\log r_0)$ for fixed $C_0$,
  less than $\log 2$. Thus no sufficiently late interval doubles $m$.

Throughout these intervals $r\ge r_0\gg m^a$, and the bound holds outside
them by definition. Consequently $A\ll m^\delta$ everywhere late. Now
$n h^2\ll A$, $n'\sim n$, and the exact curvature identity gives the
**upper** bound

$$n''-2n'+n=n'(R'-R)+n(R-1)^2\le C_1 n^\delta\le n^{1/1000}$$

eventually, using the strict margin in $\delta$. The next lemma contradicts
this on the very same tail.

## 3. The acceleration lemma needed here

Suppose a whole tail of $6r_i p_i$ with distinct primes $3<r_i<p_i$ had
$n''-2n'+n\le n^{1/1000}$ eventually. Put $m_i=r_i p_i$, $S_i=r_i+p_i$, $Z_i=p_i-r_i$. Then
$m_{i+1}=m_i+2(S_i+1)$, $Z_i^2=S_i^2-4m_i$, and the second difference is
$12(S_{i+1}-S_i)$. In particular $S_{i+1}-S_i\le C_2 S_i^b$, with
$b=1/500$ since $4m_i\le S_i^2$. This bound is one-sided.

By [within-term separation, §4][jumps], infinitely often $Z_i\gg S_i^{3/5}$,
so $W_i=S_i-2\sqrt{m_i}=Z_i^2/(S_i+2\sqrt{m_i})\gg S_i^{1/5}$. We need
this lower bound at arbitrarily late **records** of $W$. Take an index $t$
maximizing $W$ up to such an $i$ on the tail. These maxima grow unboundedly.
If $W_t\ge S_i$, then $S_t=W_t+2\sqrt{m_t}\le2W_t$; otherwise
$S_t\le2S_i$ and $W_t\ge W_i$. Either way $W_t\gg S_t^{1/5}$ and
$Z_t\gg S_t^{3/5}$. One cannot simply bound an earlier prime sum by twice
a later one: the actual cofactor edge $5\cdot881\to37\cdot167$ takes the
sum from 886 to 204.

Renumber the 16 terms ending at a late record as $0,\dots,15$. Since $m_j$
increases and $W_j\le W_{15}$, we have $S_j\le S_{15}$. Summing only the
upper bounds on the intervening rises gives $S_{15}-S_j=O(S_{15}^b)$.
Put $S=S_0$, $Z=Z_0$. Thus $S_j=S+O(S^b)$ and $Z_j^2=Z^2+O(S^{1+b})$
(the $m_j$ vary by only $O(S)$ in 15 steps). Since $Z_{15}\gg S^{3/5}$,
all $Z_j\asymp Z$ and $Z\ge S^{0.59}$ at large records. Here and below
terminating decimals are exact rationals.

If $Z\ge S^{0.70}$, every gap increment has magnitude $O(S^{1+b}/Z)=O(S^{0.302})$
by differencing squares. Since $2p_j=S_j+Z_j$, each largest-prime jump is
also $O(S^{0.302})$. As $p_0\asymp S$ and $0.302<1/3$, this contradicts
the [three-edge obstruction, §2][jumps]. No absolute acceleration bound was assumed.

It remains to treat $S^{0.59}\le Z<S^{0.70}$. Set $k_j=S_j-S-4j=O(S^b)$.
Summing the recurrence for $m$ gives the **exact** expansion

$$Z_j^2=Z^2+2S k_j+E_j,\qquad E_j=k_j^2+8j(k_j+1)-8\sum_{t<j}k_t=O(S^{2b}).$$

Every subinterval has a unique maximum label. Otherwise restrict to the
segment between two occurrences $i,i+\ell$ of its maximum $k$. Their squared gaps would differ by
$O(S^{2b})$, too little for distinct integer squares at gaps $\asymp Z$.
Yet the exact difference is $8\ell+8\sum_{t=i}^{i+\ell-1}(k-k_t)\ge8\ell$.
Splitting at the unique maximum shows inductively that $v$ distinct labels
permit at most $2^v-1$ positions. Thus the block of 16 has at least five
labels. This does not require *all* labels to be different.

Write $Z=S^z$ and choose $d=4$ for $0.59\le z\le0.64$, $d=3$ for
$0.64<z<0.70$. Select $d+1$ distinct labels and evaluate the integer
determinant with rows $(1,k_j,\ldots,k_j^{d-1},Z_j)$. Expand the positive
square root in the last column: removing $E_j$ costs $O(S^{2b}/Z)$ per
entry; the Taylor expansion of $Z(1+2S k_j/Z^2)^{1/2}$ through degree $d$
has remainder $O(S^{(1+b)(d+1)}/Z^{2d+1})$ since $S^{1+b}/Z^2=o(1)$.
All lower powers of $k_j$ vanish from the determinant. Its main term is

$$M=\binom{1/2}{d}\frac{(2S)^d}{Z^{2d-1}}\prod_{i<j}(k_j-k_i),$$

where the product is over selected rows in order. In particular the
Vandermonde factor is a nonzero integer. Last-column cofactors are
$O(S^e)$ with $e=bd(d-1)/2$. Using the upper bound on the product for
$|M|$, and its lower bound 1 for errors *relative* to $|M|$, gives the
following maximum exponents of $S$ on each interval:

| Bound | Exponent | $d=4$ | $d=3$ |
|---|---|---:|---:|
| Main term | $d-(2d-1)z+bd(d+1)/2$ | $-11/100$ | $-47/250$ |
| Relative error from $E_j$ | $e+2b-d+(2d-2)z$ | $-18/125$ | $-19/100$ |
| Relative Taylor remainder | $e+1+b(d+1)-2z$ | $-79/500$ | $-133/500$ |

All are strictly negative, so the determinant is $M(1+o(1))$, nonzero but
less than 1 in magnitude. This contradicts integrality and proves the lemma.
This specializes the record-window and determinant argument in [#37][accel]
without assuming a bound on arbitrary orbits having a perfect divisor.

## 4. The signed determinant consequence

The contradiction proves (1) in the second alternative. There $R_i>1$
eventually and $n_i n_{i+2}-n_{i+1}^2=n_i n_{i+1}(R_{i+1}-R_i)$, so the
$n_i^{-1+\delta}$ term alone gives the asserted lower bound infinitely
often. In the first alternative take infinitely many rises at least a fixed
$c>0$. No term on an escape is prime, so $n_{i+1}\ge\sqrt{n_i}$ by a large
proper divisor. The determinant is then at least $c n_i^{3/2}>n_i^{1+\delta}$
eventually on those rises. Neither conclusion bounds the falls on other steps.

[Exact regressions](../tests/test_four_factor_growth_ratios.py) check finite
edges, the two kinds of curvature, and the gap algebra. The asymptotic
claims rest on the written proof, not a census or formal verification.
