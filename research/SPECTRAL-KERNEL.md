# Can the whole spectral graph detect an escaping component?

**The closed graph in the measurements below does not determine whether the bounded kernel is zero.** Write $s(n)=\sigma(n)-n$ for the sum of proper divisors. Even with every modulus, every real Mellin frequency and the real step ratio, the positive integer pairs occurring with their actual ratio in the closure are exactly

$$a\longrightarrow k\sigma(a)-a,\qquad k=1,2,3,\ldots\quad (k\sigma(a)>a).$$

The true map takes only $k=1$. For example the closure sees $6\to18$, though $s(6)=6$. This matters even after testing the whole map rather than individual steps of one orbit:

- There are two single-valued maps with **the same closed measured graph as $s$**. Every orbit of one terminates or repeats; the other has an escaping orbit.
- Both can agree with $s$ on any prescribed finite set, on all primes and off a set with $O(\log X)$ members through $X$. For each fixed depth the three trajectories agree through that depth for a density-one set of starts.
- A uniform lower bound for the spectral defect holds on the continuous tests for **all three maps**. It cannot be transferred to arbitrary bounded functions by approximation on finite sets.

Neither comparison map is being offered as the aliquot map. This is an obstruction to a proposed spectral proof, not a resolution of Catalan–Dickson.

## Which kernel and which tests?

Fix a unit complex number $\lambda$ that is not a root of unity. For a map $T$ on positive integers with zero terminal, put

$$D_T f(n)=f(T(n))-\lambda f(n),\qquad f(0)=0.$$

A solution of $D_Tf=0$ vanishes on every terminating or eventually periodic orbit. Conversely, given a ray of distinct positive terms $n_j$, put $f(x)=\lambda^{j-i}$ if $T^i(x)=n_j$ and zero if there is no meeting. Each further step after a meeting increases both indices equally; distinctness makes this well-defined. Thus the two comparison maps have opposite answers for the **bounded** kernel, without assumptions on hypothetical escaping aliquot orbits.

Give each positive integer the marks

$$\beta(n)=\left((n\bmod m)_{m\ge1},\ (n^{it})_{t\in\mathbb R}\right)$$

with the product topology (a neighborhood tests finitely many coordinates). Give zero an isolated mark. Take the closure of the triples $(\beta(n),\beta(T(n)),T(n)/n)$, compactifying the ratio by adding $+\infty$. By a continuous test on the marks we mean a function extending continuously over their compact closure. This keeps the *joint* endpoints, not just their separate distributions. Equality of the closures implies equality of all supremum norms on these triples of continuous tests, including $\|D_T g\|_\infty$ for any $g$ continuous in the marks. It does **not** say the operators agree pointwise, or that one has the graph of the composition by composing these closures.

**What the arithmetic tensor curve contributes, conditionally.** By [Paper II, harmonic realization][II], normalized time $U(u)=e^{-u/2}D_{(u,1)}$ on one-forms has pure point spectrum: the time eigenvectors span densely over the tower. Here $D_{(u,1)}$ denotes the paper's motion, not the defect above. [Paper IV, absolute kernels][IV] and its [cohomology theorem][powers] identify the mixed part of a degree-two absolute class on the square with a trace-class operator $A$. Consequently the normalized time reading

$$\operatorname{Tr}(A U(\log n))=\sum_t\operatorname{Tr}(A P_t)n^{it}$$

is continuous in these marks, **not just for finite sums**. Here $P_t$ is the time spectral projection. The absolute coefficient sum is at most $\|A\|_1$ by testing against finite phase-weighted sums of orthogonal projections. Products and uniform limits of these readings, with any fixed residue tests, are covered. The arithmetic argument below is independent of the announced results. This application concerns normalized time readings, not arbitrary uses of the curve or extra labels encoding the individual input.

## Exactly which integer edges survive closure?

