# Which part of an aliquot record has to be regenerated?

**Fixed-seed deduction.** Up to a total error of $O(\log\log M)$ in the log of a record $M$, we can discard every prime-power level the first time it occurs at a record-producing source. The resulting record gains must use **already seen powers**. This does not mean the factors of the divisor sum that keep those powers in place have been seen before.

**Test of that distinction.** In three consecutive record sources on one actual orbit, the old factor 12 persists while **both** other primes change, with just one factor of 3 supplied at each step. For this two-prime pattern the recent supplying primes alone would determine the entire late cofactor, not just its residue. We use this to construct an infinite list passing all finite local prime tests but with **no positive integer realization of any infinite tail**, even ignoring primality of the partners. Only the claim about arbitrarily long *actual* prefixes of this list assumes Dickson's prime-tuples conjecture. We have not excluded every list or resolved Catalan–Dickson.

## Removing new contributions on one orbit

Let $n_0=N>0$, $n_{i+1}=s(n_i)=\sigma(n_i)-n_i$ until termination, and $M_i=\max_{j\le i} n_j$. Use only steps with $M_{i+1}>M_i$, calling $n_i$ the source of the record. Before such a step let $L$ be the lcm of the **earlier record sources** (initially 1). Put

$$D=\gcd(n_i,L),\qquad L'=\operatorname{lcm}(n_i,L),\qquad
G_i=\log\max\left(1,\frac{n_i}{M_i}\frac{s(D)}{D}\right).$$

Thus $G_i$ keeps just the reciprocal divisors $1/d$ with $1<d\mid D$ from $s(n_i)/n_i$. It credits only the part above the previous record. Set $G_i=0$ on other steps and leave $L$ unchanged there. If $L_h$ denotes the lcm after processing steps $i<h$, then

$$0\le \log(M_h/N)-\sum_{i<h}G_i\le 2\log\frac{\sigma(L_h)}{L_h}. \tag{1}$$

In fact for $c=n_i/M_i\le1$ the function $t\mapsto\log\max(1,c(e^t-1))$ is nondecreasing and 2-Lipschitz: on the increasing branch $e^t\ge2$. Apply this with $t=\log I(n_i)$ and $\log I(D)$, where $I(n)=\sigma(n)/n$. Prime by prime, $I(n_i)I(L)=I(D)I(L')$ since taking minimum and maximum just reorders two exponents. This telescopes to (1), **without** requiring $D$ to be coprime to $n_i/D$.

All primes in $L_h$ are at most $M_h$, so $I(L_h)\le\prod_{p\le M_h}(1-1/p)^{-1}=O(\log(2M_h))$ by Mertens' theorem. Thus on an escape the sum of the $G_i$ would be asymptotic to $\log M_h$. In particular the old part must itself be abundant on infinitely many record sources. This refines the [prime reuse argument](ALPOGE-RECORD-HEIGHT.md): it is the part assembled from old powers that matters, not necessarily a single previously seen divisor or a whole earlier term.

## Can an old abundant part keep being paid for by new primes?

Take the old part to be 12. In the [Hecke calculation](LANGLANDS-ALIQUOT.md) this part alone contributes $\tau(B_{12})=4/3$ to the multiplier at every multiple of 12. But $3\nmid\sigma(12)=28$, so retaining 3 needs help. At a source $12u$ with $\gcd(u,6)=1$ write $u'=s(12u)/12$, not necessarily integral. Then

$$u'=\frac{7\sigma(u)}3-u=\frac{4u+7s(u)}3.$$

If $u$ is prime, $u'+7=4(u+7)/3$: every such step spends one power of 3 from $u+7$. This rules out an infinite prime run from **any** fixed $u$. Now take two primes

$$u=rx,\qquad r\equiv5\pmod{27},\qquad x\equiv1\pmod9.$$

Exactly one power of 3 divides $(r+1)(x+1)$, and it all comes from $r+1$. Yet

$$u'=F_r(u)=A(r)\frac{u}{r}+B(r),\qquad
 A(r)=\frac{4r+7}{3}\equiv0\pmod9,\qquad B(r)=\frac{7(r+1)}{3}\equiv5\pmod9. \tag{2}$$

Both $u,u'$ are odd and $5\bmod9$, so $v_3(u+7)=v_3(u'+7)=1$. In fact the slope $A(r)/r$ is **divisible by 9 in $\mathbb Z_3$**, rather than having denominator 3. There is no cumulative 3-adic integrality cost in this branch. The real multiplier is

