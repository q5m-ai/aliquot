# What explicit abc would rule out for a growing aliquot orbit

**Conditional result.** No aliquot orbit can stay forever in the set $\{6p^a:p>3\text{ prime},\ a\ge1\}$, assuming the explicit rational abc inequality below. The prime and exponent may both change, and ordinary primes ($a=1$) may intervene. This proves an exit, **not** termination or repetition after the exit. The argument gives a bound on particular changes of exponent, not on the orbit's largest term.

**Sole conjectural input.** The [December 7 statement over the rationals][abc] specifies, for coprime positive integers $A+B=C$ and $r\ge1$,

$$ C\le K_r\,\operatorname{rad}(ABC)^{1+1/r},\qquad K_r=2^{2^{2^{12r+78}}}. $$

Here $r$ is the Lean index plus one; the [released archive](https://alpo.ge/statements_only.tar.gz) contains a `sorry`, not a proof. We only need $r=32$, so put $t=33/32$ and $K=2^{2^{2^{462}}}$. The point of the explicit constant is an explicit cutoff; any finite constant at that exponent would suffice for eventual exit.

## Why powers on this orbit give a useful abc equation

Put $s(n)=\sigma(n)-n$. From a term $6u$ with $\gcd(6,u)=1$, multiplicativity and $\sigma(6)=12$ give the next term $6T(u)$ with $T(u)=u+2s(u)$. Thus the cofactor strictly increases for $u>1$. At a prime $T(p)=p+2$. There cannot be three consecutive prime cofactors above 3: one of three successive odd numbers at spacing two is divisible by 3. Consequently, a tail in the stated set would have infinitely many **proper** prime powers (exponent at least two), separated by at most two prime cofactors.

Take two consecutive such powers $u=p^a$ and $w=q^b$ on that tail. Write $k\in\{0,1,2\}$ for the number of intervening primes. The geometric divisor sum gives

$$ w=F_{a,k}(p):=p^a+2(1+p+\cdots+p^{a-1})+2k. \tag{1} $$

This is a necessary relation; it does not assume that arbitrary choices of $p,a,k$ realize the intervening prime steps. For $p\ge5$, $a\ge2$, we have $p^a<w\le2p^a$, since the correction is at most $p^a/2+4$. Also $w<(p+2)^a$: the correction is at most $(5/2)p^{a-1}+4<4p^{a-1}$, whereas $(p+2)^a-p^a\ge2ap^{a-1}$. Hence $b=a$ is impossible: there is no prime strictly between the odd prime $p$ and $p+2$.

## A larger exponent has an explicit ceiling

Suppose $b>a$. Then $q\le 2p^{a/(a+1)}$. In each row below, rearrange the identity into a sum of two positive integers equal to a third. Let $g$ be their common gcd, and $R$ the radical of the product **after dividing through** by $g$. The largest term before division is at least $H$.

| Source exponent | Integer identity | $H$ | Bound on $g$ | Bound on $R$ |
|---|---|---:|---:|---:|
| $a=2$ | $w=(p+1)^2+(1+2k)$ | $p^2$ | $5$ | $12p^{5/3}$ |
| $a=3$ | $27w=(3p+2)^3+(18p+46+54k)$ | $p^3$ | $142^3$ | $1200p^{11/4}$ |
| $a\ge4$ | $(p-1)w=(p+1)p^a+L$, $L=2k(p-1)-2$ | $p^{a+1}$ | $10$ | $8p^{4+a/(a+1)}$ |

* For $a=2$, $R\le5(p+1)q$. For $a=3$, set $z=3p+2$, $D=18p+46+54k=6z+34+54k$. Then $\gcd(z^3,D)\le(34+54k)^3$, and $R\le3zDq\le600p^2q$ since $z\le4p$ and $D\le49p$.
* In the last row $L$ is nonzero; move it across for $k=0$. The prime $p>3$ does not divide $L$, as $L\equiv-2(k+1)\pmod p$. Thus $g=\gcd(p+1,|L|)\le 4k+2\le10$. The radical is at most $|L|p(p-1)(p+1)q\le4p^4q$. These are bounds from the unreduced products, so cancellation cannot invalidate them.

Uniformly, $g<3\cdot10^6$ and $R\le1200H^{24/25}$. The first two exponents relative to $H$ are $5/6$ and $11/12$. In the last row the relative exponent is $(4+a/(a+1))/(a+1)=5/(a+1)-1/(a+1)^2$, decreasing for $a\ge4$ and equal to $24/25$ at four. The assumed inequality now gives

$$ H\le 3\cdot10^6 K(1200H^{24/25})^{33/32},\qquad (24/25)(33/32)=99/100. $$

In particular every such exponent increase starts at

$$ \boxed{p^a\le H\le(10^{13}K)^{100}.} \tag{2} $$

On an infinite tail the cofactors increase without bound. Once past (2), the exponent of each successive proper prime power would have to be **strictly smaller** than the previous one. An infinite decreasing sequence of positive integers is impossible. This proves the conditional result.

## Why this is not a ceiling for a general seed

The obvious general triple is $n/g+s(n)/g=\sigma(n)/g$, $g=\gcd(n,s(n))$. There is no bound here forcing its radical below a fixed power less than one of its largest term. More concretely, the same growing rule at $u=pq$ for distinct primes gives $T(u)+2=(p+2)(q+2)$. If $T(u)>2$ is odd and squarefree, the radical of this primitive triple is already at least $2T(u)>T(u)+2$: it satisfies even the inequality with exponent and constant both **one**. The actual step $462=6\cdot7\cdot11\to690=6\cdot5\cdot23$ has precisely this property. Neither the constant nor taking $r$ larger can make this triple produce a descent. We have no argument that an escaping orbit has to return to prime-power cofactors or yield another equation with a radical saving on the mixed-factor steps.

[Finite arithmetic checks](../tests/test_abc_six_prime_powers.py) exercise the identities, small-prime corrections and mixed-factor witness; they do not test abc or prove an infinite-orbit claim.

[abc]: https://github.com/riccardobrasca/statements_12_07/blob/cf33598912f22fb27710f3dc09dba2623aa1c0af/Statements/AbcInequalityRationals.lean#L16-L49
