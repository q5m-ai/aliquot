# Many visits below a cutoff force reuse of an odd prime

**Theorem ([Omar Ismail / omr-oai, issue #28][proposal]).** Take a segment of
one aliquot orbit consisting of distinct positive terms, or the union of all
positive cycles with each value counted once. Let $V(X)$ count its values
through $X$, **including** returns from above $X$. For large $X$ put

$$ W=\log\log X,\qquad K=X^{1/4}\sqrt W,\qquad d(p)=\operatorname{oddpart}(p+1). $$

Among odd primes $p\le2X$ with $d(p)\le K$, let $M$ be the largest number
of terms through **$2X$** divisible by the same $p$ (zero if none occur).
There are only $O(K)$ candidate primes, and uniformly in the segment,

$$ V(X)\ll(1+M)K. \tag{1} $$

In particular, a block bounded by $X$ of more than a sufficiently large
constant times $K$ distinct terms must reuse one of these odd primes. Here
$M$ counts *terms*, not the exponent of the prime within a term. This counts
ordinary visits, not just the [sources of new records](ALPOGE-RECORD-HEIGHT.md).
There is no automaton assumption.

## Classify the sources up to $2X$

Write $x=2^a u$ with $u$ odd. Mark any $x$ divisible by a candidate prime.
For $j=v_2(p+1)\ge1$, the candidates satisfy $p<2^jK$ and $p\equiv-1\pmod{2^j}$.
The Brun–Titchmarsh inequality at $2^j K$ gives $O(K/\log K)$ choices per
$j$ since $\varphi(2^j)=2^{j-1}$. There are $O(\log X)=O(\log K)$ choices of
$j$ since $p\le2X$. This proves the candidate count, hence $O(MK)$ marked terms.

At an unmarked term, every $p\mid u$ satisfies $p+1\ge2d(p)>2K$; thus
$\Omega(u)\le4$ for large $X$, counting multiplicity. Consequently
$I(u)=\sigma(u)/u=1+O(1/K)$, and the exact ratio is

$$ r(x)=s(x)/x=(2-2^{-a})I(u)-1. $$

Set $A=20X^{1/4}/\sqrt W$. Call the unmarked term **low** if $2^a<A$,
**high** otherwise. Since $A/K\to0$, a low term with positive image has
$\log r(x)\le-1/(2A)$. A high term has $1-1/A\le r(x)\le1+O(1/K)$.

**A run of six high terms.** If $x,y=s(x)$ are both high, then
$2^{\lceil\log_2 A\rceil}\mid x+y=\sigma(x)$, so $\sigma(u)$ must supply this power.
There is a short way to see that $u$ must be prime. Since $AK^3=20XW>2X$,
three odd factors (with multiplicity) are impossible at a high source. Neither
$u=1$ nor $u=p^2$ can supply a factor of 2. If $u=pq$ with distinct primes,
then the odd part of $\sigma(u)=(p+1)(q+1)$ exceeds $K^2$, and its 2-part is
at least $A$. This gives $x\ge A pq\ge A(p+1)(q+1)/4>A^2 K^2/4>2X$,
using $AK=20\sqrt X$. Only $u=p$ remains.

At such a source $s(x)=(1-2^{-a})x+2^{a+1}-1$. If six consecutive terms
are high, this affine formula holds at the first five. For two runs with the
same **ordered** five exponents $a_i$, subtract the recurrences. The final
difference is the initial difference times $\prod_i(2^{a_i}-1)/2^{\sum_i a_i}$.
The numerator is odd, so the denominator divides the initial difference.
It is at least $A^5>2X$ for large $X$: the same word can have only one starting
value through $2X$. Thus only $O((\log X)^5)$ positions start six high terms.
This works also with cyclic indices, even on short cycles.

## Count visits without imposing a ceiling on the orbit

At a fixed $X$, keep the path from the first through the last visit below or
at $X$, including all intervening excursions (there are at most $\lfloor X\rfloor$
visits). For cycles keep each *whole* cycle meeting $[1,X]$. This makes the
count finite without changing $V(X)$ or increasing $M$. To pay for each low term without losing arbitrary entrances at $X$, use

$$ w(t)=\min\{(t/X)^{1/W},(X/t)^{6\log X}\},\qquad
 F(x)=\int_1^x w(t)\,dt/t. $$

Write $S=\sum_x w(x)$ over the chosen terms and $L$ for the low-term part.
We have $0\le F\le W+1$ by integrating the two powers. Beyond $2X$ the sum
of $w(n)\log(2n)$ even over **all** integers is $o(1)$, by integral comparison
with the decreasing power (in particular $X2^{-6\log X}\log X=o(1)$).

A high position either starts six high terms, lies in the last five positions
of a segment, or reaches a low, marked, or above-$2X$ term within five steps.
On each intervening high edge the weight changes by a factor $1+o(1)$:
$\log w$ is $6\log X$-Lipschitz in $\log t$ and $|\log r|=O(1/A)$.
Each stopping term is charged at most five times by distinct positions
(at most once per preceding offset). The mark count and the tail bound give

$$ S\ll L+MK+(\log X)^5. \tag{2} $$

Sum increments $F(s(x))-F(x)$ along the edges. They total at least $-(W+1)$
on a segment and exactly zero on a union of cycles. For a low source with a
successor in the segment, integrating from $xe^{-1/(2A)}$ to $x$ shows its
loss is at least $w(x)/(4A)$: throughout this interval $w(t)\ge w(x)/2$ by
the same Lipschitz bound. Allow one final term without an edge. Bound the
**positive** increments as follows:

- At $x>2X$ they cost $o(1)$ in total since $w$ decreases there and
  $r(x)\le1+\log x$. At $x\le2X$ with $r>1$ the increment is
  $O(w(x)\log r)$, since $w(t)\le r^{1/W}w(x)\ll w(x)$ for $x\le t\le rx$.
- High sources therefore cost $O(S/K)$. At a marked source use
  $r(x)\le 2I(u)-1\le I(u)^2$. Each tested prime contributes at most
  $2\log(p/(p-1))$ per occurrence, at most $M$ times. Summed up to $2X$ this
  costs $O(MW)$ by Mertens' theorem. The untested primes there each exceed
  $K$, so even on a marked term there are at most four of them and their
  contribution is $O(1/K)$ per term.

Thus $L\ll1+A(W+MW+S/K)$. Substitution in (2) absorbs the $S$ term since
$A/K=20/W\to0$, while $AW=20K$ and $(\log X)^5=o(K)$. This bounds
$S\ll(1+M)K$. Each visit in $(X/2,X]$ has weight at least $1/2$. Repeat at
dyadic cutoffs $x=X/2^j$: $M(x)\le M(X)$ and $K(x)\le2^{-j/4}K(X)$ while
$x$ is large. The bounded initial range costs $O(1)$ by distinctness. This
proves (1), without requiring intervening terms to stay near $X$.

## In terms of the number of steps

On a hypothetical escape, let $M_T$ be the largest number of the first $T$
terms divisible by a single odd prime. Then

$$ \liminf_{T\to\infty}\frac{M_T\log\log T}{\log T}\ \ge\ 2. $$

Indeed, let $X$ be the maximum of this prefix. Multiply $r(x)\le I(u)^2$ up
to the first occurrence of $X$ from the fixed seed $n_0$. Charging each prime
once per term gives $\log(X/n_0)\le 2M_T(\log\log X+O(1))$ by Mertens.
It suffices to consider $M_T\le\log T$. Writing $z=\log X$ gives
$z\ll\log T(1+\log z)$, whence $z\ll\log T\log\log T$ by monotonicity of
$z/(1+\log z)$. Also $X\ge T$ by distinctness, so $\log\log X\sim\log\log T$.
Now (1) on the prefix has $V(X)=T$, $M\le M_T$. Taking logs gives
$\log X\ge(4-o(1))\log T$. Substitute this in the product bound to get the
claimed 2. The maximizing prime can change with $T$; neither a single
infinitely recurring prime nor the existence of an escaping seed follows.

For a small [exact check](../tests/test_orbit_value_extensions.py), the runs
$118\to62\to34\to20\to22\to14$ and $886\to446\to226\to116\to94\to50$ share
the five exponents $(1,1,1,2,1)$. The initial difference is $768$, divisible
by $2^6$, and the final difference is $36=(3/64)768$. This illustrates the
integer obstruction, not the asymptotic bound at a small cutoff.

[proposal]: https://github.com/q5m-ai/aliquot/issues/28#issuecomment-7353902523
