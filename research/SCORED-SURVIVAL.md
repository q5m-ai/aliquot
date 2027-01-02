# Scored exterior powers: can one seed keep surviving?

**The determinant detects exactly which seeds cross a ceiling. A proposed arithmetic upper bound gives full weight to an exit even for 504, which reaches zero in ten steps.** For every ceiling above its peak there are genuine, strictly growing aliquot edges with distinct sources, distinct targets and exactly the net prime-exponent changes of a passage from 504 to above the ceiling. The edges do not join up. The loss persists for a larger class of prices than sums of prime weights. A separate obstruction applies to nonincreasing prices using any fixed number of future terms and fixed residue tests.

This is a test of a proof strategy, not a proof or disproof of Catalan–Dickson. No orbit hypotheses are imposed. The scored exterior theorem in OpenAI's [*Arithmetic tensor geometry*][ATG] suggests the construction and evaluates its optimization over all tensor powers. For these two sites we also compute the ranks directly, so the conclusions do not require accepting the manuscript's general theorem.

## A determinant using the actual successors

Write $s(n)=\sigma(n)-n$, $n_0=N$, $n_{i+1}=s(n_i)$, with zero absorbing. With orthonormal positive labels and $e_0=0$, put

$$Z_h=\sum_{N\ge1}N^{-2}\|e_{n_0}\wedge\cdots\wedge e_{n_h}\|^2.$$

Each squared norm is zero or one. By summability the limit is the total weight of escaping seeds. Simply maximizing a determinant of value labels could mix different trajectories. Instead use a ceiling $B\ge2$ and attach a boundary label to each different output above $B$ of an input in $[1,B]$. We may also merge any of these labels, in particular into one label $\star$ when there are exits. Let $Y$ be the set of boundary labels and $f$ the resulting successor on $[1,B]$, retaining zero. Stop at the first boundary hit.

In the rational vector space on $[1,B]\sqcup Y$ take the columns

$$c_n=e_n-2e_{f(n)}\quad(1\le n\le B),\qquad b_y=e_y\quad(y\in Y),\qquad p_n=e_n\quad(n\in P),$$

where $P\subseteq\{2,\ldots,B\}$ is the set of seeds to test. The $c_n,b_y$ form a basis: modulo 2 their matrix is the identity. In the quotient by the $c_n$, a probe $p_n$ that first exits at $y$ after $j$ steps is $2^j b_y$. Every other probe is zero there: termination gives zero, and a cycle of length $l$ gives a factor $1-2^l\ne0$. Thus exchanging $b_y$ for $p_n$ tests the entire passage, not just an endpoint congruence. The factor 2 is for killing cycles, not an estimate of growth.

## What the new theorem measures

Place the $b_y$ at site 0 and all other columns at site 1 on a line. Give each probe score $t_n=\log(\exp(1/n^2)-1)<0$ and all other columns score zero. Let $m_y$ be the least tested seed reaching $y$, with $m_y=\infty$ if none does. The scored exterior value is

$$\boxed{F_B(P)=\sum_{y\in Y}m_y^{-2}.} \tag{1}$$

Indeed the [scored exterior formula][ATG] takes the expected maximum basis weight after adding the **same** standard logistic variable $L$ to each site-1 weight. In each basin ending at $y$, a basis omitting $b_y$ must use an exiting probe there. Keeping all the transition columns and using the least such probe attains the best exchange. These choices are compatible because the basins use disjoint coordinates. No exchange pays on a nonexiting component. The maximum is $BL+\sum_{m_y<\infty}(L+t_{m_y})_+$, where $a_+=\max(a,0)$. Now $\mathbb E L=0$ and $\mathbb E(L+t)_+=\log(1+e^t)$ by integration. The scores were chosen to recover the seed weights exactly.

**Finite copies.** For $r$ colors, index a tensor entry by a subset of colors for each column. Take the determinant of the columns $v\otimes e_j$ for all selected pairs of column $v$ and color $j$, in a fixed order, with zero for a nonsquare matrix. A nonzero entry selects a basis in each color. A degree sector fixes the subset size for each column. At two sites a unit distance apart the spectral value in natural units is the logarithm of the matrix rank across the sites. Let $M_r$ be the maximum over nonzero sectors of this value plus the sum of scores counted with their degrees. Then

$$M_r=\sum_{m_y<\infty}\max_{0\le j\le r}\left(\log\binom rj+j t_{m_y}\right),\qquad
0\le F_B(P)-M_r/r\le 2\sqrt{\log(r+1)/r}. \tag{2}$$