Suppose $(\beta(a),\beta(b),b/a)$ occurs in the closure for $s$, with $a,b>0$. Test input residues modulo $p^{v_p(a)+1}$ for all $p\mid a$. Every matching input $n$ has $a\mid n$ and $\gcd(a,n/a)=1$, so $\sigma(a)\mid\sigma(n)=n+s(n)$. Testing both endpoint residues also modulo $\sigma(a)$ gives $\sigma(a)\mid a+b$. We only characterize triples with the displayed ratio, not the boundary values zero or infinity.

Conversely let $b=k\sigma(a)-a>0$. We can approximate the triple at $a,b$ arbitrarily far out **even after deleting any source set with $O(\log X)$ members through $X$**. Fix finitely many frequencies and a common modulus $M$. Put $E=2M$. Use distinct fresh primes $p\equiv1\pmod M$ away from $a$ to build $D$ with

$$D\equiv1,\qquad \sigma(D)\equiv k\pmod M,\qquad \sigma(D)/D\ \text{arbitrarily close to } k.$$

Use one arbitrarily large prime with a positive exponent $e\equiv k-1\pmod M$, and the others to exponent $E$. The first factor changes the ratio by arbitrarily little; each other factor contributes $1+1/p+O(1/p^2)$. The divergent reciprocal prime sum in the progression and arbitrarily small increments give the target (for $k=1$ no extra factors are needed).

Now take $n=aDq^E$ with a fresh prime $q\equiv1\pmod M$. Choose all $(D q^E)^{it}$ close to 1. Indeed there are arbitrarily large positive $v$ with all $e^{itv}$ close to 1 by simultaneous recurrence on a finite torus. Around $\log q=(v-\log D)/E$ a fixed sufficiently short open interval works. The prime number theorem in this fixed progression supplies $\gg Q/\log Q$ choices at scale $Q$ in each such interval, more than the deleted $O(\log(aDQ^E))$ for large $Q$. Thus $n\equiv a$, $s(n)\equiv b\pmod M$ and

$$\frac{s(n)}{n}=\frac{\sigma(a)}a\frac{\sigma(D)}D\frac{\sigma(q^E)}{q^E}-1$$

is as close as desired to $b/a$. The latter and the input phases give the output phases as well. The only zero output is kept separately at 1.

Hence any map choosing these positive edges, keeping $1\to0$ and changing only so sparse a set of sources has exactly the same closure: unmodified witnesses approximate every original triple, and each added triple already lies in the original closure.

## Why the extra choices really change the infinite problem

Call a positive jump $x\to y$ allowed if $y\equiv-x\pmod{\sigma(x)}$. We need an exit from *every* integer, not just a choice supporting growth.

**Routing lemma.** From any composite $x$ a finite sequence of allowed jumps can reach a prime. Every new vertex can be chosen above any bound given before that jump. Intermediate vertices can be taken composite.

Write $S$ for the original prime support. Choose $L$ divisible by every $p(p-1)$ for $p\in S$, larger than all original exponents and than $2+v_p(\sigma(d))$ for all $p\in S$ and all divisors $d$ of the original input. Keep a set of unreleased primes with product of original prime powers $D$. Write $B$ for the product of the remaining primes of $S$ to power $L$. Then $\sigma(B)\equiv1\pmod p$ for every $p\in S$: at base $p$ this is immediate; at another base use $p\mid L$ if the base is 1 modulo $p$, and $(p-1)\mid L$ otherwise. Keep the current value in the form $z=DBu$ with $u=1$ initially or a fresh odd prime larger than $\sigma(DB)$ and all primes of $S$. For released primes require $v_p(\sigma(z))\le L$.

With $D,B$ unchanged a jump to $DBw$ asks exactly for

$$w\equiv-u\pmod H,\qquad H=\frac{\sigma(z)}{\gcd(\sigma(z),DB)}.$$

This is a unit class since $u$ is 1 or a prime exceeding $\sigma(DB)$ with $u\nmid u+1$. The modulus avoids the released primes. Require also $w\equiv1$ modulo each released odd prime and modulo 4 if 2 is released. Dirichlet gives an arbitrarily large prime $w$, and the condition for released primes persists by the choice of $L$.