$$\frac{u'}{u}=\frac43+\frac73\left(\frac1r+\frac1x+\frac1{rx}\right).$$

Here are three actual sources and the last output, after division by 12:

$$10589\cdot19\ \longrightarrow\ 113\cdot2593\ \longrightarrow\ 5\cdot79399\ \longrightarrow\ 5\cdot131\cdot1091.$$

The first three cofactors are pairwise coprime. Starting here, both later record sources have $D=12$ in (1) and $G_i=\log(4/3)$. The last output is **not** another source of the displayed two-prime type. Merely continuing (2) with a composite partner would replace its actual divisor sum by the wrong one.

## Recovering a full integer from the recent supplying primes

Consider **any** list of primes $r_i\equiv5\bmod27$, possibly repeated. Write $A_i=A(r_i)$, $B_i=B(r_i)$. Put $k_i=\lfloor 3i/4\rfloor$ and $Q_i=9^{k_i}$. From the last $k_i$ labels before index $i$ calculate

$$c_i=\left[F_{r_{i-1}}\circ\cdots\circ F_{r_{i-k_i}}(0)\right]_{Q_i}, \tag{3}$$

where brackets mean the least nonnegative residue, using modular inverses for the denominators. No starting term is used. For $k_i>0$ we have $c_i\equiv5\pmod9$.

**Recovery.** Suppose on some infinite tail the **formal** equations $x_i=u_i/r_i$, $u_{i+1}=A_i x_i+B_i$ hold with positive integers $u_i,x_i$, even with composite $x_i$. Then $u_i=c_i$ for all sufficiently large $i$.

Indeed, each map multiplies differences by a multiple of 9 in $\mathbb Z_3$. Once $i-k_i$ is in the tail, applying the same $k_i$ maps to $u_{i-k_i}$ and to zero gives $u_i\equiv c_i\pmod{Q_i}$. On the real side the formal ratio in (2) is at most $4/3+(7/3)(1/5+1+1/5)<5$ for $x_i\ge1$. Hence $u_i=O(5^i)$, whereas $Q_i\ge (3\sqrt3)^i/9$ and $3\sqrt3>5$. The congruence becomes equality.

**A converse for genuine two-prime tails.** This list gives such an aliquot orbit starting at some index if and only if

$$\max(r_i,c_i)=O(2^i)\quad\text{and}\quad c_i\text{ is a product of two primes for every sufficiently large }i. \tag{4}$$

Necessity follows from recovery: for prime $x_i\equiv1\bmod9$ we have $x_i\ge19$, so the ratio is at most $4/3+(7/3)(1/5+1/19+1/95)<2$. Conversely $k_{i+1}\le k_i+1$, so the two calculations (3) agree after the next map modulo $Q_{i+1}$: any discarded earlier maps affect the result by a multiple of $Q_{i+1}$. Thus

$$Q_{i+1}\mid r_i c_{i+1}-A_i c_i-r_iB_i.$$

The right side is $O(4^i)$ by (4), hence eventually zero. Now $\gcd(r_i,A_i)=1$ since $r_i\ne7$, so $r_i\mid c_i$. The other factor $x_i=c_i/r_i$ is prime by (4) and is $1\bmod9$, hence distinct from $r_i$. Formula (2) is therefore the actual aliquot step from $12c_i$ to $12c_{i+1}$. This proves the converse. **Finding even one list satisfying (4) would disprove Catalan–Dickson.**

## What passing every finite test misses

To test whether local choices can produce (4), now require distinct $r_i$ with $r_i\nmid A_j$ for $j<i$. Impose $u_0\equiv5\bmod9$ and the formal equations. Integrality of $x_0,\ldots,x_i$ selects exactly one class

$$u_0\equiv b_i\pmod{P_i},\qquad P_i=9\prod_{j=0}^{i}r_j,\qquad 1\le b_i\le P_i.$$

Indeed, start with $b_{-1}=5$, $P_{-1}=9$. On substituting $u_0=b_{i-1}+P_{i-1}t$, the value $u_i$ has integer slope $9\prod_{j<i}A_j$ in $t$, invertible modulo $r_i$. Thus $r_i\mid u_i$ fixes exactly one digit $t\bmod r_i$. Earlier conditions are retained. All $u_j$ remain $5\bmod9$, so all integral $x_j$ are $1\bmod9$.

**One positive integer works for all the integrality conditions if and only if the least representatives $b_i$ eventually stop changing.** They are nondecreasing by nesting, and any common positive solution bounds them. Equivalently, at each sufficiently late step the proposed new prime must divide the actual integer $u_i(b_{i-1})$ obtained from the previous minimum, with no change to the initial value. Even then one needs primality of every partner for (2) to give the actual orbit. In the example the first three minima are $10589,201191,201191$: one zero digit is real, but is not perpetual renewal.

### One schedule that passes every finite local test but cannot lift

**Claim.** The list $10589,113,5$ can be continued by distinct primes as above, of size at most polynomial in $i+1$, so that:

1. For each $h$, the integer linear forms $x_0,\ldots,x_h$ in $t$ at $u_0=b_h+P_ht$ are admissible: for every prime $\ell$ there is a $t$ where **none** vanishes modulo $\ell$.
2. At every $i\ge3$, $r_i\nmid c_i$ in (3).

By recovery, even integrality forever is impossible **starting anywhere** on this schedule, without any initial residue restriction. The polynomial size condition ensures the suppliers eventually grow more slowly than even the minimum $4/3$ per-step growth. The obstruction is not that they outgrow the available integers.

**Consequence conditional on Dickson's prime-tuples conjecture.** For each fixed $h$ there are arbitrarily large actual seeds realizing these $h+1$ sources with all $2(h+1)$ outside primes distinct. The forms have positive slopes, and for $j<k$ the expression for $x_k$ in $x_j$ has positive intercept by (2), so no two forms are proportional. Apply the conjecture to the admissible forms and avoid the finitely many coincidences with each other or the $r_j$. All the steps set records and each source after the first contributes $\log(4/3)$ in (1). This is a conjecture about simultaneous primes, **not** the aliquot conjecture. Unconditionally CRT suffices to avoid any finite set of prime divisors in all the partners, not to make them prime.

### Proof of the claim

Maintain the following stronger local property before choosing $r_i$: separately for every prime $\ell$ there is a solution over $\mathbb Z_\ell$ with $x_0,\ldots,x_{i-1},u_i$ all units. At 3 impose $u_0\equiv5\bmod9$. These are local solutions of the same affine equations, not necessarily the same starting integer. After choosing $r_i$, a local solution with the enlarged list has $u_0\in b_i+P_i\mathbb Z_\ell$ by the same integrality calculation. Its parameter modulo $\ell$ proves admissibility there.

For the starting triple, at $u_0=201191+53845065t$, the four forms $(x_0,x_1,x_2,u_3)$ have constants and slopes

$$ (19,2593,79399,714605),\qquad (5085,635445,19444617,175001553).$$

Each constant is coprime to its slope. For $\ell\ge5$ there are at most four forbidden residues; $t=0$ works at 2 and 3. The three primes also meet the earlier-slope condition.

Now let $i\ge3$ and choose a new prime $r=r_i>7$ in the indicated progression.

* **At $\ell=r$**, exclude the prime factors of $\prod_{j<i}r_j A_j$ and of the numerators of all $F_{r_{i-1}}\circ\cdots\circ F_{r_j}(0)$ for $0\le j<i$. These are positive rationals. Set $x_i=1$ locally and $u_i=r$. Pull back through the earlier affine maps, all invertible over $\mathbb Z_r$. No earlier $u_j$ can vanish modulo $r$, since otherwise a forbidden numerator would vanish. And $u_{i+1}=A(r)+B(r)\equiv14/3\not\equiv0\pmod r$.
* **At $\ell\ne r$**, take a previous local solution. Then $x_i=u_i/r$ is a unit. At 2 the output is odd; at 3 use (2). For $\ell\ge5$ keeping the new output a unit excludes at most two nonzero residues of $r$:
  $$7r^2+(4u_i+7)r+7u_i\not\equiv0\pmod\ell.$$
  This polynomial is nonzero even at 7. We need impose these exclusions only for $\ell\le i+2$ or $\ell\mid\prod_{j<i} r_j A_j$. At any other $\ell\ne r$, all earlier maps are invertible and $x_0,\ldots,x_i,u_{i+1}$ exclude at most $i+2$ inputs in all. Even if $\ell\mid A(r)$, $B(r)$ is a unit there: $B(r)-A(r)=r$ and $r\nmid A(r)$.
* **At the predicted integer**, exclude the prime divisors of $c_i$. This costs only $O(i)$ individual exclusions since $0<c_i<Q_i$. Crucially, (3) is already determined **before** choosing $r_i$.

Without the polynomial size condition this already works by CRT and Dirichlet: for each $\ell\ge5$ at least one reduced class remains. Here are details to keep the sizes small as well.

Set $T=i+C$, $X=T^K$ with sufficiently large fixed integers $K$ and then $C$. Choose each new prime in $(X,2X]$. Earlier $r_j,A_j,B_j$ are $O(T^K)$. Each forbidden numerator has log size $O_K(T\log T)$: clear the earlier denominators by composing the matrices with rows $(A_j,r_jB_j)$ and $(0,r_j)$. Thus only $O_K(T^2\log T)$ individual primes are forbidden. The residue exclusions concern $O_K(T\log T)$ primes. Those above $z=T^4$ remove at most $O_K(T\log T\,(X/z+1))$ integers in the interval.

For the remaining exclusions use the [fundamental lemma of sieve theory, Corollary 19][sieve] on primes $r\equiv5\bmod27$ in the interval. If $\nu(\ell)\le2$ reduced classes are excluded at $5\le\ell\le z$, the multiplicative sieve density is $g(\ell)=\nu(\ell)/(\ell-1)$, zero otherwise. The product of $(1-g(\ell))^{-1}$ over $w\le\ell\le z$ is $\ll(\log z/\log w)^2$ for $2\le w\le z$ by Mertens, since $(1-2/(\ell-1))^{-1}=(1-1/\ell)^{-2}(1+O(1/\ell^2))$. With level $D=X^{1/3}$, the sieve parameter $\log D/\log z=K/12$ can be fixed sufficiently large for a positive lower bound.

For clarity, write $E(m)$ for the largest error over reduced classes modulo $m$ in counting these interval primes **before** any congruence conditions, against $(\operatorname{Li}(2X)-\operatorname{Li}(X))/\varphi(m)$. For squarefree $d\le D$ formed from the sieving primes the remainder is bounded by $2^{\omega(d)}E(27d)$, by CRT. [Bombieri–Vinogradov, Theorem 17][bv] gives $\sum_{d\le D}E(27d)\ll_A X/(\log X)^A$ for arbitrary fixed $A$ (the prime-counting version follows by partial summation and removal of prime powers). Also $E(27d)\ll X\log X/d$ trivially. Cauchy–Schwarz and $\sum_{d\le D}4^{\omega(d)}/d\ll(\log X)^4$ by the Euler product make the total remainder $o(X/(\log X)^3)$. The sieve therefore leaves $\gg X/(\log X)^3$ primes, more than all the losses above. This completes the induction.

## The remaining arithmetic problem

The supply of 3 can be exact, with no large initial reserve and no repeated outside prime. But for a genuine infinite run, $c_i$ would eventually have to have **exactly one** prime factor $5\bmod27$ and a prime partner $1\bmod9$. There is then no freedom to sieve among many candidates for $r_i$. The construction uses that freedom precisely to avoid the required divisor. Nothing proves that the forced choice eventually fails for every list, or continues forever for one. Even excluding all these lists would leave other ways of paying for the old record gains in (1), including disappearing and returning factors. No bound on that sum for an arbitrary seed is proved here.

[Following up with the extended Riemann hypothesis](SUPPLIER-PRIME-APPROXIMATION.md) tests whether prime distribution in the required progressions can turn these separate local solutions into one orbit. Even small relative errors combined with increasingly precise local agreement can produce unbounded errors on the second iterate.

[Exact checks](../tests/test_twelve_supplier_renewal.py) concern the finite orbit and residue arithmetic, not the sieve, Dickson's conjecture or any infinite orbit. This is an unformalized argument for review.

[sieve]: https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/
[bv]: https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/
