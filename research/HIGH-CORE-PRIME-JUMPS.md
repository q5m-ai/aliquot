# Four factors at high cores: how large must the upward prime jumps be?

**Theorem (omr-oai, [issue #26](https://github.com/q5m-ai/aliquot/issues/26),
proposed with Codex).** Iterate the ordinary map $s(n)=\sigma(n)-n$ while
positive. Write $p=P(n)$ for the largest prime factor of $n>1$, call
$n$ **high** if its core $c(n)=n/p$ is at least 20, and count prime factors
with multiplicity in $\Omega$. If an orbit escapes and $\Omega(n)\le4$ at
every sufficiently late high term, then for **each fixed** $\beta<4/11$,
infinitely many **high sources** $n$ on that orbit satisfy

$$P(s(n))-P(n)>P(n)^\beta.$$

Escape means the orbit neither terminates nor repeats. The audit proves a
necessary condition, not an exclusion of escape. Nothing is assumed about
jumps from low sources. We audit the reduction first, then the short
linear argument and the longer conic argument. A [second theorem](#4-separation-within-a-term)
concerns separation of the two primes **in one term** of a $6rp$ run. Its
exponent $3/5$ is not an exponent for jumps to the next term. The companion
[growth-ratio theorem](FOUR-FACTOR-GROWTH-RATIOS.md) uses both obstructions
to bound how sharply the relative growth of the orbit must turn upward.

## 1. Reduction under a one-sided square-root bound

Assume in addition that eventually $q=P(s(n))\le p+J(p)$ at high sources,
where $0\le J(p)=o(\sqrt p)$. We show that a whole tail must then consist of
$6rp$ with distinct primes $3<r<p$. On an escape the terms are distinct and
tend to infinity. Even a low core has at most four factors ($2^5>19$), so
eventually $n\le p^5$ at **all** terms and their largest primes tend to
infinity. All estimates in this reduction are on that tail.

**Bounds that allow repeated primes.** Put $a=n/p$ and $I(n)=\sigma(n)/n$.
Scaling the proper divisors of $a$ by $p$ and adding the distinct divisor 1
gives $s(n)\ge p\,s(a)+1$. Increasing the exponent of $p$ in $a$ by one
multiplies $I(a)$ by at most $1+1/p$, so $I(n)\le I(a)(1+1/p)$ even if
$p\mid a$. For a high source let $b=s(n)/q$. For each fixed integer $k\ge1$,
if $s(a)\ge k$ then $b\ge(kp+1)/(p+J(p))>k-1$ eventually, hence $b\ge k$.
In particular $b\le k$ forces $s(a)\le k$ (apply the bound at $k+1$).
This is not the strict inequality one would get from $q\le p$.

At a high term $\Omega(a)\le3$. The only such cores with $I(a)\ge2$ are
$20,28,70$ and $6r$ ($r\ge5$ prime); there is a **uniform** bound
$I(a)\le108/55$ on the others:

* For odd $a$, the first copies of $3,5,7$ give the three largest available
  multipliers, bounding $I(a)$ by $(4/3)(6/5)(8/7)$. A second or later copy
  of any odd prime contributes a ratio at most $13/12<8/7$.
* Pure powers of 2 in this factor budget are low. Cores $4r$ with odd prime
  $r$ are low, $20,28$, or have $I(a)\le(7/4)(12/11)=21/11$.
* With exactly one factor 2, a single odd prime in a high core is at least 11.
  For two odd factors, $3,3$ gives 18, and $3,r$ gives $6r$. A repeated
  $r\ge5$ gives at most $(3/2)(31/25)$. Of the other distinct pairs $5,7$
  gives 70; the rest give at most $(3/2)(6/5)(12/11)=108/55$.

The listed exceptions are nondeficient by multiplicativity. The uniform gap
and $p\to\infty$ imply strict descent at all other high sources.

### What follows a core $6r$?

Write $s(6rp)=6M$. By the divisor sum, $M=(r+2)(p+2)-2$ if $r<p$, but
$M=(p+1)^2+1$ if $r=p$. Both are coprime to 6: they are odd; modulo 3 the
factors $r+2,p+2$ are 0 or 1, and a square plus 1 is nonzero. If $6M$ is
low its core must be 6 (divisible by 6, not by 4 or 9), so $M$ is prime.
If high, $\Omega(M)\le2$. The prime case in either event gives $q=M\ge 7p$
for large $p$, impossible under the jump bound. Thus $M=tu$ with primes
$5\le t\le u=q$.

In the square case put $L=p+1$. From $tu=L^2+1$ we have $t<L<u$ ($t=L$
cannot divide $L^2+1$). With $x=u-L$, $y=L-t$ one gets $L(x-y)=xy+1$.
Thus $x>y\ge1$ and $x^2>xy\ge L-1=p$: the upward jump $u-p$ exceeds
$\sqrt p$. This rules out all late $6p^2$, not just those followed by a
distinct pair. Consequently one late distinct $6rp$ forces another, and
then an entire such tail.

### The finite exceptional cores

Assume no such tail occurs. Cofactor primes of fixed cores are now large
and coprime to them, so $s(ap)=s(a)p+\sigma(a)$ there. In the following
comparisons the **endpoint is high**; descent in value only at a low endpoint
would not suffice.

* **28.** $28p\mapsto28(p+2)$. Its large largest prime leaves a core divisible
  by 28, so the four-factor bound forces $p+2$ prime. Repeating forces $p+4$
  prime, impossible modulo 3. Thus core 28 cannot occur late.
* **20.** $20p\mapsto m=22p+42=bq$. Core transfer gives $b\ge22$; $4\mid b$
  and $3\nmid b$. Thus $b=4r$ with $r\ge7$ prime. Core 28 was excluded, and
  $11\nmid m$, so $r\ge13$ and $I(b)\le I(52)=49/26$. Since
  $s(b)\ge1+b/2\ge27$, the next term is high. Its ratio to $20p$ is at most
  $(11/10)(23/26)+o(1)<1$: multiply $m/(20p)$ by $I(m)-1$.
* **70.** $70p\mapsto m=2(37p+72)=bq$, with $b\ge74$, $2\parallel b$ and
  $3\nmid b$. Unless $b=110$, we have $I(b)\le I(130)=126/65$. For two
  distinct odd factors the largest possibilities for abundancy are the pairs
  $5,13$ or $7,11$ (the pair $5,7$ is too small); a single or repeated prime
  contributes no more than $1+1/5+1/25$. Again $s(b)\ge1+b/2$ forces a
  high endpoint. The two-step ratio is at most $(37/35)(61/65)+o(1)<1$.
* **70 through 110.** If $m=110q$, then $s(m)=2(53q+108)$ has core $b'\ge106$
  with $2\parallel b'$ and $3\nmid b'$. The same classification, **including**
  110, gives $I(b')\le108/55=I(110)$. Since $s(b')\ge1+b'/2$, one more
  step ends high with three-step ratio at most $(37/35)(53/55)^2+o(1)<1$.

### Low excursions, including the exit step

**Pinned inputs.** [PR #23](https://github.com/q5m-ai/aliquot/pull/23) was
open at `411aaa4cbeb17db630039110ae851fb75f4284c2` at audit. We use the
[core-19 theorem, §§5.1 and 6][low] and the [peak bound after a prime square][peak],
both at **`7536297861d083972f58e0a1919ca959dca5ea9b`**, not an assumption
that the PR has merged. Here is the dependency check.

[low]: https://github.com/q5m-ai/aliquot/blob/7536297861d083972f58e0a1919ca959dca5ea9b/research/approaches/size-change-termination/REPORT.md#the-core-19-theorem
[peak]: https://github.com/q5m-ai/aliquot/blob/7536297861d083972f58e0a1919ca959dca5ea9b/research/SQUARE-EXCURSION-HEIGHT.md#how-much-of-a-square-can-the-low-cores-recover

* At a low $du$ the prime $u>50$ eventually and $s(du)=s(d)u+\sigma(d)$.
  Outside $6,12,18$ the cores are deficient with $\sigma(d)<50$, so even the
  exit step decreases. Odd cores stay odd; for $2,4,8,10,14,16$ the outputs
  modulo 3 are $u,1,u,2u,u,1$. None enters $6,12,18$ while still low.
* Within the growing low cores, 6 can go to 6 at most once consecutively
  (the prime triple obstruction), or to 18. From $18u$, a return to 18 in
  $\{6,18\}$ has prime $v=(7u+13)/6$ (A), or $v=(7u+17)/6$ (B) via the
  **prime** $(7u+13)/2$. Indeed $s(18u)=3(7u+13)$, and in the latter case
  the intermediate prime is 1 modulo 3, so cannot make a $6\to6$ edge.
  Testing both guards modulo 5 gives only loops $2\xrightarrow{A}2$,
  $3\xrightarrow{B}3$ and off-loop edges $2\to1,3\to4,4\to1$.
  In particular B is blocked at 1 by its *intermediate* prime. A finite
  stretch of returns has an initial constant branch and at most two further
  returns. In $h$ constant-branch returns, $v+d=(7/6)^h(u+d)$ for the last
  prime, with $d=13$ or 17, and $6^h\mid u+d$. Thus $v+d\le(u+d)^\gamma$,
  $\gamma=\log_6 7$. No infinite stretch is possible. At core 12 the only
  low targets are 4 and 12, with $v'+7=(4/3)(v+7)$ on a self-return, also
  impossible indefinitely by divisibility. This proves high visits recur.
* For the peak after $p^2\to p+1$ low, the initial steps at core 6, the
  off-loop returns at 18 and an unfinished return cost only boundedly many
  affine steps. During the long constant-branch run the checkpoints grow up
  to $O(p^\gamma)$, and each intermediate B prime is affine in the preceding
  checkpoint prime, so it too is $O(p^\gamma)$. A subsequent
  $18u\to12v$ has $4(v+7)=7u+41$, so $v+7\not\equiv0\pmod{41}$. The
  ratio $4/3$ has order 40 modulo 41 (powers 20 and 8 are $-1$ and 18).
  Forty successive shifted cofactors would hit 7, making a cofactor
  divisible by 41. For direct square entry to 12, $p=12(v+7)-85$ prevents
  zero shift modulo 5, where $4/3$ has order 4. Thus a second long growing
  stretch cannot start at 12. Deficient low steps only decrease. Including
  the one step **out** of the low class, the whole segment **after** the
  square through the next high value is $O(p^\gamma)$, with an absolute
  constant and no bound on low-source jumps.

Now suppose a high $ap$ enters a low $bq$. If $b\notin\{6,12,18\}$, then
$bq\le19(p+J(p))<20p\le ap$, with descent continuing to the next high
term. Otherwise core transfer gives $s(a)\le18$. For even $n$, $a$ is even
and $1+a/2\le18$ leaves even $20\le a\le34$. Only 22 and 26 have
$s(a)\le18$; their successors $14p+36$, $16p+42$ are nonzero modulo 3.
For odd $n$ the even successor implies odd $\sigma(n)$, hence a square by
divisor pairing. Then $p\mid a$; unless $a=p$ its proper divisor $p$ is
too large for $s(a)\le18$. This leaves $n=p^2$, whose next high value is
$O(p^\gamma)<p^2$ eventually since $\gamma<2$.

From any sufficiently late high visit we can therefore move to a strictly
smaller **later high** value: cross a low excursion, take a decreasing high
edge, or take the two- or three-step block above. Equality on a single edge
is a fixed point, not escape. Infinite descent is impossible. This proves
the reduction to the distinct $6rp$ tail.

## 2. Three edges and the cube-root scale

On such a run, $r_{i+1}p_{i+1}=(r_i+2)(p_i+2)-2$. Put $x=r_i+2$, $y=p_i+2$
and $(u_i,v_i)=(r_{i+1}-x,p_{i+1}-y)$. The equation for one edge is

$$u_i y+v_i x+u_i v_i=-2. \tag{1}$$

Both coordinates are even, so their gcd is 2 by (1); neither is zero since
$x,y>2$. Nor is $u_i+v_i=0$: that would give $u_i=-v_i=\pm2$ and
$u_i(y-x)=2$, impossible for the even difference of two odd primes.

Parallel vectors must be equal or opposite by their gcd. For consecutive
edges, the new base is $(x+u+2,y+v+2)$. Substitution in (1) for an equal
vector gives $(u+1)(v+1)=1$; the only nonzero possibility $u=v=-2$ would
give $x+y=3$. For an opposite vector substitution gives $u+v=2$. This can
happen: $546=6\cdot7\cdot13\to798=6\cdot7\cdot19\to1122=6\cdot11\cdot17$
has vectors $(-2,4),(2,-4)$. But the second vector then has sum $-2$, so
cannot be followed by its opposite. **Every three consecutive edges contain
a consecutive nonparallel pair.**

Let $P=p_0$. If three steps have $|\Delta p|\le h=cP^{1/3}$, then $p_i\asymp P$
and $|v_i|\le h+2$. Since $p_{i+1}u_i=-2-v_i(r_i+2)$, also $|u_i|\ll h$
for sufficiently large $P$. At the nonparallel pair write $(u,v),(u',v')$.
The two equations at the **same base** $(x,y)$ have rows $(v,u),(v',u')$ and
right sides $-2-uv$, $-2-u'v'-u'(v+2)-v'(u+2)$. The determinant is a
nonzero integer. Cramer's rule gives $P\ll y\ll h^3$, impossible for a
sufficiently small absolute $c$. This is an **absolute** jump obstruction;
a negative edge alone need not supply any upward jump.

## 3. A longer block: the exponent below $4/11$

Fix $1/3<\lambda<4/11$, $H=P^\lambda$. We rule out $K=\lfloor P^\eta\rfloor$
consecutive steps with $|\Delta p|\le H$, for $P$ sufficiently large. In
what follows it suffices to choose $\eta>0$ so small that

$$13\eta+11\lambda<4,\qquad 4\eta+4\lambda<3/2,\qquad 2\eta+2\lambda<1.$$

### A single quadratic through every adjusted point

We have $p_i=P+O(KH)\asymp P$. Equation (1) gives
$2\le |u_i|\ll Hr_i/P$, so $r_i\gg P/H$. Also
$|r_{i+1}-r_i|\le |u_i|+2\ll Hr_i/P$. Iteration over $K$ steps with
$KH=o(P)$ gives $r_i\asymp r=r_0$ including the endpoint. Subtract the
drift: $X_i=r_i-2i$, $Y_i=p_i-2i$. Their increments are $(u_i,v_i)$ and

$$X_{i+1}Y_{i+1}-X_iY_i=-2-2(i+1)(u_i+v_i). \tag{2}$$

In particular an **ordered pair** of points determines its edge time $i$
since $u_i+v_i\ne0$. Points themselves may repeat. Summing increments gives

$$|X_i-r|\ll KHr/P,\qquad |Y_i-P|\ll KH,\qquad |X_iY_i-rP|\ll K^2H.$$

Set $y=Y-P$, $z=X-r+(r/P)y$, $E=XY-rP$. From
$E=(P+y)z-(r/P)y^2$ we have $|z|\ll K^2H^2/P$. Moreover
$z-(r/P^2)y^2=(E-yz)/P=O(K^3H/P)$ since $H^2<P$.

On any six points the determinant evaluating the six monomials of degree
at most two in $X,Y$ is integral. Translate, shear with determinant 1, and
subtract a multiple of the $y^2$ column from the $z$ column. These changes
of polynomial basis preserve the determinant up to sign (the translation
and shear act by unit triangular operations in monomial order). The columns
and their respective size bounds are

| $1$ | $y$ | $y^2$ | $z-(r/P^2)y^2$ | $yz$ | $z^2$ |
|---|---|---|---|---|---|
| $1$ | $O(KH)$ | $O(K^2H^2)$ | $O(K^3H/P)$ | $O(K^3H^3/P)$ | $O(K^4H^4/P^2)$ |

Their product bounds the determinant up to $6!$: $O(K^{13}H^{11}/P^4)=o(1)$.
Thus every six-row minor vanishes. The integer evaluation matrix for the
**whole** block has rank $m\le5$. Take $m$ independent rows and $m$ pivot
columns plus one other column; their signed maximal minors give a nonzero
null vector, extended by zeros, valid on all rows. The entries have size
$P^{O(1)}$ since the monomials are $O(P^2)$. There is one nonzero integer
polynomial of degree one or two, of that height, containing all the points
in its zero set. We now treat every type of curve it can define.

### Lines (including reducible conics)

At each edge, (1) gives $D_i=Pu_i+rv_i=O(KH^2r/P)$: replace $p_i+2$ by
$P$ at cost $O(KH)|u_i|$, and $r_i+2$ by $r$ at cost $O(KHr/P)|v_i|$;
the product term is $O(H^2r/P)$. For two nonparallel edges,

$$1\le |u_iv_j-u_jv_i|=|D_iv_j-D_jv_i|/P\ll KH^3r/P^2.$$

This improves the lower bound to $r\gg P^2/(KH^3)$.
Suppose three **distinct** points lie on a line. Its primitive integer
direction $(a,b)$ gives distinct integer parameters on it. Neither component
can vanish: changing one coordinate alone by at least 1 changes $XY$ by
$\gg r\gg K^2H$ (already $r\gg P/H$ suffices). On the line $E=XY-rP$ is
quadratic in the parameter with leading coefficient $ab$. Its second divided
difference is $ab$, a sum of three values of $E$ divided by products of
nonzero integer differences. Hence $|ab|\ll K^2H$.

For two of the points the first difference quotient of $XY$ is $aY_1+bX_2$.
It follows that $|Pa+rb|\ll K^2H(1+|a|+|b|)$. Since $K^2H=o(r)$, this
forces $P|a|\asymp r|b|$ (the error is $o(P|a|+r|b|)$). The product bound
now gives $|a|+|b|\ll K\sqrt{HP/r}\ll K^{3/2}H^2/\sqrt P$. For **every**
edge,

$$|av_i-bu_i|=|(Pa+rb)v_i-bD_i|/P\ll K^{7/2}H^4/P^{3/2}=o(1).$$

Integrality would make every edge parallel to the line, a contradiction.
So even a union of two complex lines contains at most four distinct block
points and, by (2), at most 16 edges. This includes repeated lines and all
singular projective conics (they factor over $\mathbb C$).

### Nonsingular conics with nonzero quadratic discriminant

We need a **uniform** $P^{o(1)}$ count, meaning $O_\epsilon(P^\epsilon)$ for
every fixed $\epsilon>0$, with absolute polynomial bounds on all heights.
Write the conic as $AX^2+BXY+CY^2+DX+EY+F=0$. A swap or bounded unimodular
shear achieves $A\ne0$ (if only the cross term survives in the quadratic
part, use direction $(1,1)$). Put $\delta=B^2-4AC\ne0$, $L=BD-2AE$,
$T=D^2-4AF$. Completing the square gives an injective map

$$U=\delta Y+L,\qquad W=2AX+BY+D,\qquad U^2-\delta W^2=N=L^2-\delta T.$$

The change has nonzero determinant and $N\ne0$, since $N=0$ would factor
the conic over $\mathbb C$. All the integers here still have polynomial
size. If $\delta$ is a square, factoring the left side gives at most
$2\tau(|N|)$ pairs, where $\tau$ counts positive divisors.

Otherwise write $\delta=d m^2$ with $d$ squarefree. In the **full ring of
integers** of $\mathbb Q(\sqrt d)$ the algebraic integer $\alpha=U+mW\sqrt d$
has norm $N$ and identifies the pair. By unique factorization of nonzero
ideals, $(\alpha)$ divides $(N)$. There are at most $\tau(|N|)^2$ ideal
divisors: for $\ell^e\parallel N$ the split, inert and ramified counts are
$(e+1)^2,e+1,2e+1$ respectively. This is $P^{o(1)}$ by the ordinary divisor
bound. Generators of a fixed ideal differ by units. In an imaginary
quadratic field the unit count is absolutely bounded (norm 1 and integral
trace in $[-2,2]$). In a real field both conjugate magnitudes of $\alpha$
are between $P^{-O(1)}$ and $P^{O(1)}$ by the size bound and $|N|\ge1$.
Distinct magnitudes of generators have ratio, larger to smaller, at least
$(1+\sqrt5)/2$: a real quadratic unit of magnitude $x>1$, after a sign,
has integral trace $x\pm1/x$. Thus there are only $O(\log P)$ magnitudes
and at most two signs each. This counts points uniformly, not just for one
fixed Pell equation. By (2) their ordered pairs still allow only $P^{o(1)}$
edges, fewer than $K$.

### Parabolas

It remains to treat an irreducible conic with $B^2=4AC$. Swapping variables
if needed, its quadratic part is $t^2/(4A)$ for $t=2AX+BY$, an integral
linear form. The remaining linear part is independent of $t$ or the conic
splits over $\mathbb C$. Solving these two linear forms gives $X(t),Y(t)$
rational polynomials of degree at most two; $t$ determines the point. All
numerators and a common denominator $M>0$ have size $P^{O(1)}$ by the
two-by-two inverse. At least one coordinate is quadratic; neither can be
constant on a block by (1). If a coordinate is linear, **use that coordinate
itself as $t$**: the affine reparametrization still has polynomial height
and the new parameter is still integral at every point.

For $h=t_{i+1}-t_i\ne0$, polynomial differencing after clearing $M$ gives
$h\mid Mu_i$ and $h\mid Mv_i$, hence $h\mid 2M$. There are $P^{o(1)}$
possible signed increments. Write $V=XY$, $S=X+Y$ as polynomials in $t$,
and $\Delta_h f=f(t+h)-f(t)$. Equation (2) gives an edge clock

$$2i+2=G_h(t_i),\qquad G_h(t)=\frac{-2-\Delta_h V(t)}{\Delta_h S(t)}.$$

The denominator is nonzero on an actual edge. For successive increments
$h,k,l$ we need both

$$G_k(t+h)=G_h(t)+2,\qquad G_l(t+h+k)=G_k(t+h)+2. \tag{3}$$

If either equality is not a rational-function identity, clearing the
denominators gives a nonzero polynomial of degree at most four. Thus there
are at most four possible starting $t$, each fixing $i$. The identity cases
matter; a parabola need not itself have few integral points.

* **Linear coordinate.** Take $X=t$, $Y=a t^2+b t+c$, or interchange them.
  In $w=t+h/2$, $\Delta_h V/h=3aw^2+2bw+c+ah^2/4$ and
  $\Delta_h S/h=2aw+b+1$. Division gives $G_h=-3w/2+C_0+O_h(1/w)$ at
  infinity, with $C_0$ independent of $h$. The first identity of (3) would
  give $-3(h+k)/4=2$, impossible for integers $h,k$.
* **Two quadratic coordinates.** $\deg V=4$, while $\deg S=2$ or 1 (a
  constant sum forbids edges). The exact centered differences are
  $\Delta_h V/h=V'(w)+h^2V'''(w)/24$ and $\Delta_h S/h=S'(w)$. For
  $d=4-\deg S\ge2$, the two highest terms of $G_h$ at infinity are
  $A_0 w^d+B_0 w^{d-1}$ independent of $h$, with $A_0\ne0$: neither
  $-2/h$ nor the third-derivative correction affects the cubic and quadratic
  numerator coefficients. Comparing the $t^{d-1}$ coefficients in the
  first identity forces $h+k/2=h/2$, i.e. $k=-h$. The second similarly
  forces $l=-k$. The parameter would retrace two successive edges, giving
  $(u,v),(-u,-v),(u,v)$, excluded in §2. So no **occurring** triple admits
  both identities.

There are at most $(2\tau(2M))^3=P^{o(1)}$ triples, and hence
$K-2\le 4(2\tau(2M))^3$, again impossible. This exhausts the possible curves and
proves the absolute-jump block obstruction.

### From absolute to upward, on the same orbit

If the conclusion failed at some $\beta<4/11$, all late high-source rises
would be bounded by $p^{\beta_0}$ for $\beta_0=\max(0,\beta)$. This is
$o(\sqrt p)$, so §1 supplies the distinct $6rp$ tail. Every source on it
is high. Choose $\max(1/3,\beta_0)<\lambda<4/11$ and $\eta$ as above with
$\eta+\beta_0<\lambda$. Start a block of $K$ steps at **any** sufficiently
late $P$. Until a first crossing above $2P$ each rise is at most
$(2P)^{\beta_0}$; even $K$ such rises total $o(H)=o(P)$, so no crossing
occurs. The total positive variation is therefore $o(H)$.

If the endpoint prime were at least $P$, total losses would be at most total
rises, forcing every absolute jump to be at most $H$. That is the prohibited
block. Hence each such block ends at a strictly smaller prime. Restarting
there is always legitimate since $p_i\to\infty$ along the tail. This would
give an infinite strictly decreasing sequence of positive block-start primes.
The contradiction proves the theorem **without assuming any bound on an
individual downward jump**. The determinant estimate needs a strict power
saving: there is no claim at $\beta=4/11$.

## 4. Separation within a term

**Theorem (omr-oai, [follow-up to #26](https://github.com/q5m-ai/aliquot/issues/26#issuecomment-7351708516)).**
Consider a run $6u_i=6r_i p_i$ with distinct primes $3<r_i<p_i$. Put
$R=\sqrt{u_0}$, the geometric mean of the **starting** primes. There is an
absolute $c>0$ such that, for sufficiently large $R$, among $h=\lceil R^{2/5}\rceil$
consecutive **terms** starting there, some $p_i-r_i\ge cR^{3/5}$. On an
infinite run, $p_i-r_i\gg p_i^{3/5}$ infinitely often. No jump bound is
needed. For example, $6\cdot19\cdot43\to6\cdot23\cdot41$ has gap 18 in
the target even though its largest prime **fell** by 2.

**Removing the drift.** Write $a_i=(p_i+r_i)/2$, $d_i=(p_i-r_i)/2$, so
$u_i=a_i^2-d_i^2$. Let $A$ be the nearest integer to $R$ and subtract the
expected increase of 2 per step from the midpoint. The resulting integer
$k_i=a_i-A-2i$ and the product error $w_i=u_i-(A+2i)^2$ satisfy

$$w_{i+1}-w_i=4k_i-2,\qquad d_i^2=2(A+2i)k_i+k_i^2-w_i. \tag{4}$$

Indeed the $6rp$ update is $u_{i+1}=u_i+4a_i+2$. Suppose all $h$ half-gaps
satisfy $d_i\le\epsilon R^{3/5}$, where $0<\epsilon\le1$ will be fixed.
Put $v_i=\sqrt{u_i}\ge R$. Then $a_i-v_i=d_i^2/(a_i+v_i)$ is between 0 and
$\epsilon^2 R^{1/5}/2$. The exact difference

$$v_{i+1}-(v_i+2)=\frac{4(a_i-v_i)-2}{v_{i+1}+v_i+2}=O(R^{-4/5})$$

at each source gives $v_i=R+2i+O(R^{-2/5})$ across the block. Since
$|R-A|\le1/2$, the integer $k_i$ is greater than $-1$ and, for $R$ large
in terms of $\epsilon$, lies in $[0,K]$, $K=\lceil2\epsilon^2 R^{1/5}\rceil$.
Thus $|w_0|\le R+1$ and $w_i=w_0+O(hK)$ with $hK=o(R)$.

**Counting labels.** For a fixed $k_i=k\ge1$, (4) puts $d_i^2$ within
$O(hK)$ of $2Ak+k^2-w_0$. These squares are $\gg Rk$ even for $k=1$:
$2Ak\ge(2R-1)k$ and $w_i\le R+1+o(R)$. Distinct such squares differ by
$\gg\sqrt{Rk}$. The number $m$ of distinct labels $(k_i,d_i)$ with $k_i>0$
is consequently bounded by

$$m\ll\sum_{k=1}^{K}\left(1+\frac{hK}{\sqrt{Rk}}\right)
\ll K+\frac{hK^{3/2}}{\sqrt R}\ll(\epsilon^2+\epsilon^3)R^{1/5}.$$

The constants are absolute. A single label can recur; we count **transitions**.
Consecutive zero $k_i$ would give two squares differing by 2 in (4),
impossible modulo 4. Successive positive positions $i,i+\ell$ are therefore
one or two steps apart. For their labels $(k,d),(k',d')$ the change in $w$
is $4k-2\ell$. Subtracting the square identities gives

$$d'^2-d^2=(2A+4i)(k'-k)+4\ell k'+k'^2-k^2-4k+2\ell. \tag{5}$$

If $k'=k$, the right side is $4(\ell-1)k+2\ell$, positive but $O(K)=o(\sqrt R)$,
less than the spacing of these squares. Otherwise (5) determines $i$
uniquely from the two ordered labels and $\ell$. There are at least
$\lfloor h/2\rfloor-1$ transitions but at most $2m^2$. Choose $\epsilon$
small enough that the latter bound is less than $h/3$ for large $R$. This
contradiction gives the finite theorem with $c=2\epsilon$.

**Passing to an infinite run.** Start arbitrarily late ($u_i$ increases
strictly) and take the **first** index with $p_i-r_i\ge cR^{3/5}$. Only the
earlier half-gaps need be small to sum the drift estimate *through* this
index. Thus $v_i=R+2i+o(1)\ll R$. If $p_i\le2r_i$, then $p_i\le\sqrt2\,v_i\ll R$;
otherwise $p_i-r_i>p_i/2$. Both give $p_i-r_i\gg p_i^{3/5}$ there. The
separation proof only used ordered odd positive factors and the stated
product update; it does not assert that arbitrary such factors, or a
repeated prime, give that update under $s$.

**Consequence for the mixed orbit.** Under the escape and four-factor
hypotheses, either some $b>0$ gives infinitely many high-source jumps
$P(s(n))-P(n)\ge b\sqrt{P(n)}$, or a whole distinct $6r_i p_i$ tail exhibits
the within-term separation above infinitely often. Indeed, if the first
alternative fails, the positive parts of the high-source jumps divided by
$\sqrt{P(n)}$ tend to zero. For each $p$ take $J(p)$ to be the largest rise
from a late high source with $P(n)=p$, or zero if there is no rise. The
maximum exists since $P(n)\to\infty$. For each $\delta>0$ only finitely
many sources violate the bound $\delta\sqrt{P(n)}$, so $J(p)=o(\sqrt p)$.
Apply §1, then the infinite-run result. Neither alternative rules out escape.

**Verification boundary.** This is a written proof audit (Astra, maximum
reasoning), not formal verification or a claim of historical novelty.
[Exact finite tests](../tests/test_high_core_prime_jumps.py) exercise the
arithmetic and algebra, not the asymptotic point count or an infinite orbit.
No bound here prevents the required jumps or separations on a fixed seed.
