# Counting visits by their last entrance below a cutoff

The [linear-scale block bound](ORBIT-LINEAR-BLOCKS.md) counts consecutive
indices. This different result of [Omar Ismail / omr-oai][comment] counts
values reached at **any** time, allowing excursions of unbounded height. It
is not needed for the automaton theorem. Write $I(n)=\sigma(n)/n$ and use
natural logarithms. Put

$$ L=\log\log X,\qquad F=\exp\{L/2+L/(1000\log L)\}. $$

**Claim.** In a segment of distinct positive orbit terms, or in the disjoint
union of all positive cycles, all but $XL^{-1/2+o(1)}$ of the visited $y\le X$
are odd and abundant and have the following history. Their current uninterrupted
stretch in $[1,X]$ began with $v\to z$, where $v>XF$, both $v,z$ are odd, and
$z$ is abundant. Immediately before $z$ there were at least
$(1/2-o(1))L/\log\log L$ consecutive terms above $X$. A missing entrance is
an exception. Read cycle indices cyclically; there is no exception allowance
per cycle. The error is an **absolute count**, not a relative frequency among
visits. Here are the estimates, including how to handle even landing divisors.

## Sieve on the landing primes together

Put $Y=L/(20\log L)$, $M=\operatorname{lcm}(1,\ldots,\lfloor Y\rfloor)$ and
$H=XF$. Consider $XY<v\le H$, $s(v)=z\le X$, with $d\mid\gcd(z,M)$,
$I(d)\ge2$ and $\omega(d)\le40\log Y$ ($\omega$ counts distinct primes).
We claim only $O(X\exp(-cL/\log L))$ such $v$ are possible for an absolute
$c>0$. No prime $p\le Y$ divides $v$, since otherwise $z\ge v/p>X$.
In particular $v$ is odd. **That does not force $d$ odd.** If $d$ is even,
$z$ is even, so $\sigma(v)$ is odd and $v$ is a square: at most $\sqrt H$
such sources here. Indeed primes $q\equiv5\pmod6$ give $q^2\to q+1$ with
perfect landing divisor 6; taking $X=q^2/\log\log q$ puts this family in the
sieve range for large $q$. We may now take $d$ odd.

For $p\mid d$ we have $p\nmid\sigma(v)=v+z$. No prime $r\equiv-1\pmod p$
can divide $v$ exactly once. The fraction $\alpha$ of forbidden unit classes
for $r$ modulo $D=\operatorname{rad}(d)$ satisfies

$$ 1-\alpha=\prod_{p\mid d}(1-1/(p-1))
 =\prod_{p\mid d}(1-1/p)\prod_{p\mid d}(1-1/(p-1)^2). $$

The first factor is at most $1/I(d)\le1/2$. As
$\sum_{p\mid d}1/(p-1)\ge\log I(d)\ge\log2$, Cauchy–Schwarz bounds the
second by $\exp(- (\log2)^2/(40\log Y))$. Thus for large $X$,
$\alpha\ge1/2+1/(200\log L)$. It is the strict improvement over $1/2$ that
pays for the extra factor in $F$.

There are at most $\exp(O((\log L)^2))$ possible $D$, since
$D\le Y^{40\log Y}$. On $(W,H]$, $W=\exp(\exp(100(\log L)^2))$, one has
$D\le\log t$. Siegel–Walfisz for primes in reduced progressions and partial
summation give reciprocal sum at least $\alpha L-O((\log L)^2)$ over the
forbidden primes there: $\log\log W=100(\log L)^2$ and the progression errors
are summable even after summing over $D\le\log t$ classes. For fixed $D$, let
$f$ be the multiplicative indicator forbidding exponent one at just these
primes. Then

$$ \sum_{v\le H}f(v)\ll\frac{H}{\log H}
 \prod_{r\le H}\left(1+\frac{f(r)}r+\frac1{r(r-1)}\right) $$

(products indexed by $r$ are over primes). Indeed expand $\sum f(v)\log v$
over $r^a\parallel v$, drop the coprimality after factoring, and use
$\sum_{r^a\le t}a\log r\ll t$ by Chebyshev to get $\ll H\sum_{u\le H}f(u)/u$.
Split at $\sqrt H$ to remove the log weight. By Mertens the displayed bound is
$\ll H\exp(-\alpha L+O((\log L)^2))$. Sum over $D$, not over landing values.
The saving $L/(200\log L)$ beats both the $L/(1000\log L)$ in $H$ and the
$O((\log L)^2)$ errors. This proves the claimed sieve bound.

## Truncation and the near-perfect window