If $b_y$ is omitted in $j_y$ colors, its index has $\binom r{j_y}$ choices; multiply over $y$ to bound the row count. Those missing colors cost at least $-j_y t_{m_y}$ in negative scores, and $j_y=0$ is forced if there is no probe. Take every $c_n$ in all colors and only the cheapest probe at each used exit, in its $j_y$ missing colors. Complementary subsets give a square matrix with exactly one nonzero entry per row and column. This proves the maximum formula. The binomial sum differs from its largest term by a factor at most $r+1$. Thus the normalized loss per exit is at most $\min(m_y^{-2},\log(r+1)/r)$. The finite minima are distinct, and $\sum_{n\ge1}\min(n^{-2},a)\le\int_0^\infty\min(x^{-2},a)\,dx=2\sqrt a$. The manuscript's general error estimate grows with the number of columns. Here the error is uniform in the ceiling, number of exits and probes. Taking more copies cannot produce a further discount.

**Back to survival.** Take all probes. With any grouping of exits,

$$Z_B\le B^{-1}+2\sqrt{F_B(P)}.$$

Indeed $B+1$ distinct positive terms cannot fit in $[1,B]$. Seeds above $B$ cost at most $1/B$ and the exiting ones inside cost at most $\sum_{n\ge m}n^{-2}\le2/m$ for the least exiting seed $m$. Conversely if every orbit resolves, every fixed finite set of seeds eventually stops contributing, and the tail is summable.

With separate output labels, the limit of (1) counts **one least seed per escaping component**, with weight $1/N^2$. Two escaping seeds are in the same component if their trajectories meet, possibly at unequal times. For each finite list of seeds, once $B$ covers all their finite initial paths to meetings and all bounded orbits on the list, exit labels agree precisely for the escaping seeds that meet. The cost of adding seeds above any cutoff $K$ is at most $1/K$, proving the claim. Merging all exits instead keeps just the least escaping seed if one exists.

## Trying to bound the value without following the paths

Assign nonnegative prices $u$ to interior and boundary vertices, requiring $u(n)\ge1/n^2$ for $n\in P$. Charge at most once per nonzero target:

$$D_B(u)=\sum_{z\in[1,B]\sqcup Y}\max\big(\{0\}\cup\{u(x)-u(z):f(x)=z\}\big).$$

This is itself a maximum basis score: on each target line supply a blank of score zero and a copy of its unit vector for each incoming edge, scored by the price drop. Coincident sites attain this score. Moving the columns cannot reduce it: the deterministic maximizing basis has mean-zero added weight, or just repeat it in all colors in a single nonzero sector.

The best unrestricted bound is exact:

$$F_B(P)=\min_u\left(\sum_{y\in Y}u(y)+D_B(u)\right). \tag{3}$$

For each reached boundary label take the path from its least probe. Their nonzero targets are distinct even across paths, since a meeting forces the same exit. Sum the price drops and the endpoint prices. For equality give each boundary label and its entire basin price $m_y^{-2}$, and nonexiting vertices price 1. This optimizer uses the very information sought.

More precisely, a certificate of cost below $1/N^2$ for a probe $N$ already supplies a finite forward-invariant set containing $N$, allowing termination. In the interval from the largest boundary price (or zero) to $u(N)$ remove the intervals $(u(f(x)),u(x)]$ of positive drops to nonzero targets. For each target the intervals are nested, so the removed length is at most $D_B(u)$. Some threshold remains strictly above the boundary prices. Its upper level set contains $N$ and cannot be left except to zero.

## A sharp arithmetic obstruction on a terminating seed

Allow arbitrary ceiling-dependent prices, subject only to

$$u(cm)=G(m)+d_c\qquad(c\in\{6,28,8,168\},\ m\text{ odd},\ cm\le B). \tag{4}$$

The offsets are constant in $m$ and the equalities must be consistent wherever they overlap. In particular $168=8\cdot21$ imposes $G(21m)-G(m)=d_{168}-d_8$ in range. This includes every feasible constant plus a sum of fixed weights times prime exponents, but does not require additivity in the other primes. Unlike a [one-step obstruction to height descent][height], (3) permits unfavorable edges and pays for their total cost.

**Claim.** For every $B\ge504$ and every grouping of the exits, the cost in (3) is at least $u(504)$ under (4). In fact the same argument works for every $168m_0\le B$ with $m_0>1$ odd.

Start with $m_0=3$. Recursively set $m_{j+1}=s(c_jm_j)/c_j$ by this rule for $m=m_j$:

| Condition | $c_j$ | Reason the next quotient is odd and integral |
|---|---:|---|
| $v_3(m)$ even | 6 | $4\mid\sigma(3m)$, so $12\mid\sigma(6m)$ |
| $v_3(m)$ odd, $v_7(m)$ even | 28 | $8\mid\sigma(7m)$, so $56\mid\sigma(28m)$ |
| both odd | 8 | $32\mid\sigma(m)$, so $16\mid\sigma(8m)$ |

For an odd exponent $a$, $p+1\mid\sigma(p^a)$; use multiplicativity and subtract the odd $m$ after division. Each $c_jm_j$ is a proper multiple of 6 or 28, both perfect, so $m_{j+1}>m_j$. These are **auxiliary quotients**, not an aliquot trajectory.

