# An escaping orbit must leave any finite list of polynomial templates on powers

**Theorem ([Omar Ismail / omr-oai][proposal]).** Fix an integer $b\ge2$ and a
finite list $P_i\in\mathbb Q[z]$. Let $U$ consist of the **positive integers**
among the $P_i(b^e)$, $e=0,1,\ldots$. If an ordinary aliquot orbit is unbounded
and $V$ is its set of visited values, then, for all sufficiently large $X$,

$$
 |(V\setminus U)\cap[1,X]|\ \gg_{b,(P_i)}\ \frac{\log X}{1+\log\log\log X}.
$$

The threshold may also depend on the seed. In particular, eventual containment
in $U$ forces termination or repetition. This is a statement about a
**superset**, not an [exact recognizer](AUTOMATIC-ORBIT-VALUES.md): the orbit
may skip exponents, visit them out of order and switch templates. The theorem
does not bound how often the orbit can **return** to $U$.

For example, the binary word $1^e0^e1^e$ has value $(z-1)(z^2+1)$ at $z=2^e$.
More generally, appending $u e+v$ copies of a fixed nonempty word of length
$k$ and value $w$ multiplies the prefix by $b^{kv}z^{ku}$ and adds
$w(b^{kv}z^{ku}-1)/(b^k-1)$ at $z=b^e$. With integer coefficients and
nonnegative counts on an infinite tail, $u\ge0$. Concatenating finitely many
such blocks still gives a rational polynomial in **one** parameter. Independent
unbounded repetition counts are not covered.

**Proof idea.** We find a positive lower density of levels $L$ at which a path
cannot cross from below $B^L$ to $B^{L+H}$ while staying in $U$. This must
exclude jumps from *arbitrarily far below*. Two choices of arithmetic
progression do different jobs: the first removes exact equalities between
limiting ratios; the second rules out actual edges. A large jump can serve
several levels, so the final count charges levels to edges before it counts
vertices. We write $s(x)=\sigma(x)-x$, $I(x)=\sigma(x)/x$.

## 1. Put the templates on one scale

We may adjoin $P(z)=z$ (proving the bound for a larger set suffices), which
also handles an empty or finite $U$. Discarding finitely many values changes
the count by $O(1)$. Drop templates taking only finitely many positive integer
values. Let $D$ be the lcm of the remaining degrees. For degree $d$, split the
original exponent as $a+(D/d)e$, $0\le a<D/d$: the new polynomial
$P(b^a z^{D/d})$ has degree $D$. Again drop any class contributing only finitely
many values. With $B=b^D$, each retained template
has leading coefficient $A_i>0$ and

$$
 x_i(e)=P_i(b^e)\sim A_i B^e,\qquad C^{-1}B^e\le x_i(e)\le C B^e
$$

on its tail, with a common $C\ge1$. An exponent is *valid* if the value is a
positive integer. Fix a common tail cutoff $e_0$ for these comparisons, with
$x_i(e)>1$ there, and for the following valuation formulas.

Factor $P_i(z)=z^{a_i}G_i(z)$ with $G_i(0)\ne0$. For $p\mid b$,
$v_p(x_i(e))=a_i e v_p(b)+v_p(G_i(0))$ eventually, since $G_i(b^e)$ tends
to the nonzero constant $G_i(0)$ $p$-adically. In $I(x_i(e))$ replace the
Euler factors at $p\mid b$ by their limits: $I(p^{v_p(G_i(0))})$ if $a_i=0$,
and $(1-1/p)^{-1}$ if $a_i>0$. The constant exponent in the first case is
nonnegative on a valid tail. Call the product of these limits $c_i$, and the
resulting full product

$$
 J_i(e)=c_i\prod_{p\nmid b,\ p\mid x_i(e)} I(p^{v_p(x_i(e))}).
$$