Write $g(n)=\gcd(n,M)$ and $b=24\log Y/Y$. Call $n$ good if $M\mid\sigma(n)$
and $\log(I(n)/I(g(n)))\le b$. Only $O(XY^{-9})$ integers through $XY$ are
not good. For divisibility use [Kobayashi–Pollack–Pomerance, Lemma 1][kpp]:
uniformly in $k$, $\#\{n\le x:k\nmid\sigma(n)\}\ll x\exp(-\log\log x/\varphi(k))$.
Sum over prime powers $k\le Y$. For the log error let $h_p$ be the smallest
power of $p$ above $Y$. The Euler factors give error at most
$2\sum_{h_p\mid n}1/h_p$. The mean of $\exp(Y\sum_{h_p\mid n}1/h_p)$ is at
most $\prod_p(1+(e^{Y/h_p}-1)/h_p)\ll1$ by expansion, coprimality, and
$Y\sum_{j>Y}j^{-2}=O(1)$. Markov gives the required saving. Similarly
$O(XY^{-9})$ integers through $X$ have $\omega(g(n))>40\log Y$, by the mean
bound $\prod_{p\le Y}(1+1/p)\ll\log Y$ for $2^{\omega(g(n))}$.

Let $t=1/(10b)=L^{1-o(1)}$. Outside $Xt^{-1/2+o(1)}$ exceptions, any $n\le X$
with $|I(n)-2|\le1/t$ has a **perfect** divisor $d\le\sqrt t$. To verify this:

1. For each dyadic $P\le t$, the same product expansion bounds the mean of
   $\exp(P\sum_{p\mid n,\,p>P}1/p)$ by an absolute constant. Discard
   $O(X\log t/t^2)$ integers to bound all such tails by $2\log t/P$.
2. Adjoin full prime powers of $n$ in increasing prime order. A nonperfect
   partial product $a<\sqrt t$ has $I(a)\le2-1/a$: its denominator divides
   $a$ and $I(a)\le I(n)\le2+1/t<2+1/a$. Hence
   $\log(I(n)/I(a))\ge1/(4a)$ for large $t$. The next prime is at most $Ra$,
   $R=128\log t$, or the tail with dyadic $Ra/2\le P\le Ra$ gives a smaller
   log gain (use $1/(p-1)\le2/p$). Consecutive divisors of each partial product
   have ratio at most $R$: adjoining $p^e$ interleaves copies of the previous
   list scaled by $1,p,\ldots,p^e$, and the gap between disjoint successive
   ranges is at most $p/a$. Thus on reaching size $\sqrt t$, unless we have
   already found a small perfect divisor, some $u\mid n$ lies in
   $[\sqrt t/R,\sqrt t]$.
