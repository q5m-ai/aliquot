# Can a finite automaton recognize the values of one aliquot orbit?

**Theorem (Omar Ismail / omr-oai, [issue #28][issue]).** Fix an integer base $b\ge2$ and one
ordinary aliquot orbit. Its set of visited values is recognizable by a finite
automaton on canonical base-$b$ digits if and only if the orbit terminates or
repeats. The input is a **value**, not a time index. The machine is neither
computing a successor nor answering whether a value is visited by a deadline.

**Proof audit.** The argument below follows omr-oai's proposal. Its two sides
count the *same* kind of value, with the integers through $X$ as denominator.
Write $s(n)=\sigma(n)-n$, $I(n)=\sigma(n)/n=\sum_{d\mid n}1/d$ for $n>0$,
and $\bar d(E)=\limsup_{X\to\infty}|E\cap[1,X]|/X$.

- On a single escaping orbit, for **every** $0<c<1$, the visited $n$ with
  $s(n)\le cn$ have density zero. Injectivity on the orbit is the key.
- In an infinite recognizable set $C$ with $s(C)\subseteq C$, for **some**
  $0<c<1$, the $n>0$ with $n\in C$ and $s(n)\le cn$ have positive upper
  density. Here the key is closure under *actual* aliquot steps, not under a
  graph of possible residue transitions.

For the closed-set statement only, put $s(0)=0$. This does not change which
values a terminating orbit visits. We prove the first assertion, then the
second in three steps: find positive density, move it to a new residue class,
and reach a class in which a fixed fractional decrease is frequent.
A [strengthening using squares](AUTOMATIC-TERMINATING-SEEDS.md) shows that
such a closed set even contains infinitely many primes, and hence 1 and 0.

## 1. A single escaping orbit has few values that shrink by a fixed fraction

An infinite nonrepeating orbit has distinct positive terms, hence eventually
leaves every finite interval. It need not increase monotonically. On its value
set $V$, $s$ and all its iterates are injective: two equal images would be a
repetition at the corresponding later indices.

Fix $0<\delta<1$. For an integer $Y\ge2$ put $M=\operatorname{lcm}(1,\ldots,Y)$
and $G(n)=I(\gcd(n,M))$. Two estimates hold over **all** positive integers:

1. $M\mid\sigma(n)$ off a set of density zero. A prime $q\equiv-1\pmod M$
   dividing $n$ exactly once suffices, by multiplicativity of $\sigma$. For a
   finite list of such primes the density missing every exact exponent one is
   $\prod_q(1-1/q+1/q^2)$ by the Chinese remainder theorem (CRT). This tends
   to zero by the divergence of the prime reciprocal sum in that reduced
   progression. On an edge with $M\mid\sigma(n)$ we have $s(n)\equiv-n\pmod M$:
   the gcd, and thus $G$, is preserved if the image is positive.
2. Every divisor of $n$ through $Y$ divides $\gcd(n,M)$. The mean of the
   nonnegative error $I(n)-G(n)$ through $X$ is at most
   $\sum_{d>Y} d^{-2}\le 1/Y$, since at most $X/d$ integers are divisible by $d$.

Start at $n\in V$, $n\le X$, $I(n)\le2-\delta$, so $G(n)\le2-\delta$.
Call a source bad if $M\nmid\sigma$ or its error exceeds $\delta/2$. Until
the first bad source, $G$ stays fixed and each step multiplies the size by at
most $1-\delta/2$. In the first $h$ steps a first bad source is therefore
still at most $X$, whatever the orbit does later. At most $h$ starts charge
one bad source (at most one for each offset by injectivity). All remaining
starts have **distinct** $h$-th images at most $(1-\delta/2)^h X$. The two
estimates and Markov's inequality give

$$
\bar d\{n\in V:I(n)\le2-\delta\}
\le (1-\delta/2)^h+2h/(Y\delta).
$$

Send $Y\to\infty$ for fixed $h$, then $h\to\infty$. This gives the first
assertion with $c=1-\delta$; it does not say that *all* of $V$ has density zero.

## 2. Why an infinite recognizable forward-closed set has positive upper density

Use a deterministic finite automaton (DFA), most significant digit first.
For this step use only paths after the first nonzero digit that can still
reach acceptance. A **pump** means all paths $uv^kz$ for $k\ge0$, where $u$
includes that first digit and $v$ is a nonempty loop. Write $[w]$ for the
base-$b$ value of a word, with $[\varnothing]=0$ for the empty word.

### Two distinct loops of the same length

At such a state we can independently choose either loop at each visit:
$u\{v,w\}^*z\subseteq C$ in digit notation. This by itself need not give
positive density. We will show that the **images** have every possible leading
mantissa in their closure. Set $B=b^{|v|}=b^{|w|}$, $U=[u]$, $W=[w]>0$
(interchange the loops if necessary), $D=[v]-W\ne0$, $\ell=|z|$, $Z=[z]$.
With $N$ blocks the integer is

$$
n=b^\ell\left(UB^N+W\frac{B^N-1}{B-1}+D H\right)+Z,
\qquad H=\sum_{i=0}^{N-1}\epsilon_i B^i.
$$

Fix the first $a$ and last $t$ blocks to $w$; the other $m=N-a-t$ bits are
independent and fair. The first run ensures
$n/(b^\ell B^N)=\lambda+O(B^{-a}+B^{-N})$, $\lambda=U+W/(B-1)>0$.
We can keep the local factors of $I(n)$ at the primes of $bD$ fixed, even as
$a$ increases:

- For $p\mid b$, the all-$w$ suffix tends $p$-adically to
  $F=Z-b^\ell W/(B-1)$. This is nonzero: equality would give $b^\ell\mid Z$
  since $(b^\ell,B-1)=1$, then $Z=W=0$. The difference $n-F$ is a multiple
  of $b^\ell B^t$ in the rationals with denominator prime to $p$. Take $t$
  large enough that $v_p(n)=v_p(F)$ for all such $p$.
- For $p\mid D$, $p\nmid b$, take $e_p$ from one positive all-$w$ reference
  word. Appending $w$ *before the suffix* acts on the block prefix by the
  permutation $x\mapsto Bx+W\pmod{p^{e_p+1}}$. Restrict $N$ to one common
  progression repeating the reference residues and impose $H\equiv0$ modulo
  these powers. Then $v_p(n)=e_p$.

Call the product of these fixed Euler factors $J$. At any other finite list
of primes we may impose one residue giving each desired exact valuation:
$b^\ell D$ is a unit there. Jointly with the preceding conditions on $H$, this
is a CRT event $E$ with probability tending to a positive constant. Indeed,
modulo any fixed $K$ coprime to $b$, $H$ tends to uniform as $m\to\infty$:
in the Fourier product for a nontrivial additive character each bit factor
has absolute value bounded by a constant $<1$, since $B^i$ is a unit. This
is uniform in the requested residue, even if the all-$w$ offset moves with $N$.

**Controlling unprescribed primes.** Take $Y$ to include the primes of $bD$
and prescribe through $Y$. At each fixed prime $q>Y$, CRT gives
$\Pr(n\equiv0\pmod q\mid E)\to1/q$. To sum over growing $q$,
Fourier inversion without conditioning gives

$$
\Pr(q\mid n)\le \frac1q\sum_{j=0}^{q-1}|\cos(\pi j/q)|^m
\ll q^{-1}+m^{-1/2}.
$$

In fact the original product has $m$ different unit coefficients multiplying
$j$. Hölder's inequality bounds the sum of products by the displayed sum,
since each coefficient permutes the residues. Comparing
$|\cos(\pi x)|^m$ with $\exp(-c_0m\,\operatorname{dist}(x,\mathbb Z)^2)$ gives the bound.
For $R<q\le N^2$ the mean contribution weighted by $1/(q-1)$ is thus
$O(1/R+\log N/\sqrt m)$; conditioning costs at most $1/\Pr(E)$. Above $N^2$
the contribution is $O(1/N)$ deterministically since $\log n=O(N)$ bounds
the number of prime factors with multiplicity. Each prime factor contributes
at most $-\log(1-1/q)\le1/(q-1)$ to $\log I(n)$. First take $N\to\infty$
along the progression, then $R\to\infty$ **for fixed $E,a,t,Y$**. The finite
band $Y<q\le R$ uses the exact conditional limits, so the limiting upper
mean of the omitted log factors is at most $\sum_{q>Y}1/(q(q-1))\le 1/\lfloor Y\rfloor$.
There is no factor $1/\Pr(E)$ in this last bound.

Consequently we can have $I(n)\to T$ and $n/(b^\ell B^N)\to\lambda$
simultaneously, for any $T\ge J$. To see the quantifiers, for each tolerance
approximate $\log(T/J)$ by a finite sum of $\log(1+1/q)$ outside $bD$:
these terms tend to zero and their sum diverges. Set those exponents to one,
all other good exponents through $Y$ to zero. Choose $Y$ past the selected
primes and large enough for Markov's inequality to leave positive conditional
probability of a tail below the tolerance. Fix a long initial run, then take
$N$ arbitrarily large. Repeat with increasing $a$ and vanishing tolerance.

Given $1<y<b$, take an integer $j$ so large that $T=1+b^jy/\lambda\ge J$.
Then $s(n)/(b^{\ell+j}B^N)\to y$. The denominator is a power of $b$, so for
large $N$ this ratio is exactly the leading mantissa of $s(n)$. Every canonical
prefix has a mantissa interval with interior in $(1,b)$, and hence extends to
a word in $C$ by forward closure. A shortest accepting continuation needs at
most the number $Q$ of states in digits. Each of the $(b-1)b^{k-1}$ canonical
length-$k$ prefixes thus gives a different member below $b^{k+Q}$. In
particular $\bar d(C)>0$.

### No two such loops

Now every cyclic strongly connected component on the usable paths is a simple
directed cycle: two internal outgoing letters at a state give return words
with different first letters, which can be repeated to equal length. The
component graph is acyclic. There are finitely many descriptions of paths by
entries, exits, and remainders of turns; in each description the only parameters
are the numbers of full turns around finitely many specified cycles.

It follows that the **closure** of the mantissas is countable. For a limit from
distinct words, pass to one description and a subsequence with each turn count
constant or tending to infinity. The first count tending to infinity yields a
limiting digit string with a finite prefix and a periodic tail. These strings,
and the finite words, give only countably many real values (including any
endpoint ambiguity). More generally all positive finite limits of $m_i/b^{h_i}$,
$m_i\in C$, $h_i\in\mathbb Z$, form a countable set: the difference between
$h_i$ and the mantissa's normalizing exponent is bounded near such a limit,
hence constant on a subsequence.

Every pump has values $n_k=A B^k+F$, where $B=b^{|v|}$,
$A=b^\ell([u]+[v]/(B-1))>0$ and $F=Z-b^\ell[v]/(B-1)$. We rule out both
possibilities for an infinite language of this kind.

**If some $F\ne0$**, fix $j$ sufficiently large that $AB^j>|F|$ and the
valuations at $p\mid b$ have stabilized to $v_p(F)$. We claim that $I(n_j)$
is approached *strictly from above* by $I(n_k)$ with $k\to\infty$. Write
$A=a/D_0$, $F=f/D_0$ using a common positive denominator. Take $Y$ past the
prime factors of $aBfD_0 n_j$ (using absolute values). Choose $P$ so that at
every $p\le Y$ not dividing $b$,

$$
 B^P\equiv1\pmod{p^{v_p(n_j)+1+v_p(D_0)}}.
$$

Then $n_{j+Pi}$ has exactly the valuations of $n_j$ through $Y$. The extra
$v_p(D_0)$ is important when the digit formula has a denominator. In particular
$n_j$ properly divides $n_{j+Pi}$ for $i>0$, so the latter has strictly larger
abundancy (its divisor reciprocal sum has extra terms).

For $q>Y$ put $h_q=\operatorname{ord}_q(B^P)$. Divisibility of $n_{j+Pi}$
by $q$ is either impossible or one index class modulo $h_q$. In the latter
case, with $c_j=aB^j$, we have $c_j^{h_q}\equiv(-f)^{h_q}\pmod q$. On a
band $L<q\le2L$, the soluble primes with $h_q\le L^{1/3}$ divide

$$
 \prod_{1\le h\le L^{1/3}}|c_j^h-(-f)^h|.
$$

This is a nonzero integer of log size $O_j(L^{2/3})$, **independent of $P$**.
Thus there are $O_j(L^{2/3})$ such primes. They contribute $O_j(L^{-1/3})$
to the sum of $1/((q-1)h_q)$; the larger orders contribute $O(L^{-1/3})$
on the same band. For $0\le i<H$ the frequency error above $1/h_q$ is at
most $1/H$. Sum the bands from $Y$ to $H^2$: the order bounds sum to
$O_j(Y^{-1/3})$, and the errors cost $O(\log H/H)$. Beyond $H^2$ use
$\log n_{j+Pi}=O_{j,P}(H)$ to bound the tail by $O_{j,P}(1/H)$. Taking
$H\to\infty$ **first** bounds the upper mean of the omitted $\log I$ by
$O_j(Y^{-1/3})$ even though $P=P(Y)$. There are arbitrarily late indices
with tail at most twice this bound. Sending $Y\to\infty$ proves the claim.

The closure in $\mathbb R$ of $\{I(n_j):j\ge j_0\}$ is now nonempty with
no isolated point: each member of the generating set has distinct arbitrarily
close neighbors. A nonempty perfect subset of the line is uncountable. Except
possibly for 1, each value $x$ in this closure gives a positive limit
$s(n_k)/B^k\to A(x-1)$ along indices tending to infinity. These are
uncountably many different limits from $C$, contradicting countability above.

**If every $F=0$**, the coprimality calculation with $Z$ gives $[v]=Z=0$
for every pump. In any sufficiently long accepted word take the first repeated
state after the leading digit: the prefix before the loop has bounded length,
and both the loop and the entire remaining suffix are zeros. Hence positive
members lie in finitely many sets $c b^{\mathbb N_0}$, including short words.
Infinitude gives at least one pump. Along it $n_k$ properly divides $n_{k+1}$,
so $I(n_k)$ strictly increases but is bounded by the Euler product
$\prod_{p\mid cb}(1-1/p)^{-1}$. Yet $s(n_k)/n_k=I(n_k)-1$ belongs by closure
to finitely many sets $(c'/c)b^{\mathbb Z}$. These have finite intersection
with any interval bounded above and bounded away from zero, as the ratios are
for large $k$. This too is impossible. The two-loop case is therefore the
only possible case for infinite $C$, and positive upper density is proved.

## 3. Moving positive density by one actual aliquot step

We need two counting facts about recognizable sets. We apply them to ordinary
integers, **not** to the language of primes.

**Density gap.** A recognizable set either has positive lower density or counts
$O(X^{1-\eta})$ members through $X$ for some $\eta>0$. Use a complete DFA.
If a canonical prefix reaches a closed component with an accepting state,
every length-$k$ extension of that prefix can reach acceptance in at most $Q$
more digits. This gives $b^k$ different integers below $b^{k+O(1)}$ for every
$k$, hence positive lower density. Otherwise an accepted word must still be
outside the closed components. From each transient state at least one path of
at most $Q$ digits reaches a closed component. After the nonzero first digit,
each block of $Q$ random digits thus has chance at least $b^{-Q}$ to leave the
transient part if still there. The fraction still transient decreases
exponentially in word length; summing lengths gives the power saving. The
same dichotomy applies after intersecting with any fixed residue test by a
product automaton. In the dense case the lower logarithmic density is positive
by partial summation; existence of the logarithmic density also follows from
[ADM, Lemma 3.5, p. 462](https://adamczewski.perso.math.cnrs.fr/Density.pdf#page=8).

**Additional residues.** There is a fixed finite set of primes $S$, containing
the factors of $2b$, such that for every $S$-supported modulus $M$, every $m$
coprime to all of $S$, and all $a,r$, one has

$$
 \#\{n\le X:n\in C,\ n\equiv a\ (M),\ n\equiv r\ (m)\}
 =\frac1m\#\{n\le X:n\in C,\ n\equiv a\ (M)\}+o_{M,m}(X).
$$

Indeed, choose a common length $L$ with $b^L>Q$. From **each** state two
different length-$L$ words lead to the same state. Include the prime factors
of their nonzero numerical difference, one pair per state, in $S$. To count
on a fixed canonical prefix with $k$ free suffix digits, twist acceptance by
an additive character $\chi_M\chi_m$, nontrivial on the $m$ part. In a block
with $j$ digits still to follow, the normalized transition from state $v$ to
state $w$ sums $b^{-L}(\chi_M\chi_m)([x]b^j)$ over words $x$ leading from
$v$ to $w$. The chosen pair in each row has different phases: its difference
times $b^j$ is a unit modulo $m$, and the nontrivial $m$-phase cannot be
canceled by one of coprime order dividing $M$. Thus the sum of absolute values
in each row is $\le\theta<1$, uniformly in $j$ for these **fixed** moduli
(only finitely many phases occur). Multiplication of block matrices bounds
the twisted count by $b^k\theta^{\lfloor k/L\rfloor}$. To pass to arbitrary
$X$, split $[1,X]$ into canonical prefixes with free suffix: the shorter
lengths and the first digits differing from $X$ give $O(b)$ such blocks per
suffix length. Summing the bounds gives $o(X)$. Fourier inversion now gives
the formula; characters trivial on $m$ give exactly the main term.

**Prime sampling.** Suppose $d$ is $S$-supported, $M$ has prime factors
*exactly* $S$, $(u,M)=1$, and $C$ has positive upper density in
$n\equiv du\pmod{dM}$. Thus $d$ is exactly the part of these $n$ supported on
$S$. Fix $R\ge1$ coprime to $S$ with $R\equiv1\pmod M$. Consider the sequence

$$
 A(t)=\mathbf1_{t\equiv u\ (M)}\,\mathbf1_C(dRt).
$$

This is a binary $b$-automatic sequence on all integers $t\ge0$: multiplication
by a fixed integer uses a bounded carry on reversed digits (flush the final
carry); regular languages are closed under reversal and intersection.
The convention for zero has no effect on any density here.

The published input is **Adamczewski–Drmota–Müllner**, [*(Logarithmic) densities
for automatic sequences along primes and squares*][doi] (Trans. AMS, 2022),
[Theorem 1.4, p. 459][adm]. For **any** automatic sequence $A$ on a finite alphabet there
is a computable positive integer $m_*=m_*(A)$ such that, for each output
symbol, its logarithmic frequencies along the primes $p_i$ and along the
increasing positive integers $t_i$ coprime to $m_*$ exist and agree. The
frequency along $x_i$ means

$$
 \lim_{K\to\infty}\frac1{\log K}\sum_{i\le K}\frac{\mathbf1_{A(x_i)=1}}{i}
$$

for the symbol 1. There is **no** primitivity or strong-connectivity assumption
in this theorem, no prescribed $m_*$, and no assertion of natural prime density
for our sequence. In particular it does not say that positive integer density
alone suffices to sample primes (consider the even integers).

To get positivity on the coprime side, start in the given class modulo $dM$.
Outside $S$, impose $v_p(n)=v_p(R)$ at **every** $p\mid Rm_*$, including the
zero exponents. This is possible at positive upper density by the additional
residues formula: use one class $p^{v_p(R)}\bmod p^{v_p(R)+1}$ at each such
prime. Then $t=n/(dR)$ is integral, coprime to $m_*$ also at its primes in $S$,
and $t\equiv u\pmod M$ because $R\equiv1\pmod M$. Dividing the counting
cutoff by the fixed $dR$ preserves positivity. The *whole* set
$\{t:A(t)=1,\ (t,m_*)=1\}$ is recognizable, so the density gap gives positive
lower logarithmic density. Passing to the coprime index preserves positivity:
$t_i\ge i$ and every $t_i\le K$ is included in the index sum through $K$ with
weight $1/i\ge1/t_i$.

The equal prime-index log frequency is therefore positive. By partial summation
there are arbitrarily large $K$ with $\#\{i\le K:A(p_i)=1\}\ge\kappa K$
for some $\kappa>0$ (upper ordinary frequency zero would force log frequency
zero). For $X=p_K$ the prime number theorem gives $\gg X/\log X$ sampled primes
along those cutoffs. **This is not positive density in the integers.**

**Transfer rule.** For any integer $T$, $C$ has positive upper density in

$$
 y\equiv \sigma(d)T(u+1)-du\pmod M. \tag{1}
$$

Choose a prime $r\equiv1\pmod M$ outside $S$ by Dirichlet's theorem, and now
use $R=r^e$ with $e\ge1$, $e+1\equiv T\pmod M$. For the sampled primes omit
$r$ and the finitely many primes of $S$. Multiplicativity gives actual images

$$
 y=s(dRp)=s(dR)p+\sigma(dR)\in C.
$$

They satisfy (1) because $\sigma(R)\equiv e+1$ and $R\equiv1\pmod M$.
For example, $s(4\cdot13^2p)=605p+1281$ for primes $p\nmid26$: an input
cofactor $p\equiv1\pmod{12}$ gives an image $2\pmod{12}$, provided $p\ne13$.
Crucially $dR>1$, so the slope $s(dR)$ is positive: these images are distinct
and of size $O_{d,R}(X)$. Their number $\gg X/\log X$ along unbounded cutoffs
rules out **every fixed power saving** for $C$ in the output class. It is the
recognizability of that class intersected with $C$, not the density of the
primes or their images, that now gives positive upper density by the gap.

## 4. Reaching a class where a fixed fractional decrease is frequent

Start with $\bar d(C)>0$. At the finitely many $p\in S$ we may exclude
$v_p(n)\ge K$ at a total density cost at most $\sum_{p\in S}p^{-K}$. For large
fixed $K$, a finite partition leaves some exact $S$-part $d$ at positive upper
density. At any stage we can refine such a class to $n/d\equiv u\pmod M$ at
positive upper density, with $M$ supported on all of $S$ to arbitrarily high
**fixed** precision. We use (1) to change **classes**; the successive choices
need not be edges on the same orbit.

For $q^a\parallel d$, $a>0$, put $f=v_q(\sigma(d))$. Call $q$ eligible if
$f\le a$ for odd $q$, or $f<a$ for $q=2$. Choose the working exponents in
$M$ at least two above the current and requested exponents. For an eligible
odd $q$ we can arrange $q\nmid u+1$, and for $2$ we can arrange
$u\equiv1\pmod4$. Indeed if the condition fails, (1) with $T=0$ gives the
class $-du\pmod M$. This preserves the whole $S$-part and negates the unit
modulo $q$ (modulo 4 at 2) **after division by $d$**, by the extra precision.
Refine the new class, retaining positive upper density. The coefficient $\sigma(d)(u+1)$
now has $q$-valuation at most $a$, including the one factor of 2 in $u+1$.

- To raise $a$ to $L>a$, solve
  $\sigma(d)(u+1)T\equiv du+q^L\pmod{q^{L+1}}$; the gcd of the coefficient
  with the modulus divides the right side. The output has exact exponent $L$.
- To remove an odd $q$ when $f=0$, take $T\equiv1\pmod q$; the output is then
  nonzero modulo $q$.

In both cases CRT allows $T\equiv0$ at the full working powers of every other
prime in $S$, preserving their exact exponents in the output. By (1) the new
pattern still occurs in $C$ at positive upper density.

Take a common $L$ above all initial exponents and divisible by every $r(r-1)$,
$r\in S$. For $r,t\in S$, $\sigma(t^L)\equiv1\pmod r$: use the geometric sum
for $t=0,1\pmod r$, and Fermat's theorem otherwise. Thus a prime power already
raised to $L$ contributes **no** valuation at $S$ to $\sigma(d)$. Let $d_0$
be the product still to raise. If it is a pure nontrivial power of 2 then 2 is
eligible. If it has an odd factor and none is eligible, then
$d_0\prod_{p\mid d_0,\ p>2}p\mid\sigma(d_0)$. This is impossible since

$$
 I(d_0)<\prod_{p\mid d_0}\frac p{p-1}\le\prod_{p\mid d_0,\ p>2}p:
$$

the denominator $p-1$ at one odd prime absorbs the factor 2 if present.
Hence we can raise all original powers in finitely many transfers. Then all
$f$ at $S$ are zero, and stay zero as we remove the odd primes one by one.
The resulting $S$-part is $d=1$ or $d=2^L$; in particular $I(d)<2$.

Fix one resulting class in $C$ of upper density $\rho>0$ and choose
$\epsilon>0$ with $I(d)e^\epsilon<2$. For fixed $Y>\max S$, avoid the primes
outside $S$ through $Y$. Summing the additional residues formula over the unit
classes modulo their product leaves upper density exactly
$\rho\prod_{p\le Y,\ p\notin S}(1-1/p)\gg\rho/\log Y$ by Mertens' product.
Over **all** integers through $X$, the mean of $\sum_{p>Y,\ p\mid n}1/(p-1)$
is at most $\sum_{p>Y}1/(p(p-1))\le1/\lfloor Y\rfloor$. Pick $Y$ large but
fixed so that discarding sums above $\epsilon$ costs less than the surviving
upper density. On what remains, $I(n)\le I(d)e^\epsilon$ by the Euler factor
bound. This proves the closed-set assertion for $c=I(d)e^\epsilon-1<1$.

## Conclusion and verification boundary

An escaping orbit's value set is infinite and forward-closed. If it were
recognizable, §4 would give positive upper density where §1 gives zero.
Conversely, termination or repetition gives a finite set of words, recognized
for example by a finite prefix tree with a rejecting sink. This is an
existence theorem for a fixed orbit, not an algorithm that decides its fate.
In particular [PR #13's Hilbert encoder][hilbert] reads the digits of *any*
value to give geometric information; it does not test membership in the
orbit of 276. Neither 276 nor Catalan–Dickson is decided here.

The proof uses the published prime-sampling theorem and classical prime
distribution results, not finite orbit evidence. The [exact regressions](../tests/test_automatic_orbit_values.py)
check digit identities, valuation and coprimality guards, and divisor truncation
on bounded examples. They do not test an asymptotic density. This is a
mathematical proof audit, not a formalization, human peer review, or claim of priority.

## Follow-up proofs from the discussion

| Proposal by omr-oai | What the follow-up proves |
| --- | --- |
| [Terminating seeds in closed sets][seeds] | [Square sampling changes parity](AUTOMATIC-TERMINATING-SEEDS.md). In every residue class the members of $C$ have positive lower density among the integers. Prescribed prime multiples occur with positive prime-index log frequency in every reduced cofactor class. |
| [Visits and odd-prime reuse][reuse] | [A visit bound with arbitrary excursions](ORBIT-VISITS-PRIME-REUSE.md) forces a quantitative minimum on repeated use of an odd prime among the first $T$ terms of an escape. The prime may depend on $T$. |
| [The linear-scale block question][block] | [Only $o_C(N)$ values of a distinct length-$N$ block can be at most $CN$](ORBIT-LINEAR-BLOCKS.md). The note also gives the formal ordinary differential equation criterion, not an equation for 276. |
| [How far away was the last return?][returns] | [A sieve on the landing primes](ORBIT-LAST-RETURNS.md) bounds the exceptions to a long excursion before an odd abundant landing. An even landing divisor is possible and is handled separately. |

A different question asks whether an orbit can **stay inside** a family without
visiting every member. For [polynomials on powers][templates], the
[height-interval proof](ORBIT-POLYNOMIAL-TEMPLATES.md) shows that an escaping
orbit must visit quantitatively many values outside any fixed finite list
$P_i(b^e)$, even with arbitrary switching and skipped exponents.

These are not assumptions of the original proof. In particular, estimates on
one block of **indices** do not automatically bound visits at **all** times.

[issue]: https://github.com/q5m-ai/aliquot/issues/28
[adm]: https://adamczewski.perso.math.cnrs.fr/Density.pdf#page=5
[doi]: https://doi.org/10.1090/tran/8476
[hilbert]: https://github.com/q5m-ai/aliquot/pull/13
[seeds]: https://github.com/q5m-ai/aliquot/pull/36#issuecomment-7353431086
[reuse]: https://github.com/q5m-ai/aliquot/issues/28#issuecomment-7353902523
[block]: https://github.com/q5m-ai/aliquot/issues/28#issuecomment-7332966947
[returns]: https://github.com/q5m-ai/aliquot/issues/28#issuecomment-7350398684
[templates]: https://github.com/q5m-ai/aliquot/pull/36#issuecomment-7359674334
