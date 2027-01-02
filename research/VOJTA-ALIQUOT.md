# What the truncated Vojta inequality would force on one aliquot orbit

**Conditional argument for review, not a resolution of Catalan–Dickson.**
We assume [Theorem A of OpenAI's *Vojta’s conjecture and strong Bombieri–Lang*][V]
(December 11, 2026), just over $\mathbb Q$ for rational points. This is the
input from the arithmetic tensor geometry work. The [release][release] distinguishes stages of verification.
I checked the statement, not the proof or the [Lean development][lean]. The
aliquot deductions here are not claims of that manuscript and are not formalized.

Write $s(n)=\sigma(n)-n$, $R(n)=s(n)/n$, $\omega(n)$ for the number of distinct
prime divisors, and $\operatorname{rad}(n)$ for their product. Logs are natural.
There are two consequences of the same height calculation:

1. **One step, with no restriction on the output.** Suppose along a sequence
   $n\to\infty$ that, apart from a factor $n^{o(1)}$, $n$ consists of a fixed
   number of prime powers whose bases are all $n^{o(1)}$. The primes and
   exponents can change. Then
   $$\log\operatorname{rad}(s(n))=(1+o(1))\log n.$$
   In fact the primes occurring **exactly once** in $s(n)$ have product
   $n^{1+o(1)}$. Thus concentrating nearly all the size in a few high powers
   cannot continue even for two adjacent terms.
2. **One orbit.** On an orbit eventually having at most two distinct primes per
   term, the maximum $M_T$ through time $T$ satisfies
   $$\log M_T\ll_{n_0} T\,\frac{\log\log T}{\log T}.$$
   The same conclusion holds if the restriction is imposed **only at sources
   with $R(n)>1/2$**. This is a bound on speed, not on $M_T$ independently of
   $T$. The proof below gives a necessary condition on *every* escaping orbit.

The second question comes from [Omar Ismail's issue #32][issue]. Its proposed
unconditional estimate on the two-prime tail is $O_{n_0}(T/\log\log T)$.
The affine iteration and large-prime count below adapt [his
first-crossing argument][count]. We use the height inequality to handle
**both exponents growing simultaneously**, not to assume that one stays small.

[A block version for losses of 3](VOJTA-LOSS-FREQUENCY.md) applies the same height inequality to the derivatives of several successor equations simultaneously, including a polynomial alternative for the exceptional set.

## The condition on an unrestricted escape

A positive nonrepeating orbit tends to infinity: each finite set can be visited
only finitely often. On such an orbit, let $v$ be the first index with
$n_v\ge X$, and $u-1$ the last index before $v$ with $n_{u-1}<\sqrt X$.
Take $X$ large, $H=\log X$, and fix $0<\varepsilon<1/4$. Set

$$B_X=\sum_{u\le i<v,\ \omega(n_i)\ge3}\log^+\!\big(2R(n_i)\big),
\qquad \log^+ t=\max(0,\log t).$$

**Crossing bound.** There is a $\delta=\delta(\varepsilon)>0$ such that, for
all sufficiently large $X$, at least one of the following holds:

- $B_X\ge H/5$;
- between $u$ and $v$ there are at least $H/(5\log 2)$ blocks, disjoint in
  their **steps**, of the following form:

$$
 x=2^a p^b\ \longrightarrow\ z_0>z_1>\cdots>z_r>x,\qquad
 z_j=2^{A_j}q_j\quad(0\le j<r).
$$

Here $p$ and the $q_j$ are odd primes, $p\le H^2$, $a,b\ge1$, $A_j\ge2$,
$q_j>z_j^{1-\varepsilon}$, and **each block** satisfies

$$\sum_{j<r} A_j\ge\delta H,\qquad
 r\ge \frac{\log H}{4\log\log H}.$$

Thus the second alternative requires many *net rises* in spite of long
intervening declines. No condition is imposed on the factorization of $z_r$.
The factor 2 in $B_X$ allows a source with three or more primes to be charged
for an unfinished rise just before it. A drop by at least half pays for that
rise completely.

## 1. Getting a radical bound without assuming away the exceptional set

Applying ordinary $abc$ just to $n+s(n)=\sigma(n)$ would count the primes
of $\sigma(n)$ too. Instead we retain the individual prime-power coordinates
and use the fact that the divisor sum is linear in **each** of them separately.

For $w\in\mathbb Q^\times$, write $h(w)=\log\max(|a|,b)$ and
$\rho(w)=\log\operatorname{rad}(|ab|)$ for $w=a/b$ in lowest terms, $b>0$.
Use the usual projective height, the log of the maximum absolute entry in
primitive integer coordinates. Our input is the following specialization of
[Theorem A][V]: on a smooth projective integral variety $Y/\mathbb Q$
with reduced simple normal crossings divisor $D$ and ample $L$, for every
$\eta>0$, off a proper closed set,

$$h_{K_Y+D}(P)\le N^{(1)}(D,P)+\eta h_L(P)+O(1)\tag{1}$$

for rational points. The truncated count adds $\log l$ **once** for each
prime $l$ where the point reduces into $D$, outside finitely many bad primes.
The dimension and pair are fixed before applying (1).

### A multiaffine calculation

Let $H\to\infty$. Let $X_1,\ldots,X_d$ be powers of distinct primes with
$\log X_i\asymp H$ and $\rho(X_i)=o(H)$, with $d$ fixed. Let

$$F=\sum_{I\subseteq\{1,\ldots,d\}} c_I X^I,\qquad X^I=\prod_{i\in I} X_i,$$

where every $c_I$ is a nonzero rational of height $o(H)$, allowed to vary.
Assume $F\ne0$ at the points in question. We claim that (1) implies

$$\rho(F)\ge \sum_i\log X_i-o(H).\tag{2}$$

**How we use (1).** If (2) fails, take a sequence missing it by at least
$\xi H$ for some fixed $\xi>0$. Among irreducible closed $\mathbb Q$-varieties
containing infinitely many of the tuples $(X_i,c_I)$ choose one of least
dimension, $V$, and pass to those points. Every proper closed subset of $V$
now contains only finitely many of them. Write $K=\mathbb Q(V)$ and regard
the coordinates as rational functions in $K$.

For any *fixed finite* list $f_j\in K^\times$, take a smooth projective model
of $K$ on which these functions give morphisms to $\mathbb P^1$ and the reduced
union $D$ of their zero and pole divisors has simple normal crossings. This is
the usual characteristic-zero resolution applied to the graph and boundary.
The points lift on a dense open, and still eventually avoid each proper closed
set. Their ample height is $O(H)$: the rational map from $V$ to a projective
embedding of the model is given on an open by fixed polynomials after clearing
denominators. Away from finitely many primes, reduction into $D$ implies some
$f_j$ reduces to zero or infinity, by spreading out these morphisms and the
support equality. Thus $N^{(1)}\le\sum_j\rho(f_j(P))+O(1)$.

If $\omega_0,\ldots,\omega_m$ are rational top forms, not all zero, regular
off $D$ with at most simple poles on $D$, then

$$h([\omega_0(P):\cdots:\omega_m(P)])\le\sum_j\rho(f_j(P))+o(H).\tag{3}$$

Indeed these are sections of $K_Y+D$, evaluated in any common frame. The
height of their projective values is at most $h_{K_Y+D}+O(1)$ off the base
locus: resolving the linear system subtracts an effective base divisor, whose
height is bounded below away from its support. Apply (1) for each fixed $\eta$
then let $\eta\downarrow0$. The finitely many discarded points can depend on
$\eta$. This does **not** assert a uniform error over varying varieties.

**Why the $X_i$ remain independent of the small coefficients.** Let $S$ be
the subfield of $K$ of functions whose values have height $o(H)$, including
zero. It is a field by the height inequalities for sums, products and inverses.
Pick a transcendence basis $u_1,\ldots,u_m$ from the original coordinates;
all have $\rho(u_j(P))=o(H)$. Write $D_j$ for the derivations dual to the
basis $d\log u_j=du_j/u_j$ of differentials of $K/\mathbb Q$.

For any $g\in K^\times$ with $\rho(g(P))=o(H)$ we have $D_j g/g\in S$.
In (3) use the list $u_1,\ldots,u_m,g$, the wedge of the basis and the wedge
with its $j$-th factor replaced by $d\log g$. Their ratio is $D_jg/g$.
A wedge of logarithmic differentials has at most simple poles: at a prime
divisor with parameter $t$, each factor is an integer multiple of $dt/t$
plus a regular form, and two copies of $dt$ wedge to zero.

Suppose there were a polynomial relation over $S$ among the $X_i$. Choose
one with the fewest nonzero monomials, writing it as $\sum g_\nu=0$ with
$g_\nu=b_\nu X^\nu$, $b_\nu\in S^\times$. Each $g_\nu$ has $\rho=o(H)$
since $\rho(b_\nu)\le2h(b_\nu)$ and the remaining primes divide the $X_i$.
Fix one index $\mu$. Differentiate and subtract $(D_jg_\mu/g_\mu)\sum g_\nu$.
This gives a relation over $S$ with the $\mu$ term missing, so minimality forces
all $D_jg_\nu/g_\nu$ to agree for each $j$. Hence each $g_\nu/g_\mu$ has zero
differential and is algebraic over $\mathbb Q$ in characteristic zero. Its
values have bounded height. But a quotient of two different monomials in the
$X_i$ has height $\gg H$ by distinctness of their prime bases. The coefficients
of height $o(H)$ cannot cancel that height. This contradiction proves the
independence. In particular, we have not presumed that the original points
avoid the exceptional locus on a full coordinate space.

**The forms giving the full height.** Complete the $X_i$ to a transcendence
basis by adjoining a transcendence basis $t$ of the coefficient field
$\mathbb Q(c_I)$ chosen from the coefficients. This works by the independence
just proved. Let $\Omega$ be the wedge of the $d\log X_i$ followed by the
$d\log t_j$. Use the forms

$$\omega_I=\frac{c_I X^I}{F}\,\Omega.$$

They have at most simple poles, including on exceptional divisors. To see this,
write $F=A+X_1 B$ and wedge with the logarithmic differentials of the remaining
variables and parameters. In this wedge, replacing $d\log X_1$ by
$d\log(X_1/F)$ multiplies it by $A/F$; replacing it by $d\log F$ multiplies it
by $X_1 B/F$. The derivatives of $A,B$ are spanned by the remaining
differentials. For the desired monomial choose the first replacement if
$1\notin I$, the second otherwise; recurse on $A$ or $B$ in the **remaining**
wedge. This writes $\omega_I$ itself as a wedge of logarithmic differentials.
The displayed formula shows it is regular off the zeros and poles of the
$X_i,c_I,F$, so auxiliary subpolynomials do **not** enter the count in (3).

The projective values of the forms are $[c_I X^I]_I$. Their height is
$\sum_i\log X_i+o(H)$: without the coefficients the vector contains $1$ and
$\prod_i X_i$, and coordinatewise scaling changes its height by at most
$\sum_I h(c_I)$. Equation (3) now proves (2), a contradiction.

### Applying (2) to an unrestricted successor

Write $n=m\prod_i p_i^{e_i}$ with the displayed powers exact, $m=n^{o(1)}$,
$p_i=n^{o(1)}$ and boundedly many displayed primes. Along a putative sequence
of failures pass to a subsequence on which the number of powers is fixed and
each $\log(p_i^{e_i})/\log n$ converges. Absorb powers with limit zero into
$m$. Take $H=\log n$, $X_i=p_i^{e_i}$. Now

$$s(n)=\sigma(m)\prod_i\frac{p_i X_i-1}{p_i-1}-m\prod_i X_i.$$

Every coefficient has height $o(H)$, and none vanishes: even the leading
coefficient is positive since $\sigma(m)\ge m$ and $p_i/(p_i-1)>1$.
Thus (2) gives the asserted lower bound. For the other direction use
$s(n)\le n\log n$ by summing reciprocal divisors. For any positive $y$,
$\prod_{q\parallel y}q\ge\operatorname{rad}(y)^2/y$, proving the assertion
about primes of exponent one. Also $\gcd(n,y)\le\operatorname{rad}(n)y/\operatorname{rad}(y)$,
so for $y=s(n)$ the [lost factor](PRIME-EXPONENT-LOSSES.md)
$n/\gcd(n,y)$ is $n^{1-o(1)}$ here.

## 2. Why one rise can force a long sequence of declines

Consider a rising step from $x=2^a p^b$ in $[\sqrt X,X)$ with $p\le H^2$ odd
prime. If $b$ is even, $s(x)$ is odd. If this next source has at most two
primes, its ratio is $<1/2$ for all sufficiently large $X$. Indeed its radical
is $x^{1+o(1)}$ by §1. Without a factor 3 its abundancy is at most
$(5/4)(7/6)<3/2$. For $3^d q^e$ with $q>3$, we must have $3^d=x^{o(1)}$
and $q=x^{1+o(1)}$, so $(3/2-1/(2\cdot3^d))q/(q-1)<3/2$; a pure power
of 3 also suffices. Since $R(x)<2$, these two steps lose size overall.

Let $b$ be odd, so $z_0=s(x)$ is even. At a term $z=2^A q$ with $q$ odd
prime the actual next term is even and equals

$$F_A(z)=(1-2^{-A})z+2^{A+1}-1.$$

After any sequence of such steps with all $A\ge2$, the current term has form

$$z=\frac{M s(x)+C}{2^K},\qquad K=\sum A,\quad (M,C,K)_{\rm initial}=(1,0,0).$$

Appending $A$ replaces this triple by

$$((2^A-1)M,\ (2^A-1)C+2^{K+A}(2^{A+1}-1),\ K+A).\tag{4}$$

Here $M$ is odd, $C\ge0$ and $\log(M+C+1)=O(K+1)$, by (4) or by summing
the translated constants after dividing by $2^K$. For a nonempty word,
$C\equiv 2^K\pmod{2^{A_{\rm last}}-1}$, so $M\nmid C$.

**As long as $K=o(H)$, $\log\operatorname{rad}(z)=\log x+o(H)$.** Put
$U=2^a$, $V=p^b$. Expanding $s(x)=(2U-1)(pV-1)/(p-1)-UV$ gives

$$(p-1)2^K z=M((p+1)UV-pV-2U+1)+(p-1)C.\tag{5}$$

If both powers have log size comparable to $H$, all four coefficients are
nonzero of height $o(H)$. If $\log U=o(H)$, the constant in the polynomial
in $V$ is odd, hence nonzero. If $\log V=o(H)$, the constant in the formula
for $2^K z$ as a polynomial in $U$ is $C-M\sigma(V)$, nonzero by $M\nmid C$
or by $C=0$ initially. The linear coefficients are positive. As in §1, passing
to a subsequence covers all relative sizes. The scalar on the left costs
$o(H)$ in height, and (5) gives $\log z\le\log x+o(H)$ directly.
This proof uses a fixed number of coordinates **regardless of the word length**.

Consequently for a sufficiently small fixed $\delta>0$ and all large $X$,
whenever $K<\delta H$ and $x\le z\le2x$, an even $z$ with $\omega(z)\le2$
must be $2^A q$ with $q>z^{1-\varepsilon}$ prime. Otherwise take failures
with $X\to\infty$, $K/H\to0$; a composite odd prime power has radical at
most $2\sqrt z$, and a prime below the cutoff also contradicts the bound.
Each such step strictly decreases since $q>2^{A+1}-1$.

If $A=1$, $R(z)=1/2+3/z$ cancels even the initial rise for large $x$:
$R(x)\le 2-c/\sqrt{x}$ for an absolute $c>0$. For $p\ge5$ use $R(x)<3/2$;
for $p=3$ expand $(2-1/U)(3/2-1/(2V))-1$. We stop at this step, **before**
appending 1 to (4). The restriction matters: $80\to106\to56$ has
$s(80)=7\cdot 2^4-6$ and $F_1$ cancels the constant exactly.

### How many steps to spend $\delta H$?

We use [Yu's estimate as stated by Bugeaud–Kaneko, Theorem 2.1 (2.2)][yu].
For nonzero integers $L,N$ with $Lp^b+N\ne0$ it gives

$$v_2(Lp^b+N)\ll (1+\log\max(|L|,|N|))\log(2p)\log(3b).$$

Use the rational bases $p,-L/N$ with exponents $b,1$, and add $v_2(N)$.
All implicit constants here are absolute. Write (5) as

$$U M ((p+1)V-2)+E,\qquad E=M+(p-1)C-Mp^{b+1}.$$

In fact $E=(p-1)(C-M\sigma(V))\ne0$. Set $J=1+\log(2p)$ and
$D=C_0(\log H)^2$ with a sufficiently large absolute $C_0$.
Since $p\le H^2$ and $b=O(H)$, both $\log(2p)$ and $\log(3b)$ are
$O(\log H)$. Taking $L=-Mp$ and $N=M+(p-1)C$ gives coefficients of
log size $O(K+J)$, so Yu's estimate gives $v_2(E)\le D(K+J)$.
If $a>v_2(E)$ then $v_2(E)=v_2(p-1)+K+A$, so this bounds $A=v_2(z)$ too.
In all cases applying the estimate to (5) as a linear polynomial in $V$ gives
$A\le D(K+J+a)$: the two coefficients have log size $O(K+J+a)$ and the
constant $M(1-2U)+(p-1)C$ is odd.

Until the first time $a\le v_2(E)$, $K+J$ grows by at most a factor $1+D$
per step. At that time, switching to $K+J+a$ costs at most one additional
factor $1+D$, and thereafter this larger quantity grows by at most $1+D$
per step. Thus after $r$ steps $K\le J(1+D)^{r+1}$. Since $J=O(\log H)$
and $\log(1+D)=2\log\log H+O(1)$, for $r<\log H/(4\log\log H)$ we have

$$\log\!\big(J(1+D)^{r+1}\big)\le (1/2+o(1))\log H.$$

Hence $K\le H^{1/2+o(1)}=o(H)$, too small to reach $\delta H$.

## 3. Account for the whole crossing

Read the steps from $u$ to $v$ in order, never using a step twice. Charge each
source with $\omega\ge3$ to $B_X$. At sources with $\omega\le2$ we may pass
over any single nonincrease. An increase must start at $2^a p^b$ with $p$
odd prime, since odd sources with at most two primes have ratio below $7/8$.
If a rise or an unfinished block of §2 runs into a source with $\omega\ge3$,
consume that step too: the whole gain is at most $\log^+(2R)$ there. An
unfinished block at $v$ costs at most $\log 2$ once.

For $p\le H^2$ apply §2. Stop a block as soon as it has returned to or below
$x$, or after the first step taking $K$ to at least $\delta H$, or on the
interruption just described. In the second case, if still above $x$, retain
the block in the crossing bound. Its log gain is at most $\log 2$.

**Large $p$ cannot supply the missing gain.** Here are the details of the
[large-prime count][count] with the cutoff used here. Group $p>H^2$ by
$P=2^k\le p<2P$, and put $Y=P/k^3$. A rise has log gain $O(1/P)$ since

$$R(2^a p^b)\le 1-2^{-a}+2/(p-1).$$

Assume the next term $y$ is still a source with at most two primes; otherwise
use the interruption rule. If $y$ is odd, take both steps together for a net
loss. Write even $y=2^A q^c$ or $2^A$. When $2^A<Y$, if the odd prime is
absent or $q>16Y$, then $R(y)\le 1-1/Y+2/(16Y-1)$ and again the product is below 1.
For $2^A<Y$ and $q\le16Y$, there are $O(kYH)$ possible $y$ by counting
$A,q,c$. Each occurs at most once, so charging just the first step costs
$O(H/k^2)$ in total in this band.

Otherwise $2^A\ge Y$, and the initial increase forces $2^a>(p-1)/2\ge Y$.
Hence $2^{v_2(\sigma(p^b))}\ge Y$ by $x+y=\sigma(x)$. Here $b$ is odd and
$v_2(\sigma(p^b))=i+v_2(b+1)-1$ for $i=v_2(p+1)$ by lifting the exponent.
For each $i\le k+1$ there are $O(P/2^i)$ possible $p$ and $O(H2^i/Y)$
possible $b$ by counting multiples of the required power of two in $b+1$.
There are $O(H)$ choices of $a$. Charging the first step only costs
$O(k H^2/Y)$ in this band. Summing both costs over $k\ge\lfloor\log_2 H^2\rfloor$
gives $O(H/\log H+(\log H)^4)=o(H)$.

Since $s(n)\le n\log n$, $n_u\le\sqrt X\log X$. If $N$ blocks were retained,
we obtain

$$H/2-O(\log H)\le\log(n_v/n_u)\le B_X+N\log 2+o(H).$$

This proves the alternatives. When every sufficiently late source with
$R>1/2$ has at most two primes, $B_X=0$ eventually. Thus the first crossing
takes $\gg H\log H/\log\log H$ steps. For $X=M_T$ we have $v\le T$ and
$H=O_{n_0}(T)$ in this case, since each late ratio is below 2. If
$H\ge\sqrt T$ then $\log H\asymp\log T$; otherwise the claimed speed bound
already holds. Bounded orbits need no crossing argument.

## What is missing

The height estimate forces a large radical, **not a decrease**. For example,
$108\to172\to136\to134$ rises and then makes two prime-cofactor declines
while still above 108. The next step to 70 wipes out the gain. We cannot
force that last kind of drop often enough: when $A$ is large the multiplier
$1-2^{-A}$ is close to one. Nor does (2) prevent a large $B_X$. Even the
squarefree sources $30q$ for primes $q>5$ have $R(30q)>7/5$. These are
individual steps, not an invariant family.

To contradict escape by this argument one needs an upper bound on the **combined
net log gain** from the two alternatives strictly below $H/2$ by a fixed fraction
on arbitrarily high last-to-first crossings. No such bound or invariant escaping
family is obtained. The [finite arithmetic checks][checks] test the two examples
and the identities in (4)–(5), not (1), its asymptotic consequences or escape.

[V]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L223-L290
[release]: https://github.com/openai/math/tree/0364b3e06d1c3b91010358658966a9ae79491f15
[lean]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/lean/OAI/NumberTheory/Vojta/Main.lean#L41-L60
[issue]: https://github.com/q5m-ai/aliquot/issues/32
[count]: https://github.com/q5m-ai/aliquot/issues/32#issuecomment-7355388408
[yu]: https://irma.math.unistra.fr/~bugeaud/travaux/NonzeroSunitsRev.pdf#page=4
[checks]: ../tests/test_vojta_aliquot.py