3. Write $n=uv$, $u=aw$ where $a$ is the part of $u$ on primes of $v$.
   Then $\operatorname{rad}(a)\mid v$ and $I(n)=I(av)I(w)$ since $(w,av)=1$. For fixed $a,v$,
   at most three distinct values of $I(w)$ fit: the interval has width at most
   $2/t$ and rationals of denominators at most $\sqrt t$ are separated by at
   least $1/t$. Each value occurs for $t^{o(1)}$ such $w$, uniformly, by
   [Wirsing's multiplicity bound as stated by Pollack–Pomerance][wirsing].
   For each $a$, at most $XR/(\sqrt t\operatorname{rad}(a))$ choices of $v$
   occur. Sum using $\sum_{a\le\sqrt t}1/\operatorname{rad}(a)=t^{o(1)}$:
   $\sum_a a^{-\eta}/\operatorname{rad}(a)$ converges for every $\eta>0$ by
   its Euler product. This proves the exception count.

## Follow the actual edges

Set aside small values below $X/Y^6$, bad values, and those above the $\omega$
cutoff in $[1,X]$. On a good edge $s(n)\equiv-n\pmod M$, so $g$ is conserved.
In each charging argument a vertex has at most one predecessor *within the
distinct segment or its own cycle* per fixed offset.

- If $I(g(y))<2e^{-2b}$, go forward: while good, the ratio is at most $1-b$.
  Within $O(\log Y/b)=O(Y)$ steps there is a small value, a bad source, or the
  end of the segment. These stops cost $O(X/Y^5)$ starts in all.
- If $I(g(y))>2e^{2b}$, go backward along good predecessors in $[X/Y^6,X]$.
  Their edges grow by at least $1+b$, so again a stop costs $O(Y)$ visits.
  A good predecessor in $(X,XY]$ is impossible: its $g$ would agree and it
  would grow. Charge small or bad predecessors and one possible initial position
  as before. Otherwise $v>XY$ entered at $z$ with $g(z)=g(y)$, so the sieve with
  $d=g(y)$ discards $v\le H$. The retained run from $z$ to $y$ has constant
  parity and $z$ is abundant.
- In the remaining window, goodness gives $|I(y)-2|\le10b$. By the preceding
  count take a perfect $d\mid y$, $d\le\sqrt t$. Let $Z=\exp(\sqrt Y)$.
  Multiples with $y/d$ having no prime divisor through $Z$ cost
  $O(X/(d\log Z))$ each $d$, by Mertens and counting full periods modulo
  $\prod_{p\le Z}p=X^{o(1)}$ (the last period is negligible). Summing costs
  $XL^{-1/2+o(1)}$. For the other visits, consider maximal runs of multiples
  of $d$ of one parity in $[1,X]$. All their steps are nondecreasing since
  $I(y)\ge I(d)=2$. At a counted source $p\mid y/d$, $p\le Z$, so $dp$ is an
  extra divisor and $s(y)/y\ge1+1/(dZ)$. There are at most
  $O(1+dZ\log Y)$ counted positions above $X/Y^6$ per run, allowing a last
  step leaving the interval. A cycle entirely of such multiples is the singleton
  $d$, already small. If a run starts after $v\le XY$, either parity changed
  (square or twice-square source), or $d\nmid v$ and hence $d\nmid\sigma(v)$.
  A same-parity multiple just above $X$ cannot land below $X$. Together with
  one initial run these cost $O(1+\sqrt{XY}+XY\exp(-L/d))$ stops per $d$ by
  KPP Lemma 1. For $XY<v\le H$ apply the sieve with this $d$ ($d\mid M$ and
  $\omega(d)\le40\log Y$). After summing over $d$, the run counts cost at most
  $O(t Z\log Y+\sqrt t)$ per stop; this is harmless since
  $L/\sqrt t\gg\sqrt Y\log Y$ and $\sqrt Y=o(L/\log L)$. The surviving landing
  is a proper multiple of $d$ and thus abundant: landing at $d$ itself cannot
  lead to a larger term.

The remaining entrances $v>H$ have $v$ odd (an even predecessor is at most
$2X$). If $z$ is even then $v=w^2$. For prime $w$, $z=w+1\le X$, so there
are $O(X/\log X)$ choices. For composite $w$ its least prime factor is at most
$\sqrt w$, hence $s(w^2)\ge w^{3/2}$ and there are $O(X^{2/3})$ choices.
Both bounds are negligible even multiplied by the run counts. Thus $z$ and
$y$ are odd and abundant.

Finally count steps since the **previous** visit to $[1,X]$. At most one
entrance on an open segment lacks such a visit. Before the first crossing of
$H$, all sources are $\le H$. Apart from $O(He^{-2L})$ such integers their
abundancy is $O(\log L)$: use Mertens through $L$ and the exponential reciprocal
tail estimate at $P=L$ with threshold 2. The excursions for different entrances
are disjoint, so an exceptional source spoils at most one entrance, negligible
after the run counts. Otherwise at least $\log F/\log(C\log L)$ steps are
needed from the previous visit to cross $H$, with all outputs above $X$.
This gives the asserted length. In particular, cycles of length at most
$0.49 L/\log\log L$ contribute only $XL^{-1/2+o(1)}$ terms through $X$.

**Density reduction.** On an escape (or the union of all positive cycles), the
whole value set has density zero iff its odd abundant landing values $z$ with
predecessor $v>z\sqrt{\log z}$ have density zero. One direction is inclusion.
For the other, ignore the exceptions above and $2<I(y)\le2+\eta$ for fixed
$\eta>0$. For large $X$ the remaining good values have $I(g(y))>2+\eta/2$.
Use the growing run in the high case. Positions fewer than $k$ steps from
its landing cost at most $k$ per landing, and $v>XF\ge z\sqrt{\log z}$.
The rest have distinct $k$-step predecessors at most $X/(1+\eta/2)^k$.
Divide by $X$, let $k\to\infty$, then $\eta\downarrow0$ using Davenport's
continuity at 2. In particular an eventual cap $v\le s(v)\sqrt{\log s(v)}$ on that orbit
would suffice. The result does **not** say the landing values actually have
density zero. The [finite sieve check](../tests/test_orbit_value_extensions.py)
uses the odd abundant landing $37\cdot907\to945$ and the even landing $121\to12$;
neither is evidence for an asymptotic exception count.

[comment]: https://github.com/q5m-ai/aliquot/issues/28#issuecomment-7350398684
[kpp]: https://math.dartmouth.edu/~carlp/PDF/kpp16.pdf#page=6
[wirsing]: https://math.dartmouth.edu/~carlp/btran10.pdf#page=4
