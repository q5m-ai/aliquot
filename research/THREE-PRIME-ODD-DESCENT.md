# Three odd sources with at most three distinct primes force a drop

**Theorem ([omr-oai, issue #22][source]).** Put $s(n)=\sigma(n)-n$ and use natural logarithms. If $\log\log n\ge6000$ and the three **sources** $n,s(n),s^2(n)$ are odd, with at most three **distinct** prime divisors each, then

$$\min\{s(n),s^2(n),s^3(n)\}<49n/50.$$

The exponents may be arbitrarily large and the prime supports may change. There is no core cap or hypothesis on the parity or factors of the third successor. Thus no escaping orbit can eventually stay in this class: restart at each lower value on a sufficiently late tail, which would give an infinite strictly decreasing sequence of positive integers. There are also only finitely many cycles wholly in the class, since their minima must be below the fixed threshold and each minimum determines its cycle. A related necessary condition for **every** escape is proved at the end. This is separate from the [core-20 return bounds](CORE-20-RETURNS.md).

## Two smooth terms separated by a large prime

Write $g(x)=s(x)/x$ and $I(x)=1+g(x)=\prod_{p^v\parallel x}(1+1/p+\cdots+1/p^v)$. Assume, to the contrary, that $m=s(n)$, $q=s(m)$ and $s(q)$ are all at least $\eta n$, $\eta=49/50$. Call an integer smooth here if its primes are at most 1000. Replacing a prime-power factor of $I$ by its limiting sum $p/(p-1)$ gives the following strict upper bounds for $g$ on odd inputs with at most three primes:

| Source | Upper bound |
|---|---:|
| Any | $(3/2)(5/4)(7/6)-1=19/16$ |
| Support not exactly $\{3,5,7\}$ | $(3/2)(5/4)(11/10)-1=17/16$ |
| Not smooth | $R=(3/2)(5/4)(1000/999)-1=292/333$ |

Since $R<\eta$, $n$ is smooth. We first show that $m$ is **not** smooth; in fact its largest prime $p$ satisfies $\log p>X^6$ for $t=\log n$, $L=\log t\ge6000$, $X=10^{35}L$. This quantitative separation is needed again below. Note $X^{57}<e^L=t$: check $57(35\log 10+\log 6000)<6000$ and compare derivatives thereafter.

**Imported inequality.** For $k\le7$ positive rational bases $z_j$, integral exponents of absolute value at most $H\ge1$, and $\Lambda=\prod z_j^{b_j}-1\ne0$, we use

$$\log |\Lambda|>-10^{21}(1+\log H)\prod_j(1+h(z_j)),\qquad h(a/b)=\log\max(a,b)$$

in lowest positive terms. This follows from the **real case** of [Bugeaud–Mignotte–Siksek, Theorem 9.4, p. 989][bms], citing [Matveev, Corollary 2.3][matveev]. The degree is one, $1+h(z)$ bounds the modified height, and $1.4\cdot30^{k+3}k^{4.5}<10^{21}$. Omit unit bases and zero exponents. The residue computation below does not prove this analytic input.

Suppose $\log p\le X^6$. Sort the log prime powers of $n$ as $u_1\le\cdots\le u_k$, $k\le3$. Put $S_i=1+\sum_{j<i}u_j$. In $g(n)$ retain the factors of $I(n)$ before $i$, replace the rest by their limiting sums, then subtract 1. The resulting rational $A_i$ satisfies

$$0<A_i-m/n<32e^{-u_i},\qquad 1+h(A_i)<32S_i.$$

Indeed a replaced factor differs by $1/((r-1)r^v)\le e^{-u_i}$ and every factor is at most 2. A retained factor has numerator $\sigma(r^v)<2r^v$ and denominator $r^v$; replaced numerators and denominators are at most 1000. Log heights add as upper bounds under multiplication; subtracting 1 from a positive rational greater than 1 does not increase its height.

Apply the imported inequality to $m/(nA_i)-1$, nonzero by strict replacement. There are at most three prime bases from $n$ of height-plus-one below 8, three from $m$ of height-plus-one at most $2X^6$, and $A_i$. Use $H=3t$ since $m<2n$; $1+\log H<2L$. As $A_i\ge\eta$, comparing the two bounds gives

$$u_i<\log64+10^{21}(2L)8^3(2X^6)^3\,32S_i.$$

Hence $S_{i+1}<X^{19}S_i$ (the remaining numerical coefficient times $L$ is less than $X$). Starting from $S_1=1$ gives $t<X^{57}$, a contradiction. This uses smoothness of $n$, at most three primes in **each** of $n,m$, and $\eta n\le m<2n$, not a preassigned shape of $m$.

Now $(17/16)R<\eta$ forces $n=3^a5^b7^c$. Since $q/n<(19/16)R$, $g(q)>\eta/((19/16)R)$. Missing 3 or 5 gives $g(q)<(3/2)(7/6)(11/10)-1=37/40$; using a third prime at least 31 gives at most $(3/2)(5/4)(31/30)-1=15/16$. Both are too small. Likewise $g(m)>16\eta/19$, too large to omit 3 or 5 since $(3/2)(7/6)(1000/999)-1<16\eta/19$. Thus, with all exponents positive,

$$m=3^d5^e p^f,\qquad q=3^{a'}5^{b'}r^{c'},\quad r\in\{7,11,13,17,19,23,29\}.$$

## From an approximation to an exact rational identity

Of the six intervals $(X^j,X^{j+1}]$, $0\le j\le5$, one misses **all five** log powers of 3, 5, 7 in $n$ and 3, 5 in $m$. Set $Y=X^j$ there. In $I(n)$ retain the factors of log power $\le Y$ and complete all others to infinite sums; subtract 1 to obtain $A$. Do the same for the two small primes of $m$, **omitting** its $p$ factor, to obtain $B$ after subtracting 1. At least one factor of $n$ is completed since $t>3X^6$. Every completed log power exceeds $XY$, and $\log p>X^6\ge XY$. Therefore

$$|q/n-AB|<10^3e^{-XY},\qquad 1+h(AB)<100Y.$$

For the error, telescope the products of factors at most 2, using $1/(p-1)<2e^{-XY}$ for the omitted factor. For the height, sum at most five log heights, each at most $Y+\log1000$. Also $A\ge\eta$ and $B\ge(4/3)(6/5)-1=3/5$. If $q/(nAB)-1\ne0$, its log absolute value is less than $\log(10^4)-XY$. But the imported inequality on the fixed small primes $3,5,7,r$ (also 2 in the extension below) and the one rational $AB$ bounds it below by $-10^{21}(2L)5^5\,100Y$. Here $q<2n$, $H=3t$, and each small prime is at most 29. The choice of $X$ contradicts these bounds. We have the **exact** equality $AB=q/n\ge\eta$.

## Which sums could have been completed?

Let $U\ne\varnothing$ be the completed primes in $A$, $F=\{3,5,7\}\setminus U$, with frozen exponents $b_j$. Before reducing fractions,

$$A=N/D,\quad D=\prod_{j\in U}(j-1)\prod_{j\in F}j^{b_j},\quad N=\prod_{j\in U}j\prod_{j\in F}\sigma(j^{b_j})-D.$$

The positive integer $N$ uses only $2,3,5,r$. Indeed the denominators of $A,B$ only use $2,3,5,7$, so other primes cannot cancel. For $r\ne7$, $v_7(q/n)=-c$, $v_7(D)\le c$ and the denominator of $B$ is prime to 7. Thus 7 must be frozen and $7\nmid N$. Since $v_2(B)\ge-3$ and $v_2(q/n)=0$, we have $v_2(N)\le3+v_2(D)\le7$. Also $B\le7/8$ and so $A\ge8\eta/7>11/10$; a frozen first power of 3 or 5 gives at most $11/10$ even upon completing the other factors.

The [finite certificate](certificates/odd_support.py) tests these statements modulo

$$M=16\cdot9\cdot5\cdot7\cdot13\cdot17\cdot19\cdot37\cdot73=57161154960.$$

For $j=3,5,7$ it checks equality of $(j^h,\sigma(j^h))$ at $h=2,146$; the deterministic update $(x,y)\mapsto(jx,y+jx)$ proves periodicity from 2 on. The same exponent period suffices for powers of every $r$ (check $r^2=r^{146}\bmod M$). Enumerate $N$ for each nonempty $U$, frozen exponents $2,\ldots,145$ and also 1 for 7, imposing the extra condition on 7 when $r\ne7$. Intersect with $2^i3^j5^k r^l\bmod M$ for $0\le i\le8$ (one extra power for the extension) and $0\le j,k,l\le145$. Keep the labels of **every** match:

| Final prime $r$ | Residue | Completed $U$ | Frozen exponent of 7 (representatives) |
|---|---:|---|---|
| All seven choices | 64 | $\{3,5\}$ | 1, 145 |
| 23 only, additional match | 20174525344 | $\{3,5\}$ | 73 |

Thus $c=1\bmod72$ and $A=(19\cdot7^c-5)/(16\cdot7^c)$. Since $7^{72}=1\bmod64$, its numerator is divisible by 64: $v_2(A)\ge2$.

For $j=3,5$ put $u=v_j(n), v=v_j(m)$. Completion implies $u\log j>XY\ge X$, whereas $\min(u,v)\le v_j(n+m)=v_j(\sigma(n))<6L$. To see the latter, $j\nmid\sigma(j^u)$. For each other prime $z\le7$ of $n$, bound the valuation of its divisor sum by that of $z^h-1$, $h$ one more than its exponent. It is zero unless the order $d$ of $z\bmod j$ divides $h$; otherwise lifting the exponent gives $v_j(z^d-1)+v_j(h/d)<8+2L$ since $d\le4$, $h\le3t$. There are at most two contributions. Thus $v\log j<12L<X$ for both primes, so neither factor of $m$ was completed in $B$. Its denominator is odd, and $v_2(AB)\ge2$ contradicts $v_2(q/n)=0$. This proves the drop.

## A necessary condition without a global bound on the factors

On **every** escaping orbit infinitely many terms $n$ have $g(n)>16/19$ and satisfy at least one of: $4\mid n$, $6\mid n$, or $n$ has **at least four distinct** prime divisors. A visit to a multiple of 6 is not by itself a descent.

Suppose the contrary on a sufficiently late tail. Use $\eta=1$ and seek a strict drop below each starting $n$ within three steps. If there is no drop then $g(n)\ge1$: the hypothesis restricts $n$ to at most three distinct primes, and, if even, to a **single 2 and no 3**. Its factor $I(2)=3/2$ obeys the same upper bounds as an arbitrary power of 3. Thus $g(n)<19/16$ and $n$ is smooth. Next $g(m)=q/m>16/19$, so the factor restriction applies to $m$ **before** using the large-prime argument. That argument yields $\log p>X^6$, hence $g(m)<R$. Now $g(q)\ge n/q>1/((19/16)R)>16/19$, so $q$ too is restricted. No bound on the factors of any smaller-ratio term was assumed.

The support deductions above apply with a single 2 allowed in place of a power of 3, independently in each of $n,m,q$. The scale-gap argument retains this actual factor (its log power is $\log2<1$); the Matveev comparison for $q/(nAB)$ can include 2. For the **numerator enumeration**, the retained exact $I(2)=3/2$ is represented by a completed 3-factor, not by completing the 2-factor. In this case a frozen 5 with exponent one is still impossible by the same bound. Now $v_2(q/n)\le1$, hence $v_2(N)\le8$, as allowed in the certificate. We still obtain a completed 5, $c=1\bmod72$ and $v_2(A)\ge2$.

If $n$ is odd then $c$ is odd, so $n$ is nonsquare, $\sigma(n)$ is even and $m$ is odd. The valuation argument freezes both 3 and 5 in $B$, giving $v_2(AB)\ge2>v_2(q/n)$. If $n$ is even, the valuation argument for $j=5$ still works with $z=2$ allowed. The 5 in $m$ was retained; the other small factor in $B$ has at most one factor of 2 in its denominator (either an actual single 2 or a retained/completed 3). Hence $v_2(AB)\ge1$, yet $v_2(q/n)\le0$. Both contradictions give the strict drop. Restarting at each drop on this putative escaping tail is impossible.

**Verification boundary.** The only non-elementary input used here is the stated logarithmic-form bound. The exact residue and rational-inequality regressions run via `python3 -m unittest discover -s tests -p 'test_issue22*.py' -v`. They do not enumerate integers up to the cutoff or replace the proof. Neither a resolution of Catalan–Dickson nor historical novelty is claimed.

[source]: https://github.com/q5m-ai/aliquot/issues/22#issuecomment-7312020418
[bms]: https://annals.math.princeton.edu/wp-content/uploads/annals-v163-n3-p05.pdf#page=21
[matveev]: https://doi.org/10.1070/IM2000v064n06ABEH000314