On valid tails $1<I(x_i(e))\le J_i(e)$ and $I(x_i(e))/J_i(e)\to1$.
Define the candidate ratios, with one added to convert them to abundancies:
$K_i=\{1+(A_j/A_i)B^h:j\text{ any template},\ h\in\mathbb Z\}$. This set
is locally finite in $(1,\infty)$. On **any** internal edge
$x_i(e)\to x_j(e')$ with both endpoints tending to infinity,

$$
 \log_B(I(x_i(e))-1)=e'-e+\log_B(A_j/A_i)+o(1). \tag{1}
$$

This is just the ratio of the two leading-term estimates; the additive log
error tends to zero even for unbounded $e'-e$.

## 2. A mean-square bound uniform in how far below the level a source lies

Let $M=M_Y=\operatorname{lcm}(1,\ldots,Y)$ for integers $Y\ge2$. For primes
$p\nmid b$ set $d_p=\operatorname{ord}_p(b)$ and
$\ell_p=\operatorname{ord}_p(b^M)=d_p/\gcd(d_p,M)$. We need

$$
 \Delta_Y=\sum_{\ell_p>1}\frac1{p\sqrt{\ell_p}}
 \ll_b\frac{\log^2(2Y)}{\sqrt Y}. \tag{2}
$$

There are $O_b(d)$ primes of order $d$, since they divide $b^d-1$. They
are $1\bmod d$, so even taking the first $O_b(d)$ candidates gives reciprocal
sum $O_b(\log(2d)/d)$. Write $d=h\ell$ with $h=\gcd(d,M)$. Each prime
$q\mid\ell$ forces $q^{u_q}\mid h$, $u_q=v_q(M)$. Overcount by summing over
these $q$, then over $h\mid M$ divisible by $q^{u_q}$ and $\ell$ divisible
by $q$. In the majorant $\log(2h\ell)/(h\ell^{3/2})$, put $h=q^{u_q}h'$
and $\ell=qk$. The sums of $k^{-3/2}$ and $k^{-3/2}\log k$ converge. Also

$$
 \sum_{h'\mid M}1/h'\ll\log(2Y),\qquad
 \sum_{h'\mid M}(\log h')/h'\ll\log^2(2Y):
$$

the first follows from the [Mertens product bound][mertens]; the second costs
at most the additional factor $\sum_{p\le Y}\log p/(p-1)\ll\log(2Y)$ by the
divisor Euler product. Since $u_q\log q\le\log Y$, the contribution for $q$
is $\ll_b (\log^2(2Y)+\log(2Y)\log(2q))/q^{u_q+3/2}$. For $q\le Y$ use
$q^{u_q+1}>Y$ and sum $1/(Y\sqrt q)$; for $q>Y$ sum the $q^{-3/2}$ tail
with its log weight. This proves (2).

Fix a finite set $S$ containing primes of $b$, of a common coefficient
denominator $Q$, and primes where any $G_i$ reduces to the zero polynomial.
For offset $r\le R$ ($R$ fixed), exponent $e=Mm+r$, put

$$
 Z_{i,r}(m)=\sum_{p\notin S,\ p\mid x_i(e),\ \ell_p>1}1/p
$$

on valid $e\ge e_0$, and zero otherwise. With uniform measure on $1\le m\le N$,

$$
 \|Z_{i,r}\|_2\le\sqrt D\,\Delta_Y+o_{M,R}(1)\qquad(N\to\infty), \tag{3}
$$

**uniformly over all** $r\le R$. For each $p\notin S$, the points
$b^r(b^M)^m\bmod p$ run through $\ell_p$ distinct units in one period, also
for negative $r$. At most $D$ are roots of $G_i$. The divisibility indicator
has norm at most $\sqrt{D/\ell_p}+\sqrt{D/N}$. Sum by the triangle inequality
up to $N^2$: the errors are $O_D(\log(2N)/\sqrt N)$. Larger primes contribute
at most $N^{-2}\log_2 x_i(e)=O_{M,R}(1/N)$ pointwise on the support, since
$0\le e\le MN+R$, **not** because $|r|$ is bounded. Below, exceptional sets
have upper density in $m$: take $N\to\infty$ with $M$ fixed *before* taking
$Y\to\infty$.

## 3. Ordinary and singular offsets

**Ordinary offsets: $G_i(b^r)\ne0$.** If $\ell_p=1$ and $p\notin S$, a prime
in $J_i(Mm+r)$ divides the numerator $n$ of $G_i(b^r)$, which has
$\log |n|=O(1+|r|)$, including negative $r$. Now
$\prod_{p\mid n}(1-1/p)^{-1}\le\zeta(2)\prod_{p\mid n}(1+1/p)
\le\zeta(2)(1+\log|n|)$ by summing reciprocal divisors. Primes in $S$ cost
only a fixed factor; every other prime costs at most $2/p$ in the logarithm.
Thus on valid tails

$$
 \log J_i(Mm+r)\ll 1+\log(2+|r|)+Z_{i,r}(m). \tag{4}
$$

At a **fixed** $r\ge e_0$ we have more. Validity at $Mm+r$ agrees with that
at $r$ for large $Y$: at $p\mid b$ use §1; away from $b$ match $QP_i(b^e)$
modulo the part of $Q$ coprime to $b$. At a valid $r$, freeze all valuations
at the primes of $S$ away from $b$ and the away-from-$b$ primes of $x_i(r)$.
For each such $p$, take $M$ divisible by the order of $b$ modulo
$p^{1+v_p(Q)+v_p(x_i(r))}$. The extra precision before dividing by $Q$
matters. An additional prime must be outside $S$ and have $\ell_p>1$.
For a **nonmonomial** ($a_i<D$), the part of $x_i(e)$ coprime to $b$ grows
as a positive constant times $b^{(D-a_i)e}$. The frozen prime powers alone
cannot account for it. Thus for sufficiently large $Y$ and $m\ge1$,

$$
 0<\log J_i(Mm+r)-\log J_i(r)\le 2Z_{i,r}(m). \tag{5}
$$

Strict approach **from the right** matters if $J_i(r)\in K_i$; closeness
alone would not remove that equality. For $x(e)=2^e(2^e+1)$, for example,
$J(1)=8/3$, whereas $J(7)=352/129$ and $J(13)=21856/8193$ exceed it.

**Singular offsets: $G_i(b^r)=0$.** There are only finitely many such pairs
$(i,r)$, but (4) is unusable: its numerator would be zero. Use instead the
product of the limiting local factors on the support of $b^M-1$,

$$
 F_Y=\prod_{p\mid b^M-1}(1-1/p)^{-1}.
$$

At a singular offset, uniformly in $m\ge1$ with valid tail exponent,

$$
 \log J_i(Mm+r)=\log(c_iF_Y)+o_{Y\to\infty}(1)+O(Z_{i,r}(m)). \tag{6}
$$

Every $p\notin S$ with $p\mid b^M-1$ divides $x_i(Mm+r)$ by reduction at
$b^r$. Every **fixed** $p\nmid b$, including the excluded denominator primes,
eventually divides $b^M-1$ to arbitrarily high precision: the order modulo
each fixed $p^k$ eventually divides $M$. Hence $b^{Mm+r}\to b^r$ $p$-adically
uniformly in $m$, and $v_p(x_i(Mm+r))\to\infty$. On the shared support the
log error from replacing $I(p^v)$ by its limit is $|\log(1-p^{-v-1})|\ll p^{-2}$
for $v\ge1$. This summable bound and fixed-prime convergence give the uniform
$o(1)$ (first truncate primes, then enlarge $Y$). The remaining primes cost
at most $2Z_{i,r}$. The same comparison gives $I(b^M-1)/F_Y\to1$; the two
products need not be equal.

$\log_B F_Y$ increases weakly to infinity, since eventually every fixed prime
outside $b$ occurs and their reciprocals have divergent sum. Its increments
tend to zero. Indeed $M$ changes only at a prime power $Y=q^u$. Each new
prime has order $Yh$ with $h\mid M_Y/Y$: its order divides the new lcm but
not the old one. By the order-$d$ bound and the divisor sums in §2 the new
log factors total $\ll_b\sum_{h\mid M_Y/Y}\log(2Yh)/(Yh)\ll_b\log^2(2Y)/Y$.

Choose a phase modulo one outside the finite list $\log_B(A_j/(A_ic_i))$
for singular $i$ and all $j$. First crossings of arbitrarily high translates
of that phase have vanishing overshoot. Along the resulting subsequence of
$Y$, the distance to all forbidden phases stays bounded below. By (3), (6)
and Chebyshev's inequality, outside a set of $m$ of upper density $o_Y(1)$,
$\log_B J_i(Mm+r)$ is within any prescribed fixed tolerance of $\log_B(c_iF_Y)$
at valid singular offsets. Taking the tolerance smaller than the phase gap,
the separation survives replacing $J_i$ by $J_i-1$ or $I(x_i)-1$ because
$F_Y\to\infty$ and $I/J_i\to1$. Thus $J_i(Mm+r)\notin K_i$ and its source
cannot have a successor in $U$: a large successor in $U$ would obey (1), and
on these indices $s(x_i)$ grows with $x_i$. This argument does not bound the
jump in advance. Use this subsequence below (any large $Y$ if no offset is singular).

## 4. Choose a level twice: remove equalities, then exclude edges

A monomial template has values $A_i B^e$. Once integral, they stay integral,
and multiplication by $B$ strictly increases their abundancy, which is bounded
by the Euler product on their fixed tail prime support. Thus $s(x)/x=I(x)-1$
is eventually in a compact subinterval of $(0,\infty)$. For a monomial target,
it must be **exactly** $(A_j/A_i)B^h$. Only finitely many such ratios lie in
that interval, each attained at most once per source template. In particular
there are only finitely many edges between monomial templates.

Fix an integer $H>0$ with $B^H$ greater than all monomial abundancies, then an
integer $W>H+\log_B C$. For a large fixed integer $t$, consider levels $L=Mm+t$
and sources $e=Mm+r$, $r\le t+W$. At all nonsingular $r<t/2$ simultaneously,
outside upper density $o_Y(1)$ we have, for valid $e\ge e_0$,

$$
 J_i(e)<B^{t-r}/(2C). \tag{7}
$$

Indeed $|r|\le t-r$ and $t-r>t/2$. By (4), failure forces $Z_{i,r}\gg t-r$
for all sufficiently large $t$. At **finite** $N$, (3) and Chebyshev bound the
probability of any failure by a constant times
$(\sqrt D\,\Delta_Y+o_{M,t+W}(1))^2\sum_{r<t/2}(t-r)^{-2}$.
The uniform error and the summable weights allow the union over arbitrarily
negative offsets *before* taking $N\to\infty$. Separate assertions for each
fixed $r$ would not suffice.

**First choice.** Fix such a $t$ with $t/2\ge e_0$. In the finite band
$t/2\le r\le t+W$, every valid $J_i(r)>1$ has a right-hand interval
$(J_i(r),J_i(r)+\epsilon)$ disjoint from $K_i$, **even if the left endpoint
belongs to $K_i$**. For nonmonomials, (3) and (5) put $J_i(Mm+r)$ inside
that interval outside upper density $o_Y(1)$; invalid offsets stay invalid.
Together with (7) and the singular-offset exclusions this gives arbitrarily
large $T=Mm+t$ such that for *every* nonmonomial and valid $e_0\le e\le T+W$,

$$
 J_i(e)<B^{T-e}/(2C)\quad\text{or}\quad J_i(e)\notin K_i. \tag{8}
$$

For clarity, choose one sufficiently large $Y$ and then arbitrarily large
good $m$. Each candidate $e$ was tested at $r=e-Mm$; (8) is **not** restricted
to one congruence class of $e$.

**Second choice.** Freeze one such $T$ with $T/2\ge e_0$. Choose a fresh
$M=M_Y$ and look at levels $L=Mm+T$. Consider any internal edge $x=x_i(e)$,
$y=s(x)=x_j(e')$ meeting

$$
 x<B^{L+H},\qquad y\ge B^L. \tag{9}
$$

Finite small sources have bounded images and cannot participate high up. By
§1, $r=e-Mm\le T+W$ and $y/x\ge B^{T-r}/C$. Low nonsingular offsets are
excluded by (7) with $t=T$, since $I(x)\le J_i(e)$; singular offsets cannot
give an internal edge by §3. At each remaining nonmonomial offset
$T/2\le r\le T+W$, (3), (5) and $I/J_i\to1$ put $I(x)$ within any fixed
tolerance of $J_i(r)$ outside upper density $o_Y(1)$ when valid. Apply (8)
**at $r$**. In its first alternative the factor-two margin contradicts the
lower bound on $y/x$. Otherwise $J_i(r)>1$ is outside $K_i$, so the phase
$\log_B(J_i(r)-1)$ has positive distance modulo one from all $\log_B(A_j/A_i)$.
Choose the tolerance small enough to retain that gap for $\log_B(I(x)-1)$,
contradicting (1). Both endpoints grow here. Only finitely many tolerances
are needed **after** freezing $T$; no gap uniform in $T$ is asserted.

Thus we can fix one second modulus $M>H$ for which a set of $m$ of **lower**
density at least $1/2$ has this property: every internal edge meeting (9)
has a monomial source. All choices so far depend on the presentation, not on
the orbit or the final cutoff $X$.

## 5. Count outside values, not crossings

At a sufficiently high good level $L$, start below $B^L$ and stop on first
reaching or exceeding $B^{L+H}$. From the **last** vertex below $B^L$ to
that arrival, every edge meets the height inequalities (9), even if some
steps went down. If every vertex of the segment were in $U$, every source
would be monomial. Two or more edges would give consecutive monomial sources,
impossible above the finitely many monomial-to-monomial target heights.
One monomial edge from below $B^L$ cannot span the interval either, by the
choice of $H$. Thus some edge meeting (9) has an endpoint outside $U$.

For a finite example of why the **last** crossing matters, consider
$6500\to8788\to7872\to13464\to28656$. For thresholds $2^{13}$ and $2^{14}$
the segment starts at $7872$, not $6500$: the orbit fell back below $2^{13}$.
These example thresholds are not asserted to have the good-level property.

Stop the unbounded orbit at its first vertex $\ge X$. There are
$g_X\gg_{b,(P_i)}\log X$ good levels with $B^L$ above the seed and $B^{L+H}\le X$,
for **all sufficiently large** $X$ by lower density for the **fixed** second
modulus. Each such level has a witnessing edge in this stopped path. A single
edge $x\to y$ can witness only integer levels in

$$
 \log_B x-H<L\le\log_B y.
$$

Here $x<X$ even for the last, overshooting edge. The bound
$I(x)\ll\log\log(3x)$ follows by taking $z=\max(3,\log(3x))$: primes through
$z$ cost $O(\log z)$ by Mertens, and the log factors at larger primes total
at most $2\log_2(x)/z$. Thus $y/x<I(x)\le C_0\log\log(3X)$ for an absolute
$C_0$. An edge accounts for at most $K_X=H+2+\max(0,\log_B(C_0\log\log(3X)))$
levels, which is $O_{B,H}(1+\log\log\log X)$. All vertices on an
unbounded deterministic orbit are distinct, so an outside vertex is incident
to at most two witness edges. At most the final vertex exceeds $X$. We have
at least $g_X/(2K_X)-1$ distinct outside values through $X$, up to the finite
changes in §1. This proves the bound. A bounded orbit terminates or repeats
because it has only finitely many possible values.

**Verification boundary.** The [exact regressions](../tests/test_orbit_polynomial_templates.py)
check finite identities, divisibility and crossing examples, not the density
or the all-$X$ conclusion. The argument adapts omr-oai’s [local averaging on
exponents][averaging]; it does not assume a recurrence or automaticity of the
orbit. It gives no test for whether 276 escapes and does not resolve
Catalan–Dickson.

[proposal]: https://github.com/q5m-ai/aliquot/pull/36#issuecomment-7359674334
[averaging]: https://github.com/q5m-ai/aliquot/issues/30#issuecomment-7336856546
[mertens]: https://terrytao.wordpress.com/2013/12/11/mertens-theorems/