Take the first $i$ with $168m_i\le B<168m_{i+1}$. For $j<i$ select the genuine edges $c_jm_j\to c_jm_{j+1}$. For the last edge use **$168m_i$**, not the next switched multiplier at a target crossing. Its source is inside and its true output satisfies

$$Y_*=s(168m_i)\ge(168/c_i)s(c_i m_i)=168m_{i+1}>B,$$

by scaling proper divisors. Earlier targets are inside and distinct: the three multipliers have different 2-adic valuations, and the odd quotients strictly increase. Sources are distinct too. Writing $y$ for the label of $Y_*$, the signed drops sum to

$$\sum_{j<i}(G(m_j)-G(m_{j+1}))+G(m_i)+d_{168}-u(y)=u(504)-u(y).$$

Taking positive parts and adding boundary prices proves the claim. In particular the product of the true output/input ratios is exactly $Y_*/504$: **all prime-exponent changes balance simultaneously**. Yet the first two selected edges for large $B$ are $84\to140$ and $30\to42$. They do not join.

The actual path is

```text
504 → 1056 → 1968 → 3240 → 7650 → 14112 → 32571 → 27333 → 12161 → 1 → 0.
```

For $P=\{504\}$ and $B\ge32571$, merge the exits into one. The exact value is zero. The minimum under (4) is **exactly $1/504^2$**, attained by that constant price. No other seed's behavior is assumed. At $B=32571$ the selected last edge is $23688\to51192$. [Finite tests](../tests/test_scored_survival.py) check the example and the boundary coordinates at $B=60$, not the general theorem.

## Can monotone prices use a fixed window instead?

For all probes, fix $d\ge0$ and $q\ge1$. On windows $(x,s(x),\ldots,s^d(x))$ wholly in $[1,B]$, let $u(x)$ be coordinatewise nonincreasing in the window within each residue vector modulo $q$. Allow the functions to depend on $B$. Even these prices cannot make (3) tend to zero.

For all sufficiently large $k$ choose $x_k\in[100^k,2\cdot100^k]$ whose first $d+2$ terms are divisible by $D=q\prod_{p\le\sqrt k}p$. To do this append $d+1$ primes, the first $-1\bmod D$ and each next $-1$ modulo the preceding prime squared. By [Linnik's least-prime theorem][linnik] they can be chosen with $\log(D\prod p_j^2)=O_{d,q}(\sqrt k\log k)=o(k)$. They are distinct and coprime to $D$. CRT gives a multiple of $D$ in the interval divisible by each appended prime exactly once. If $D\mid n$ and the first $h\ge1$ appended primes have exponent one in $n$, then $\prod_{j=1}^h(p_j+1)\mid\sigma(n)$. Thus $D$ and each of the first $h-1$ prime squares divide $\sigma(n)$. Subtracting $n$ preserves divisibility by $D$ and those $h-1$ exact exponents, as in the [finite supplier argument](GLOBAL.md).

At every required source $n$,

$$\tfrac15\log k\le s(n)/n\le5\log k.$$

Indeed $\log n=O_d(k)$ by $s(n)\le n\log n$ for this fixed depth. Mertens' product theorem bounds $\sigma(n)/n$ below by $\prod_{p\le\sqrt k}(1+1/p)\sim e^\gamma\log k/(2\zeta(2))$ and above by $\prod_{p\le k^2}(1-1/p)^{-1}$ times $\exp(O_d(1/k))$ from the remaining prime divisors.

Consequently the window starting at $s(x_k)$ exceeds the one at $x_{k+1}$ in every coordinate: for each $0\le j\le d$ the extra factor of order $\log k$ beats the fixed comparison constants. All residues agree. Thus $u(s(x_k))\le u(x_{k+1})$ whenever both windows fit. The targets $s(x_k)$ strictly increase by the same ratio bounds and the scale factor 100.

Start at a fixed sufficiently large $k_0$. Charge $x_k\to s(x_k)$ and compare to $x_{k+1}$ until the first $k$ whose window at $s(x_k)$ exceeds $B$ somewhere. Its source is still inside by the previous comparison, for all large $B$. Finish along the actual increasing steps from $x_k$ to the exit. All charged targets are distinct, so (3)'s cost is at least $1/x_{k_0}^2$. The comparisons, not the map, allowed switching between paths.

**Stopping point.** The exterior calculation preserves exact successor selection, including mergers, with a uniform error bound. The attempted upper estimates lose the requirement that the endpoint of one step be the input of the next. Neither a vanishing bound for the unrestricted minimum nor a positive lower bound for it on an unresolved seed was obtained. The obstructions concern the stated classes of prices, not every use of exterior algebra.

[ATG]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L7399-L7479
[height]: https://github.com/q5m-ai/aliquot/issues/47
[linnik]: https://arxiv.org/abs/0906.2749
