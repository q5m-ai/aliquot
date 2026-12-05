# One step before a prime square

The [square-excursion bound](SQUARE-EXCURSION-HEIGHT.md) compares a square $p^2$ with the **size** of the first high term after the ensuing low terms. Can we instead rule out entry into the square by following the **largest prime**? [omr-oai's comment on PR #23][source] gives different answers for even and odd predecessors. Here $s(n)=\sigma(n)-n$, $P(n)$ is the largest prime factor, and high means $n/P(n)\ge20$.

## Even entry forces a large upward jump (unconditional)

**Lemma.** If $n$ is even and $s(n)=p^2$ for an odd prime $p$, then $n=2t^2$, where $t$ is composite and its least prime factor is at least 5. In particular $p>5P(n)$.

Since $\sigma(n)=n+p^2$ is odd, every odd prime in the factorization of $n$ must have even exponent: write $n=2^a t^2$, $a\ge1$, $t$ odd. We have $p\nmid t$, since otherwise $p^2$ and 1 would be distinct proper divisors of $n$. For each odd prime $\ell\mid\sigma(n)$ we therefore have $\ell\nmid t$ and $(p/t)^2\equiv-2^a\not\equiv0\pmod\ell$.

If an odd $d>1$ divides $a+1$, then $2^d-1\mid\sigma(2^a)\mid\sigma(n)$. At every prime divisor of $2^d-1$ the order of 2 is odd, so 2 is a square there, and the prime is $1$ or $7\bmod 8$. Their product with multiplicities is $7\bmod 8$; at least one prime is $7\bmod8$. At that prime $-1$ is a nonsquare and 2 is a square, contradicting the condition on $-2^a$. If $4\mid a+1$, then $5\mid\sigma(2^a)$ and $a$ is odd: $-2^a$ is a nonsquare modulo 5. This leaves only $a=1$.

Now $3\mid\sigma(n)$ so $3\nmid t$. The case $t=1$ fails, and $p^2=3\sigma(t^2)-2t^2>t^2$. For prime $t$ the right side would be $t^2+3t+3$, strictly between $(t+1)^2$ and $(t+2)^2$. Hence $t$ is composite, $t\ge5P(t)$ and $p>t\ge5P(n)$. ∎

Such an $n$ is high: $n/P(n)=2t\,(t/P(t))\ge10t$. On an escape whose **target primes** are bounded on increasing-prime steps from high sources, there can be no sufficiently late even entries into odd prime squares. The lemma does not exclude odd entries with a downward jump.

## An actual odd entry goes the other way (unconditional)

$$ 7\cdot407004413\cdot407144197\ \longrightarrow\ 407074307^2\ \longrightarrow\ 12\cdot33922859. $$

The displayed cofactors are primes (trial division through their integer square roots suffices). For the first edge use $s(7AQ)=(A+8)(Q+8)-56$ at distinct primes $7,A,Q$; for the second, $s(p^2)=p+1$. The largest prime **drops** on entry, from $407144197$ to $407074307$, yet the square feeds a growing low core, 12. No prime-values conjecture is used for this example.

## Recovery beyond the predecessor's prime (conditional on Schinzel's Hypothesis H)

**Conditional claim.** For each **fixed** $h\ge27$, Hypothesis H gives arbitrarily large finite windows

$$7AQ\ \to\ p^2\ \to\ 6r\ \to\ 18q_0\ \to\cdots\to\ 18q_h\ \to\ 24Y$$

with prime cofactors, $Q>p>r$, and $Y/Q\to (7/6)^{h+1}/72>1$. These are the only high-source edges *inside* the window: $7AQ\to p^2$ and $p^2\to6r$, neither raising the largest prime. By choosing $h$ first one can exceed any prescribed fixed prime-recovery factor. The exit **value** is still of order $p$, not $p^2$, for fixed $h$. Nothing connects that exit to another such window on the same orbit.

Take the quadratics

$$ A=21864x^2-512x-5,\quad Q=196776x^2+126576x+20347,\quad p=65592x^2+20328x-247. $$

Expansion gives $(A+8)(Q+8)-p^2=56$. Put $r=(p+1)/6$, $z=(p+247)/18$, $q_i=(7/6)^iz-13$ and $Y=(7q_h+13)/8$. If these required values are primes at large positive $x$, multiplicativity gives the arrows: $s(6r)=6r+12=18q_0$ and $s(18q_i)=21q_i+39=18q_{i+1}$, with the final expression $24Y$ at $i=h$. All cofactors then exceed their fixed cores and $7,A,Q$ are distinct. The leading coefficients give $Q/p\to3$ and the asserted exit ratio; the strict cutoff uses $7^{27}<72\cdot6^{27}$ and $7^{28}>72\cdot6^{28}$.

We use H only in its finite-family form: nonconstant irreducible integer polynomials with positive leading coefficients take simultaneous prime values infinitely often if no prime divides the product at every integer. Here are the local and irreducibility checks; they are unconditional, **not** a proof of H.

1. **Integer polynomials, primes 2 and 3.** Put $x=2^{h-2}3^{h+1}w$. Then
   $$t=z/6^h=847w+65592\cdot2^{h-5}3^h w^2,\quad q_i=7^i6^{h-i}t-13\quad(0\le i\le h),\quad Y=(7^{h+1}t-78)/8.$$
   We have $t\equiv-w\bmod16$ and $t\equiv w\bmod3$. Choose $w=w_0+48u$ by CRT so $7^{h+1}t\equiv86\bmod16$ and $t\equiv2\bmod3$ (take $w_0=26$ for odd $h$, 38 for even $h$). The nonconstant coefficients of the numerator of $Y$ are divisible by 8 after substitution, as is its constant term. Thus all required polynomials are in $\mathbb Z[u]$. The congruences make $t$ even and $Y$ odd, with $3\nmid Y$; the $q_i$ are odd, with $q_i\equiv-13\bmod3$ for $i<h$ and $q_h\equiv1\bmod3$. Also $A,Q,p$ are units modulo 6 by their constants and $r=3\cdot6^h t-41$ is a unit.
2. **All primes $\ell\ge5$.** The progression for $x$ has step supported only on 2 and 3, so every $x\bmod\ell$ is attainable. At $x=0$ the values are $-5,20347,-247,-41$ for $A,Q,p,r$, all $q_i=-13$, and $Y=-39/4$. Thus the only exceptions are the five primes below. Use $x=1$ for each: $A,Q,p,r=21347,343699,85673,14279$ are units there. With $k$ the order of $7/6$, the unequal entries in the last columns preclude $(7/6)^i z=13$ for **any** $i$.

   | $\ell$ | $k$ | $z(1)^k\bmod\ell$ | $13^k\bmod\ell$ |
   |---:|---:|---:|---:|
   | 5 | 4 | 0 | 1 |
   | 13 | 2 | 4 | 0 |
   | 19 | 9 | 1 | 18 |
   | 41 | 20 | 1 | 40 |
   | 20347 | 10173 | 1 | 20346 |

   In particular $Y=(3/4)q_{h+1}$ does not vanish there either. The rational auxiliary $q_{h+1}$ need **not** be an integer or a prime. This completes admissibility and also implies that each integer polynomial is primitive.
3. **Irreducibility.** The discriminants of $A,Q,p,p+1$ are $699424,6278688,478032480,477770112$, all nonsquares. For $i\ge0$, $q_i$ is proportional to $65592x^2+20328x-234(6/7)^i$. Its discriminant modulo 11 cycles through $10,7,6,2,8$, all nonsquares (the period of $6/7$ is five). This includes the auxiliary form giving $Y$. A nonconstant affine change of variable over $\mathbb Q$ preserves irreducibility; all leading coefficients are positive. Apply H to the finite family on this fixed progression.

[Exact checks](../tests/test_prime_square_predecessors.py) verify the primes and both ordinary edges of the odd example separately from the polynomial identities and local tests for H.

[source]: https://github.com/q5m-ai/aliquot/pull/23#issuecomment-7325560599
