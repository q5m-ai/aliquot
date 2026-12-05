# A block of distinct orbit values cannot stay on a linear scale

**Theorem ([Omar Ismail / omr-oai, first issue comment][comment]).** Fix $C>0$.
In *any* block of $N$ distinct consecutive aliquot terms, only $o_C(N)$ terms
are at most $CN$, uniformly in the seed and start of the block. In particular
on an escape $(a_j)$ the indices with $a_j\le Cj$ have density zero and
$\max_{j<N}a_j/N\to\infty$. Apply the block bound to the first $N$ terms for
both conclusions. This is an index count, not an upper bound on all values
visited by arbitrarily late times.

**Proof.** Ignore a possible last zero. Write $I(n)=\sigma(n)/n$ and
$r(n)=I(n)-1=s(n)/n$. For fixed $B,\eta>0$, only $o(N)$ edges of the block
with both ends at most $BN$ can have $|r(n)-r(s(n))|>\eta$. Indeed let
$M=\operatorname{lcm}(1,\ldots,Y)$ and $G(n)=I(\gcd(n,M))$. As in [§1 of the
orbit criterion](AUTOMATIC-ORBIT-VALUES.md), almost every source preserves
$G$ on its edge, and $\sum_{n\le BN}(I(n)-G(n))\le BN/Y$. Apply this bound
to both endpoints: the sources are distinct **and so are the targets**. The
fraction of bad edges is at most $o_{B,Y}(1)+O(B/(Y\eta))$. Take $N\to\infty$
then $Y\to\infty$. No bound on preimages outside the block is used.

Among visits of size at most $CN$, mark those satisfying $\delta N\le n\le CN$,
$r(n)\le K$, $|r(n)-1|\ge\epsilon$. Do not delete any positions or join edges.
The unmarked visits of size at most $CN$ cost an arbitrarily small fraction
of $N$: there are at most $\delta N$ tiny values, the mean of $I$ is bounded by
$\sum d^{-2}$, and Davenport's continuous distribution for $I$ has no atom
at 2. Take $\delta,\epsilon>0$ small and $K>2$ large, all fixed.

Partition time into intervals of length $h$ (the last may be shorter). Set
$B=C(K+1)^h$, $\eta=\epsilon/(2h)$. Intervals containing a bad internal edge
with both ends at most $BN$ cost $o(N)$ positions for fixed $h$. From the first
qualifying visit in each remaining interval, each multiplier stays within
$\epsilon/2$ of the first until the end of the interval: inductively it is at
most $K+1$, so the next size is within the cutoff needed for the edge estimate.
Hence all their multipliers are at least $1+\epsilon/2$, or all are at most
$1-\epsilon/2$. Only a bounded number of positions, depending on $C/\delta$
and $\epsilon$ but not $h$, can fit in
$[\delta N,CN]$. Their fraction is $O_{C,\delta,\epsilon}(1/h+1/N)$. Take the
upper limit in $N$, send $h\to\infty$, then remove the error budget.

## Consequence for an ordinary differential equation

Let $F(t,z)=\sum_{j\ge0}t^jz^{b_j}$ for nonnegative integer exponents. If
there is a nonzero formal polynomial relation over $\mathbb Q(t,z)$ among
$F,DF,\ldots,D^rF$, using **one** Euler derivative $D=t\partial_t$ or
$D=z\partial_z$ throughout, then $b_j=O(j+1)$.

Clear denominators. Among relations $P$ choose one of least total degree in
its function variables. In characteristic zero some formal partial derivative
of $P$ in those variables is nonzero and cannot vanish on substitution by
minimality. Let $m$ be the minimum $t$-order of the nonvanishing substituted
partials. Write $F_{<k}$ for the truncation to $j<k$. For $k>m$, at order
$t^{k+m}$ the Taylor expansion about the truncated tuple has no quadratic
tail (it starts at $2k$). The linear contribution is $z^{b_k}L(u,z)$,
where $u=k$ or $b_k$ according to the derivative: the coefficient of $u^i$
is the $t^m$ coefficient of the substituted partial for $D^iF$. The partials
agree with their truncations through order $m$, all lower-order coefficients
vanish, and $L$ is not identically zero. Except at finitely many $u$, this
forces a monomial of $[t^{k+m}]P(F_{<k},\ldots,D^r F_{<k})$ of $z$-degree
at least $b_k$. Thus for fixed $c,d$,

$$ b_k\le c+\sum_{j=1}^l b_{i_j},\qquad l\le d,\quad i_j<k,\quad\sum_j i_j\le k+m. $$

Choose $H>m$ past the exceptional *time* indices. For $k>H$,
$\sum_j(i_j-H)_+\le k-H-1$: use $i_j<k$ if at most one summand is positive,
otherwise use $k+m-2H$. Induct to get $b_k\le A+B(k-H)_+$, taking $A$ to
cover the initial and exceptional *exponent* values and $B\ge c+dA$.

For an aliquot orbit, with zero repeated after termination only to define the
series, the block theorem rules out that linear bound on an escape. Conversely
an eventually periodic orbit has rational $F$ by summing its periodic tail.
There is no mixed-partial claim, and no construction of an equation for an
unknown orbit. In particular Ramanujan's equations for the ordinary divisor-sum
series do not give such an equation after moving $s(n)$ into an exponent:
$s(n)/n$ is already unbounded on primorials by Euler's product.

[comment]: https://github.com/q5m-ai/aliquot/issues/28#issuecomment-7332966947
