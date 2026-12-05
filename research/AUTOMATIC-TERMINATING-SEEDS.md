# An infinite recognizable closed set contains terminating seeds

**Theorem ([Omar Ismail / omr-oai's PR comment][proposal]).** Let $C$ be infinite,
recognizable in a fixed integer base $b\ge2$, and closed under the ordinary
aliquot step $s(n)=\sigma(n)-n$ (extend by $s(0)=0$). Then:

1. For every $m\ge1$ and **every** residue $a$, $C\cap(a+m\mathbb Z)$ has
   positive **lower density in the integers**. The constant can depend on the class.
2. For any fixed $D,m\ge1$ and $(a,m)=1$, the indices $j$ such that
   $p_j\equiv a\pmod m$ and $Dp_j\in C$ have positive logarithmic density,
   with $p_j$ the $j$-th prime. Here the weights are $1/j$, not $1/p_j$.

In particular, take $D=m=1$. There are infinitely many primes in $C$;
closure along $p\to1\to0$ forces $1,0\in C$. This strengthens the
[fixed-fraction decrease theorem](AUTOMATIC-ORBIT-VALUES.md): even a proposed
infinite recognizable invariant that *allows decreases* cannot consist solely
of nonterminating seeds. In particular, if the values of an escape formed such
a set, the orbit would visit a prime and terminate two steps later. The theorem
does **not** say that every member of a general closed set terminates.

## Fill the residue classes of one parity

Use §§2–4 of the [original proof](AUTOMATIC-ORBIT-VALUES.md). At least one
parity has positive upper density in $C$. Start the exponent changes in that
parity, using the DFA for the **whole** set and its exceptional prime set $S$.
The transfer from a dense class $n\equiv du\pmod{dM}$, where $d$ is the exact
$S$-part, $(u,M)=1$, and the prime factors of $M$ are exactly $S$, gives
positive upper density in each class

$$ y\equiv\sigma(d)(u+1)T-du\pmod M. \tag{1} $$

It preserves parity since $2\in S$ and $u$ is odd. Section 4 therefore produces
a dense exact part $d=1$ in the odd case, $d=2^L$ in the even case, with
$\sigma(d)$ a unit at **every** prime of $S$ in both cases.

Here is a shortcut for choosing the unit. For any such $M$, first refine the
input unit at modulus $dM$ and apply (1) **at modulus $dM$** with
$T\equiv d\,\sigma(d)^{-1}\pmod{dM}$. The output is $d(u+1)-du=d$ modulo
$dM$, whatever the refined $u$. This gives precisely the dense input class
we need for a second use of (1), now with unit $1\bmod M$. The outputs
$2\sigma(d)T-d\pmod M$ fill every class of the chosen parity since
$\gcd(2\sigma(d),M)=2$. These are transfers of density, not a concatenation
of two edges at a prescribed seed. For a general modulus, enlarge its
$S$-part to such an even $M$ and impose its remaining part by the
additional-residues formula of §3. Thus *every class compatible with this
parity*, intersected with it, has positive upper density.

## Where the square samples come from

We need to **change** parity. A prime-cofactor transfer preserves it, whereas
$s(n)$ changes parity precisely when $\sigma(n)$ is odd, i.e. when $n$ is a
square or twice a square. The following sampling lemma is what puts such
sources inside $C$. Positive integer density alone would not suffice: the
integers $3\bmod4$ contain no squares.

**Lemma.** If $A$ is $b$-recognizable and $A\cap(1+h\mathbb Z)$ has positive
upper density for every $h\ge1$, then $\{t:t^2\in A\}$ has positive upper
density **in the roots $t$**.

Use Adamczewski–Drmota–Müllner ([ADM][doi]). [Proposition 4.1][prefix]
provides a finite list of primitive, prolongable automatic sequences $B_i$
(in power bases of $b$) and prefix sets $M_i$ whose union misses a set of
density zero. Use the normalized block base $k_0=b^r$ from its proof. For
$v\in M_i$, $\mathbf1_A$ and $B_i$ agree at $v$ and on the full prefix
intervals $[v k_0^j,(v+1)k_0^j)$; we need only these aligned lengths. [Section 6, (6.1)][sync] writes
$B_i(n)=f_i(S_i(n),T_i(n))$ with a synchronizing state $S_i$ in its working
base $k_i$, and a coordinate $T_i$ in a finite group $G_i$. There is a
$d_i$ coprime to $k_i$, with $T_i(n)$ in the coset indexed by $n\bmod d_i$.

Take $h$ divisible by $8b$ and all $d_i$. Choose a positive $v\in A$,
$v\equiv1\pmod h$, in some $M_i$, whose word is synchronizing for $S_i$.
Indeed nonsynchronizing words have density zero for each component ([p. 472][sync]);
we may discard their finite union before choosing $v$. In particular $B_i(v)=1$.
Two *different* uses of digits are important here:

- As a **suffix** of length $\lambda$ in base $k_i$, the synchronizing word
  for $v$ forces $S_i(n)=S_i(v)$ when $n\equiv v\pmod{k_i^\lambda}$.
  This residue is a unit square: at odd base primes lift the root of $1$
  modulo $p$ to a root of $v$ at each power (the derivative is a unit);
  at 2 use $v\equiv1\pmod8$, the unit-square criterion. CRT gives a root
  class of positive density. Thus $S_i(v)$ has positive frequency on squares.
- For $g=T_i(v)$, [Theorem 6.5][group] applied to squares in [§8.3][apply]
  gives frequency $(d_i/|G_i|)\cdot\#\{r\bmod d_i:r^2\equiv v\pmod{d_i}\}/d_i$,
  positive since $r=1$ works. [Theorem 8.1][squares] gives the frequency of an
  output symbol as a sum of **products** of the two coordinate frequencies.
  Thus the ordinary density $\delta$ of roots with $B_i(t^2)=1$ is positive;
  no independence assumption about a general DFA is being made.

Now use $v$ as a **prefix**: the roots whose squares lie in its $j$-th
prefix interval are in $[\sqrt v\,k_0^{j/2},\sqrt{v+1}\,k_0^{j/2})$. Subtracting
two counts with density $\delta$ gives
$(\delta(\sqrt{v+1}-\sqrt v)+o(1))k_0^{j/2}$ hits there, all in $A$ after
squaring. Here $v$ is fixed before sending $j$ to infinity. This proves the
lemma without assuming ordinary square-sample density for the original $A$.

## A sparse parity change with enough distinct images

Put $e=1$ for the dense odd parity and $e=2$ for the dense even parity. The
recognizable set $A=\{w\text{ odd}:ew\in C\}$ satisfies the lemma: use
$n\equiv e\pmod{2eh}$ in the filled parity and divide by $e$. For some
$\rho>0$ along arbitrarily large $H$, at least $\rho H$ odd $t\le H$ have
$et^2\in C$. Each has an image of the other parity in $C$. We must control
collisions; $s$ need **not** be injective on $C$.

Fix $0<\eta<\rho/8$. The contribution of primes up to $H^\eta$ to
$\sum_{t\le H}\log t$ is bounded by
$H\sum_{p\le H^\eta}\log p/(p-1)=H(\eta\log H+O(1))$ by Mertens' estimate.
Thus at most $(2\eta+o(1))H$ integers in $[\sqrt H,H]$ have only such primes.
Also at most $H\sum_{n>H^\eta}n^{-2}=o(H)$ have a prime above $H^\eta$
dividing them twice. Discard these exceptions and $t<\sqrt H$. For each of
the remaining $\gg H$ roots choose one prime $r>H^\eta$ dividing it exactly
once, and write $t=ur$. There are at most $H^{1-\eta}$ choices for $u$, so
one $u$ (allowed to depend on $H$) gives $\gg H^\eta$ distinct $r$. For that
$u$ the images are strictly increasing in $r$:

$$ s(eu^2r^2)=s(eu^2)r^2+\sigma(eu^2)(r+1),\qquad r\nmid eu. $$

Even when $eu^2=1$ the linear term increases. All images are at most $4H^4$
by $\sigma(n)\le n^2$. Hence the recognizable other-parity subset $C'$ has
polynomially many members in the **value cutoff** along a subsequence. This
does not yet give positive density. It does rule out the simple-cycle case
of §2: finitely many path descriptions with at most $Q$ cycle counts give only
$O((1+\log X)^Q)$ words through $X$ for a $Q$-state machine in that case.

Apply the two-loop construction of §2 inside $C'$, with one extra guard.
Fix a good odd prime $q$ (not dividing the base or the block difference) and
require $v_q(n)=1$ in the congruence event. Its Euler factor $1+1/q$ simply
multiplies the fixed contribution $J$ in the tuning argument. For each target
mantissa choose the normalizing power large enough to clear this new threshold.
The same conditional tail bound applies with the enlarged event held fixed.
Every chosen $n$ is neither a square nor twice a square, so $s(n)$ **stays in
$C'$**. This replaces forward closure of $C'$, which would be false in general.
As before, dense image mantissas extend every canonical prefix, and bounded
accepting continuations give positive upper density in $C'$. Apply the
one-parity argument again, now to this parity using the full $C$. The density
gap for recognizable sets in §3 upgrades positive upper to positive lower
density in each fixed class, proving the first assertion.

## Prime multiples

For the second assertion apply ADM [Theorem 1.4][primes] to the automatic
indicator $\mathbf1_{Dt\in C}\mathbf1_{t\equiv a\ (m)}$. It supplies a modulus
$m_*$, not one we choose. Select a class $a'\bmod H$ refining $a\bmod m$:
for each $p\mid m_*$ not dividing $m$ also require $t\equiv1\pmod p$.
At shared primes $(a,m)=1$ suffices. Then $Dt\equiv Da'\pmod{DH}$ describes
exactly the multiples of $D$ with this cofactor class. The first assertion
gives positive lower density there in $C$, hence in $t$ after division by $D$.
These $t$ are all coprime to $m_*$. Their positive lower logarithmic density
remains positive among coprime **indices** (the $j$-th coprime integer is at
least $j$). Theorem 1.4 identifies this indexed frequency of the full indicator
with its prime-index logarithmic frequency. This proves the assertion, not a
natural density claim for prime multiples among all integers.

The [exact tests](../tests/test_orbit_value_extensions.py) exercise the local
congruences and image formulas; the sampling and density assertions rest on
the argument and the published inputs, not on those tests.

[proposal]: https://github.com/q5m-ai/aliquot/pull/36#issuecomment-7353431086
[doi]: https://doi.org/10.1090/tran/8476
[prefix]: https://adamczewski.perso.math.cnrs.fr/Density.pdf#page=9
[sync]: https://adamczewski.perso.math.cnrs.fr/Density.pdf#page=18
[group]: https://adamczewski.perso.math.cnrs.fr/Density.pdf#page=20
[squares]: https://adamczewski.perso.math.cnrs.fr/Density.pdf#page=25
[apply]: https://adamczewski.perso.math.cnrs.fr/Density.pdf#page=29
[primes]: https://adamczewski.perso.math.cnrs.fr/Density.pdf#page=5
