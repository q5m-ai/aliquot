# Distinct losing primes: a finite-height proof

**Theorem ([#41](https://github.com/q5m-ai/aliquot/issues/41), Omar Ismail).** If a positive aliquot orbit neither terminates nor repeats, the set of primes whose exponent ever decreases is infinite.

Here is a second proof of the headline, also [verified end to end in Lean](../formal/Aliquot/Loss/DistinctPrimes.lean). It uses no infinite-height unit-equation theorem. Its key distinction is between a multiplier and the *logarithmic height* of that multiplier: at an exit from a run of stationary outside parts we need to count multipliers far too large to enumerate. The [original proof](PRIME-EXPONENT-LOSSES.md) proves more: a positive lower density in copies after omitting even a retrospectively chosen set of primes, and an asymptotic bound relative to the prefix LCM. We indicate below which quantitative argument also works with finite heights. See the [Lean theorem statements and reproduction instructions](../formal/README.md) for exact machine-checked coverage.

## A finite-height count, with a moving coefficient

For a nonzero rational $q=a/b$ in lowest terms ($b>0$) let $\ell(q)=\log\max(|a|,b)$. A positive rational $P$-unit is a product of integer powers of the primes in $P$. Fix $m$ nonzero rational coefficients $c_j$ and a set $P$ of $k$ primes. Consider

$$\sum_{j=1}^m c_j u_j x_j=0,\qquad x_j>0\text{ a }P\text{-unit},\quad \ell(x_j)\le L,\quad 0\ne u_j\in\mathbb Q,\quad \ell(u_j)\le D.$$

The $u_j$ may vary from solution to solution. Partition the labels of a solution into minimal vanishing subsums. Keep the partition and the ratios of the **$x_j$ only** within each block, normalized by a reference label. The logarithm of the number of possible such records is at most

$$ (m+k+2)^C\,[1+\log(2+D)+\log\log(3+L)] \tag{1}$$

for an absolute $C$. The bound is independent of the $c_j$ and of the sizes of the primes. It does **not** bound the number of possible $u_j$. The [Lean count for a nondegenerate block](../formal/Aliquot/Loss/UnitCount.lean) uses integer-weighted valuations, with an explicit bound; see also the [labelled block count](../formal/Aliquot/Loss/BlockCount.lean).

**Proof.** It suffices to count one nondegenerate block: take products of the bounds for its blocks and allow at most $m^m$ labelled partitions. Renumber the block and replace $x_j$ by $x_j/x_1$. Now $x_1=1$ and the height bound is $2L$. If $k=0$ all $x_j=1$. Otherwise start with the finite collection of normalized vectors and choose one witness $(u_j)$ for each. At each node below, let $V$ be the rational span of the remaining rows $y=(u_jx_j)_j$, of dimension $d\le m-1$. Choose a set $B$ of $d$ coordinate functionals giving a basis of $V^*$. For $j\notin B$ write $y_j=\sum_{b\in B}\gamma_{bj}y_b$ on $V$. Join $j$ to $b$ when $\gamma_{bj}\ne0$. This bipartite graph is connected. Otherwise the projection of any row onto a single component belongs to $V$ (keep just its basis coordinates in that component). It would give a proper nonempty zero subsum against $c$. Fix a spanning tree.

We use one elementary minor bound. If $d$ independent rows on a basis and an additional column have entries of logarithmic height at most $h$, all the exchange coefficients have logarithmic height at most

$$K_d(h)=\log(d!)+d(d+1)h.$$

Indeed multiply each row by the product of its $d+1$ denominators. Each resulting integer has absolute value at most $e^{(d+1)h}$ (one numerator and at most $d$ other denominators). Cramer's numerator and denominator use the same row scalings; each determinant has absolute value at most $d! e^{d(d+1)h}$. In particular $\ell(\gamma_{bj})\le K_d(D+2L)$ at **every node**, by taking independent rows in that node.

For a tree edge $(b,j)$ and $p\in P$, form
$$s_{bj,p}(x)=v_p\!\left(\frac{x_j}{\gamma_{bj}x_b}\right)\log p,\qquad R(x)=\max_{(b,j),p}|s_{bj,p}(x)|.$$
Thus $R(x)\le 4L+K_d(D+2L)$, since $|v_p(q)|\log p\le\ell(q)$. Put $U_0=8m(m+1)(1+D+\log(2m))$. For $R\le U_0$ each tree-edge valuation of $x_j/x_b$ lies in an interval containing at most $1+2U_0/\log2$ integers. These valuations specify the tree ratios (positive $P$-units), hence the normalized vector. This bounds the number of terminal points at a node by $(1+2U_0/\log2)^{k(m-1)}$.

For each shell $U<R\le 2U$, $U=2^a U_0$ with integer $a\ge0$, box all the scores into intervals of length $\eta=U/[8m^2(m+1)(k+1)]$. This costs at most $(2+4U/\eta)^{k(m-1)}$ boxes per shell. **Every nonempty box has smaller row rank.** Choose a point $x^0$ in it. Along the tree path from coordinate $1$ to $j$, the scores of any $x$ and $x^0$ differ by at most $\eta$ per edge and prime. Since $x_j/x_j^0$ is a $P$-unit,
$$\ell(x_j/x_j^0)\le\sum_{p\in P}|v_p(x_j/x_j^0)|\log p\le km\eta.$$
If the box still spanned $V$, divide column $j$ of its rows by $x_j^0$. The normalized entries have height at most $D+km\eta$. The exchange coefficient on $(b,j)$ is now $\gamma_{bj}x_b^0/x_j^0$. Its height is at most $K_d(D+km\eta)<U$ by the minor bound. But at a maximum-score edge and prime for $x^0$, its height is at least $R(x^0)>U$. This contradiction proves the rank drop.

There are $O(1+\log(2+L)+\log(2m))$ shells since $U_0$ already dominates $m(m+1)D$. Branch on the nonempty boxes and apply the same argument in their actual spans. Along any branch the positive dimension drops at most $m$ times. The logarithms of the box count, terminal-point count, and shell count just given, multiplied by this depth and summed over blocks, are bounded by (1) (increasing the absolute $C$ absorbs all polynomial factors). This proves the counting lemma.

## Many stationary steps but no long stationary run

Suppose for contradiction that only primes in a fixed finite $S$ ever lose copies. Write $n_i=a_i b_i$, with $a_i$ supported on $S$ and $b_i$ prime to $S$. Then $k_i=b_{i+1}/b_i$ is a positive integer. For a prefix of $T$ steps set $H=\max(10,\max_{0\le j\le T}\log n_j)$. Distinctness gives $H\to\infty$. We will use
$$H\ll_{n_0}1+T\log\log H,\qquad \sum_{i<T}\log k_i=\log(b_T/b_0)\le H. \tag{2}$$
For the first inequality write $h(n)=\sigma(n)/n$. For $n\le e^H$, the Euler product bound gives $\log h(n)\le O(1)+\sum_{p\le H}1/p$: the $O(1/p^2)$ terms are summable, and at most $H/\log 2$ primes $>H$ divide $n$. With $s=1+1/\log H$, $\sum_{p\le H}1/p\le e\log\zeta(s)\le e\log(1+\log H)$ by the Euler product and integral bound for the series. Now sum $\log(n_{i+1}/n_i)\le\log h(n_i)$ up to the index attaining $H$ (or use $H=10$).

We use the two-step record from [§1 of the original proof](PRIME-EXPONENT-LOSSES.md#1-the-local-record-and-the-external-theorem), but **not** its infinite-height count. For $P$ containing all primes changing on either step, strip off the common factor prime to $P$ and expand the cleared divisor-sum equation on the supported triple $x,y,z$. There are $m=4\cdot2^{|P|}$ labelled terms. Put the fixed factors $p$ in the coefficients when expanding $p\,p^{v_p(x)}-1$. The positive monomials then have logarithmic height at most $2H$: each is one of $x,y,z$ times a divisor of $x$ or $y$. With $D=0$, (1) bounds the partition/ratio records. Each such record pins both step ratios and the **absolute** exponents at both ends of every first-step change, by the local Laurent identity. Unchanged prime powers from the common factor play no role.

Fix a large constant $A$ and set $Q=(\log H)^A$. There are only $H^{o(1)}$ indices $i<T-1$ with $1<k_i\le Q$ and $k_{i+1}\le Q$. Indeed fix both multipliers $u,v$ (at most $Q^2$ choices) and put $P=S\cup\{p:p\mid uv\}$. If $j$ primes are added then $j!\le Q^2$, so $|P|\le |S|+O_A(\log\log H/\log\log\log H)$. Hence $m=(\log H)^{o(1)}$ and (1) bounds the number of records by $H^{o(1)}$, even summed over $u,v$. For any $r\mid u$, its exponent strictly increases at the first step and never decreases anywhere. Thus the absolute starting exponent differs at any two occurrences of that same $u$; a record cannot be reused. By (2), at most $O_{n_0}(T/A)+O(1)$ steps exceed $Q$. Each spoils at most two pair starts. Taking $A$ sufficiently large gives at least $T/2$ steps with $k_i=1$ for large $T$.

In a run of $q$ such steps the outside factor $b$ is constant. The first $q-1$ steps start two-step records with $P=S$; by (1) these number at most $F=(\log H)^{O_S(1)}$. Across the first $q$ terms, each exponent in $S$ is constant or takes only endpoint values from at most $F$ records. Since $n_i$ are distinct, $q\le (2F+1)^{|S|}$. Fix $C_0=C_0(S)$ so all runs have length at most $P_0=(\log H)^{C_0}$ for large $T$. In particular there are at least $T/(2P_0)-1$ **exits**, indices $i<T-1$ with $k_i=1$ and $v=k_{i+1}>1$. Only the final truncated run can lack an exit. This run bound is *not* a constant independent of $H$.

## What an exit determines

Set $D=(\log H)^{C_0+3}$. By (2), only $H/D=o(T/P_0)$ exits have $\log v>D$. For the others we claim that the pair $(v,R)$, $R=h(n_i)$, takes only $(\log H)^{O_S(1)}$ values. This is stronger than simply counting integers $v\le e^D$.

Put $x=a_i$, $y=a_{i+1}$, $z=a_{i+2}$. The triple is $bx\to by\to bvz$ with $b$ prime to $x,y$. Cancellation of $\sigma(b)/b$ gives
$$(x+y)\sigma(y)=(y+vz)\sigma(x). \tag{3}$$
Expand over the fixed set $S$. Apply (1) with moving coefficient $v$ on the terms coming from $vz\sigma(x)$, and $1$ elsewhere. The monomials **exclude $v$**, are $S$-units of logarithmic height $\le 2H$, and the moving coefficients have logarithmic height $\le D$. The logarithm of the record count is $O_S(1+\log D+\log\log H)$.

In the cleared equation the terms carrying $v$, with $v$ removed, sum to a nonzero number: up to sign this is $z\prod_{p\in S}(p^{v_p(x)+1}-1)>0$. So some vanishing block has nonzero total on these terms. After division by its reference monomial the equation for this block is $c+v d=0$ with fixed $c,d$ and $d\ne0$. Thus $v$ is fixed by the record. Now compare two occurrences. With $v$ fixed, their equal block ratios give the graded two-step identity for $x,y,vz$ as in the [rigidity argument](PRIME-EXPONENT-LOSSES.md#1-the-local-record-and-the-external-theorem). At each $p\in S$ the shifts in $x,y$ agree: the one-prime argument uses only positivity of the third term, not that its primes belong to $S$. Off $S$ both exponents are zero. It follows that $y/x$, and hence $R=1+y/x$, is fixed. This proves the claim.

## Persistent primes prevent enough exits

Fix a realized pair $(v,R)$ and choose a prime $r\mid v$. At each corresponding exit let $j=1+v_r(n_i)$. These $j$ are **distinct**: $r\notin S$, its exponent is stationary during the first step, and increases on the next. All prefix terms divide one integer $M\le e^{(|S|+1)H}$: take $n_T$ times one prefix term attaining the largest valuation at each $p\in S$. Write $R=a/b'$ in lowest terms. At each of our exits $\sigma(r^{j-1})\mid\sigma(n_i)$ and $b'\sigma(n_i)=a n_i$. Consequently
$$r^j-1\mid Y:=(r-1)aM.$$
This is **one** $Y$ for the pair. We have $\log Y=O_S(H)$, since $r\le v\le n_{i+2}$ and $a\le n_i+n_{i+1}\le 2e^H$. Also $j\le 1+H/\log 2$.

There are $O_S(H^{5/6})$ such $j$, uniformly in $r$. Count the $j\le H^{5/6}$ directly. Split larger indices into intervals of $w=\lceil H^{1/3}\rceil$ consecutive integers. For distinct $j,l$ in one interval, $\gcd(r^j-1,r^l-1)=r^{\gcd(j,l)}-1\le r^w$ since $\gcd(j,l)\le |j-l|$. If $t\le w$ indices occur there, their LCM divides $Y$ and its logarithm is at least the sum of their individual logarithms minus the sum of the pairwise log GCDs. (Prime by prime, pair each valuation except a maximum with that maximum.) Thus
$$\log Y\ge t\,(H^{5/6}-1-w^2)\log r.$$
This gives $t=O_S(H^{1/6})$ in each of $O(H^{2/3})$ intervals.

Summing over pairs, the number of exits with $\log v\le D$ is $H^{5/6}(\log H)^{O_S(1)}=o(T/P_0)$ by (2). Even including larger exits, this contradicts the lower bound $T/(2P_0)-1$. Thus no finite set contains all the losing primes. The proof can start at any cutoff. ∎

**Relation to the quantitative claims.** With $D=0$, (1) also bounds the number of cheap records in [§2 of the original proof](PRIME-EXPONENT-LOSSES.md#2-how-many-records-can-be-cheap): there the height parameter is $L=O_{n_0}(T\log T)$ and $m=(\log T)^{o(1)}$. So its §4 proves the full weighted LCM estimate without an infinite-height count. This too is [proved in Lean](../formal/Aliquot/Loss/WeightedLimit.lean), for all sufficiently long prefixes, not just a subsequence. For §3's positive constant uniform in the retrospectively omitted primes, the original proof still uses an infinite-height bound on runs with $P=S$. A polylogarithmic run bound, or the qualitative exit contradiction above, does not give that constant. For **one** omitted prime an [elementary uniform bound](../formal/Aliquot/Loss/DensitySingle.lean) suffices: if only $p$ changes, a step $bp^e\to bp^f$ with $e\ne f$ has $\min(e,f)=v_p(\sigma(b))$. Three consecutive such steps would repeat a term. This gives $T/24$ lost copies even after omitting one prime. A separate [occupied-scale argument](RETROSPECTIVE-PRIME-LOSS.md) bounds the length of a single run solely in terms of $|S|$, not its height, giving the [unconditional Lean density theorem for every $s$](../formal/Aliquot/Loss/Retrospective.lean).