If $D>1$, some $p^e\Vert D$ has $v_p(\sigma(D))\le e$ for odd $p$, or $v_2(\sigma(D))<e$ for $p=2$. Otherwise $D\prod_{p\mid D,\ p>2}p$ divides $\sigma(D)$, impossible since for $D$ with an odd factor

$$\frac{\sigma(D)}D<\prod_{p\mid D}\frac p{p-1}\le\prod_{p\mid D,\ p>2}p,$$

and for a power of two the divisor sum is odd. This is the [weak-prime argument](RESIDUE-EXCURSIONS.md), now used to move between integer vertices.

In one unchanged-core jump arrange $w\equiv1\pmod p$ for the chosen odd prime, or $w\equiv1\pmod4$ for 2. If $p\nmid H$ this is free. Otherwise $v_p(\sigma(z))>e$, so the bound on $v_p(\sigma(D))$ and the unit $\sigma(B)$ force $p\mid\sigma(u)$, or $4\mid\sigma(u)$ for 2. Thus $u$ is prime, and $-u$ is already 1 modulo the requested prime or 4. The congruences are compatible. Now $v_p(\sigma(DBw))\le e$.

Release $p$: replace $D,B$ by $D/p^e,Bp^L$. In the congruence for the next prime the old and new cores have the same gcd with the current divisor sum, since only the exponent at $p$ changed and both exponents cover its valuation. After cancellation the two coefficients are units modulo the reduced modulus. This modulus avoids all released primes including $p$. The same additional prime conditions are available and restore the invariant. Each release removes one prime from $D$.

Eventually $D=1$. For the current $z=Bu$ we have $\gcd(z,\sigma(z))=1$ if $z$ is odd, and otherwise the gcd is 2 with $v_2(\sigma(z))=1$. In the first case jump straight to a large prime by Dirichlet. In the second put $h=\sigma(z)/2$. Choose $a+1$ an odd prime larger than every prime factor of $h$. Then $C=2^{a+1}-1$ is coprime to $h$ by multiplicative order. Jump to $2^a w$ using a large prime

$$2^{a-1}w\equiv-z/2\pmod h,\qquad w\equiv-1\pmod C.$$

Next jump to $2^a r^2$, choosing a large prime $r$ with $r^2\equiv-w\pmod{C(w+1)}$. Every odd prime of this modulus divides $w+1$, so the root 1 lifts from that prime. At the full 2-part the root 1 already works. CRT and Dirichlet apply. Now $2^a r^2$ is coprime to its divisor sum $C(r^2+r+1)$ since $r>C$. Jump to a prime. This proves the lemma.

## Two sparse modifications

Preserve the prescribed finite edges, $1\to0$, and the rule that every prime maps to 1. Require the $j$-th changed source to exceed a threshold $B_j\ge2^j$, to be chosen below.

**Returning map.** First complete the finitely many open ends of the prescribed finite graph. Thereafter start at the least unassigned composite. In either case follow true edges, fixing them, until reaching an assigned vertex, a repeat, zero, or a new composite above the next threshold. An infinite distinct path leaves every finite interval, so the stage is finite. In the last case use the routing lemma. At each jump choose the new vertex above every vertex in the finite construction so far, above the true output and above the threshold for the following change. No intermediate composite has already been assigned. The final prime maps to 1. After completing the initial ends, every subsequent stage joins a resolved path, closes a cycle or terminates. This defines the map everywhere without revising earlier choices.

**Escaping map.** Start at a fresh even composite above $B_1$ and the prescribed inputs. Repeatedly take an even output $y=2k\sigma(x)-x$ with $k$ large enough to exceed both $x$ and the next threshold. Leave all other edges alone.

**Fixed-horizon agreement.** For any fixed $i\ge0$ and $M\ge2$, almost every start has a positive $i$-th term with $s^i(n)\equiv(-1)^i n\pmod M$. Here is a short proof using the [small-prime persistence idea](ANCESTRY-BARRIER.md). Induct on $i$, starting at zero. Choose finitely many primes $p\equiv-1\pmod M$; by CRT the density of integers with none of them to exact exponent one is $\prod_p(1-1/p+1/p^2)$, which can be made arbitrarily small. Apply the induction hypothesis modulo $M\prod_p p^2$. Any selected prime dividing $n$ exactly once also divides $s^i(n)$ exactly once. This forces $M\mid\sigma(s^i(n))$ and a positive next term, proving the induction step.

