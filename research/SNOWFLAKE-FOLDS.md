# Can an aliquot sequence escape by swapping one fold at a time?

In [Ryan Moulton's snowflake lesson](https://moultano.wordpress.com/2026/05/01/cutting-snowflakes-and-prime-factorization/), a six-point cut needs **twelve layers**: two half-folds and a three-way fold, in any order. Use the *layer count*, not the number of tips, as the integer. Keeping some of the prime folds gives a partial recipe. If order does not matter and identical folds are interchangeable, the partial recipes are exactly the divisors. For 12 the incomplete recipes give stacks of $1,2,3,4,6$ layers. Stacking one of each gives $16=s(12)$, where $s(n)=\sigma(n)-n$ is the sum of the proper positive divisors. Restacking is our arithmetic operation, not another physical cut from the article.

**What survives the restacking?** Suppose no prime fold is repeated in $n$, and the largest is a prime $q>3$. Then that fold *must* disappear: $\sigma(n)=\prod_{r\mid n,\ r\ \mathrm{prime}}(r+1)$, and none of those factors is divisible by $q$. For $r<q$ we have $r+1<q$; for $r=q$ the factor is $q+1$. Thus $q\nmid s(n)$. For example, $30=6\cdot5\to42=6\cdot7\to54=6\cdot3^2$: first the 5 goes, then the 7. Repeated folds matter: $140=2^2\cdot5\cdot7\to196=2^2\cdot7^2$ actually *gains* a 7. The $2^2$ block gives $7\mid\sigma(140)=336$, and subtracting 140 leaves a multiple of $7^2$.

## A restriction on a whole orbit

For an edge $n\to m=s(n)>0$, the common folds make $d=\gcd(n,m)$. Call the edge a **single swap** if $n=dp$ and $m=dq$ for distinct primes $p,q$: it deletes one copy and inserts one copy. Either prime may also divide $d$.

**Theorem.** An orbit that neither terminates nor repeats cannot eventually consist entirely of single swaps. In particular, if its number of prime folds (counting multiplicity) is eventually constant, infinitely many steps must replace **at least two folds at once**. Neither the prime labels nor the common part $d$ need be fixed in advance.

This differs from the [theorem on infinitely many distinct losing primes](PRIME-EXPONENT-LOSSES.md): losing a different prime at every single swap could meet that requirement. The argument below is a paper proof, not a numerical inference or a claim of historical priority.

**1. Which folds would have to stay?** Suppose there were a nonrepeating positive tail of single swaps, with removed and inserted primes $p_i,q_i$. Its fold count $K=\Omega(n_i)$ is constant. Write $I(n)=\sigma(n)/n$. If $n>1$ has at most $K$ folds and least prime $l$, then

$$1<I(n)=\prod_{r^e\parallel n}(1+1/r+\cdots+1/r^e)\le (1-1/l)^{-K}.$$

For fixed $K$, *each specified value* of $I$ occurs for only finitely many integers with at most $K$ folds. Indeed, a value greater than 1 bounds $l$ by the displayed inequality. Its exponent $e$ has at most $K$ choices. Remove that entire prime power: by multiplicativity the remaining abundancy is specified and the fold count bound is smaller. Induction ends at $I(1)=1$, attained only by 1.

Now $q_i/p_i=I(n_i)-1<2^K$. On any subsequence with bounded $p_i$, both primes would be bounded, leaving finitely many abundancies and hence finitely many possible terms. The terms never repeat, so $p_i\to\infty$. Each fixed prime's exponent therefore stabilizes: eventually it can only increase, and it is at most $K$. At most $K$ primes have positive eventual exponents. Let $D$ be the product of their eventual powers. On a tail $n_i=D u_i$, with $\gcd(D,u_i)=1$, and $u_i$ has exactly $k=K-\Omega(D)\ge1$ folds (otherwise the terms would be constant). Its least prime $L_i$ tends to infinity: below any fixed bound all exponents have stabilized.

**2. Look when the smallest moving fold disappears.** Since $L_i\to\infty$, arbitrarily late steps have $L_{i+1}>L_i$. On such a step the deleted prime must be $p=L_i$, and it occurs only once: a second copy would keep the minimum from rising. Write $n_i=Dpv$. All primes of $v$ exceed $p$, and the single swap keeps **all** of $v$ in $n_{i+1}=Dq_i v$. Hence

$$v\mid n_i+n_{i+1}=\sigma(n_i)=\sigma(D)(p+1)\sigma(v).$$

Take $p>\max(2,\sigma(D))$. No prime of $v$ can divide $\sigma(D)$, or $p+1$ (an even composite whose prime factors are all less than $p$). Thus $v\mid\sigma(v)$. If $k\ge2$, then $v>1$ and the bound in step 1 gives

$$1<\sigma(v)/v\le(1-1/p)^{-K}<2$$

for all sufficiently large $p$. There is no integer strictly between 1 and 2. So retaining every other moving fold is impossible.

**3. One moving fold does not suffice either.** If $k=1$, every late term is $D x_i$ with $x_i$ prime and coprime to $D$. For $D=1$ the term is prime and maps to 1. Otherwise $s(D)>0$, and multiplicativity gives

$$D x_{i+1}=s(D)x_i+\sigma(D).$$

Choose a late prime $x_i$ not dividing $D\,s(D)$. Modulo this prime the affine map on the right, divided by $D$, is a permutation. Starting at residue zero it must return to zero after a positive number of steps. The later prime cofactor is then divisible by $x_i$, so must *equal* $x_i$, repeating an orbit value. This is the [fixed-core affine argument](RECOVERY.md#proposition-p--periodic-fixed-core-schedules-cannot-escape); the smallest-fold argument explains why that case is unavoidable here. ∎

**Even when the fold count varies.** On an escaping orbit every step inserts at least one fold: $m=s(n)$ cannot divide $n$, since $m=n$ repeats, $m=1$ terminates, and a proper divisor $m>1$ together with 1 would already sum to more than $m$. If all sufficiently late steps deleted at most one fold, the fold count would thus be nondecreasing. It cannot stabilize, because then every late step would be a single swap. Consequently **either $\Omega(n_i)\to\infty$, or infinitely many steps delete at least two folds**. This does not say those steps decrease the integer.

## Where the argument stops

For example, an infinite run at [six times two distinct primes](SIX-SEMIPRIME-RETURNS.md), $6r_i t_i$ with $3<r_i<t_i$, would grow strictly (every multiple of 6 above 6 is abundant). So infinitely often *neither* cofactor prime could be retained. This implication in that family also follows from the earlier note's larger-prime loss and its bound on runs keeping the smaller prime.

Such a two-fold change is not itself a way out of the family:

$$2418=6\cdot13\cdot31\quad\longrightarrow\quad2958=6\cdot17\cdot29.$$

Both cofactor primes vanish, the value grows, and the successor still has precisely the same number of folds. The missing step is to control the net growth across those replacements on **one fixed orbit**. The fold argument does not establish that control or settle the Catalan–Dickson conjecture.

[Exact finite checks](../tests/test_snowflake_folds.py) replay the examples, a smallest-fold obstruction with a partially retained cofactor, and a fixed-core affine block. They do not test an infinite orbit.