Thus $X^{-1}\#\{n\le X:s^i(n)=m\}\le1/M+o(1)$ uniformly in positive $m$. Send $M$ to infinity. Choose $B_j$ so that for $m>B_j$ this fraction is at most $2^{-j}$ for **every** $X$ and every $i\le j$: handle finitely many small $X$ by taking $B_j$ above all their outputs. For fixed horizon $h$ the fraction of starts reaching a changed source of index $j\ge J>h$ by depth $h$ along the true path is at most $(h+1)\sum_{j\ge J}2^{-j}$. The first finitely many changed sources have finite inverse trees to this depth: $s(n)=m>1$ forces $n\le m^2$ and only composites are changed. Before the first change one follows the true path. Let $X$ then $J$ tend to infinity. At each fixed horizon the normalized averages of any bounded test of the window therefore differ by $o(1)$, stopping at zero in all cases.

## The missing estimate

For any of the three maps put $\delta=\|D_Tg\|_\infty$ with $g$ continuous in the marks and $g(0)=0$. Since $\sigma(1)=1$, the closure contains $1\to a$ for **every** positive $a$, while the actual graph contains $1\to0$. Continuity gives

$$|g(a)-\lambda g(1)|\le\delta,\qquad |g(1)|\le\delta,\qquad \boxed{\|g\|_\infty\le2\|D_Tg\|_\infty}.$$

This puts a restriction on **every** bounded solution $f$, without assuming it is continuous. If $\epsilon=\|f-g\|_\infty$, then $\delta\le2\epsilon$ and $|f(a)-\lambda g(1)|\le3\epsilon$ for all $a>0$. On the forward path of any nonzero value $f(x)$ the values are dense in the circle of radius $|f(x)|$, since $\lambda$ has infinite order. Hence $\|f\|_\infty+|g(1)|\le3\epsilon$. In particular a norm-one solution cannot be uniformly approximated to error less than $1/3$ by any of these tests.

Even the map **known to escape** has this bound. Yet periodic functions on the positive integers interpolate arbitrary finite assignments without increasing the sup norm. And [Paper IV's faithfulness theorem][faithful], applied to $\sum_j c_j n_j^{-1/2}\delta_{(\log n_j,1)}$, makes the normalized motions at distinct integers linearly independent. By finite-dimensional duality, finite-rank trace readings also interpolate finite values, without a norm guarantee. Pointwise approximation does not preserve a lower bound on the supremum of the defect.

For a precise contrast, at a fixed seed $N$ put

$$d_T(N)=\inf_{g}\sup_{n\ge1}\frac{|D_Tg(n)|}{n},$$

where $g$ is periodic on positive integers, $g(0)=0$, $g(N)=1$ and $\|g\|_\infty\le1$. This time $d_T(N)=0$ **exactly** for escape from $N$. On escape interpolate the bounded solution above at $N$ and both ends of every edge with source at most $X$; the remaining weighted defect is at most $2/X$. In the other direction a sequence with weighted defects tending to zero has a pointwise convergent subsequence by diagonal extraction. The limit solves the exact equation and is still 1 at $N$.

This last equivalence supplies no positive lower bound. The true $s(a)$ for $a>1$ is recoverable as the **least** positive allowed output. What the uniform spectral tests and fixed-depth averages do not enforce is that the map *selects* that output on every step of a fixed seed's trajectory. I have no proof of $d_s(N)>0$ for every $N$ or of its vanishing for any one $N$.

[II]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/II/paper.tex#L21901-L21917
[powers]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/IV/paper.tex#L11641-L11673
[IV]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/IV/paper.tex#L2995-L3016
[faithful]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/IV/paper.tex#L2736-L2777
