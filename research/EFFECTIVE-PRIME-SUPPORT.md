# How large a prime must appear in an arbitrary block?

[Proposition K](GLOBAL.md#proposition-k--finitely-many-adjacent-pairs-with-fixed-prime-support) says that only finitely many adjacent pairs $n,s(n)$ are supported entirely on a prescribed finite prime set. [Omar (omr-oai), PR #23][source] gives an effective bound and two consequences. One measures the **number of distinct inputs**, without any ceiling on their sizes. The other measures the **size of a single input**, without requiring a long path. Neither singles out a prime newly arriving on an orbit.

Write $s(n)=\sigma(n)-n$, let $n_{>P}$ be the product of the full prime powers in $n$ whose primes exceed $P$ (empty product 1), and use natural logarithms. For sufficiently large $T$, put

$$F(T)=\frac{\sqrt{\log T}\,\log\log T}{2\sqrt{\log\log\log T}}.$$

**Two bounds.** Fix $0<c<1$.

1. For $0<\epsilon<1-c^2$, among **any** $T$ distinct integers $n>1$, all but at most $T^{1-\epsilon+o(1)}$ satisfy
   $$n_{>cF(T)}\,s(n)_{>cF(T)}>T^{1-c^2-\epsilon}.$$
   In a block of $T$ aliquot steps with distinct sources and positive successors, at least $(1/2-o(1))T$ positions have an outside part greater than $T^{(1-c^2-\epsilon)/2}$. Somewhere in the block there is a prime at least $(1-o(1))F(T)$. The starting value can dwarf $T$.
2. For **every** sufficiently large $n$, taking $P=cF(\log n)$ gives
   $$\log\big(n_{>P}\,s(n)_{>P}\big)\ge(\log n)^{1-c^2-o(1)}.$$
   Thus the largest prime factor of $n\,s(n)$ is at least $(1-o(1))F(\log n)$.

The outside part in either bound can be a product or a high power; it is not necessarily one prime of that size. Already-present primes count, and the statements need neither a prime increase nor an increase in the term. Unlike the [record-block theorem](PRIME-REPLACEMENT-BLOCKS.md), the first bound applies to **any** such block, including a finite block that later terminates.

## 1. An explicit height for prescribed outside parts

Let $S$ be nonempty with $r$ primes, $P=\max S$. Split $n=dx$, $m=s(n)=fy$ with $x,y$ supported on $S$ and neither $d$ nor $f$ divisible by a prime in $S$. Include 1 as a possible factor. Put

$$\begin{aligned}
 A&=\log(2df\sigma(d))+\sum_{p\in S}\log p, & H&=A+\log x,\\
 K&=4\cdot30^{r+5}(r+2)^{5.5}\prod_{p\in S}\log(2p), & D&=100(r+2)K.
\end{aligned}$$

Then

$$\log n\le H\le H_*:=A\big(4rD\log(4rD)\big)^r. \tag{1}$$

In particular $d=f=1$ gives a finite, explicit ceiling for the fully supported pairs in Proposition K. This is not a ceiling for an orbit with changing prime support.

**Imported result.** Use [Bugeaud–Evertse, *S-parts of terms of integer linear recurrence sequences*, Theorem 3.1, p. 7][BE], a bound from Matveev's theorem, **not** the paper's conclusions about recurrence sequences. In degree one, for $k\ge2$ positive rational bases $z_j$, integer exponents $b_j$, and $\prod z_j^{b_j}\ne1$, take $L_j\ge\max(1,h(z_j))$, where $h(a/b)=\log\max(a,b)$ in lowest positive terms. Then

$$\log\left|\prod_j z_j^{b_j}-1\right|>-4\cdot30^{k+4}(k+1)^{5.5}\log(ekB)\prod_j L_j,\qquad B=\max\left(1,\max_j |b_j|L_j/L_k\right). \tag{2}$$

Here $L_j$ is the paper's $\log A_j$; for positive rationals $|\log z_j|\le h(z_j)$. Its statement allows nonzero bases, including 1, and integer exponents, including zero; the **whole product** must differ from 1. The last weight in the denominator of $B$ is important for (1) to be linear in $A$.

If $x=1$, (1) is immediate. Otherwise order the exact prime powers of $x$ by increasing $t_j=(a_j+1)\log p_j$, $1\le j\le l\le r$. Let $I(u)=\sigma(u)/u$, $R=m/n$, and complete the as-yet unexposed geometric sums to infinity:

$$C_i=I(d)\prod_{j<i}I(p_j^{a_j})\prod_{j\ge i}\frac{p_j}{p_j-1},\quad B_i=C_i-1,\quad A_i=A+\sum_{j<i}t_j.$$

For $i\le l$, $1+R=C_i\prod_{j\ge i}(1-e^{-t_j})$. Thus $B_i>R\ge1/P$, the latter because $n/p_j$ is a proper divisor. Using $1-\prod(1-u_j)\le\sum u_j$ for $0\le u_j\le1$, we get

$$0<1-R/B_i\le(1+P)r e^{-t_i}. \tag{3}$$

The height of $B_i$ is at most $A_i$: the unreduced numerator of $C_i$ bounds both numerator and denominator of $C_i-1$, and each retained prime power contributes a numerator $\sigma(p_j^{a_j})< e^{t_j}$. Hence $h(f/(d B_i))\le 2A_i$.

Apply (2) to $R/B_i=(y/x)f/(d B_i)$ with $k=r+1$, weights $L_p=\log(2p)$ and last weight $2A_i$ for $f/(d B_i)$. Since $y\le\sigma(d)\sigma(x)\le\sigma(d)x^2$, the exponent at $p$ in $y/x$ times $L_p$ has absolute value at most $2\max(\log x,\log y)\le4H$. The last exponent is 1, so $B\le2H/A$. Comparing (2) and (3) gives

$$t_i\le \log((1+P)r)+2K A_i\log\big(2e(r+1)H/A\big).$$

Put $U=H/A\ge1$. Since $A_i\ge\log(2P)$, $r\le P$ and $K\ge1$, the displayed bound gives $A_{i+1}/A_i\le 3+2K\log(2e(r+1)U)\le D(1+\log U)$. Iterate from $A_1=A$ to $A_{l+1}\ge H$. Then $w=U^{1/r}$ satisfies $w/(1+\log w)\le rD$. The left side increases for $w\ge1$, and at $4rD\log(4rD)$ it exceeds $rD$ (use $3\log(4rD)>1+\log\log(4rD)$). This proves (1).

## 2. Counting inputs, not just bounding their height

Keep $S,d,f$ fixed and set

$$J=\log((1+P)r)+K\log\big(8e(r+1)H_*\big).$$

Fix the **entire ordered list of primes of $x$**, then expose exponents in that order. At a fixed prefix $C_i$ is already determined. All possible completions with $t_i>J$ must have the same ratio $R$. Indeed, if two gave $R<R'$, then $R'<B_i$ and (3) for the first gives

$$0<1-R/R'\le1-R/B_i<\exp\big(-K\log(8e(r+1)H_*)\big).$$

But $R/R'$ is an $S$-unit: the common $f/d$ cancels. Apply (2) with the $r$ prime weights as before and a last base 1 of weight 1 and exponent 1. The exponent differences times their weights are now at most $8H_*$ by (1) for both inputs. The lower bound from (2) contradicts the strict upper bound above. Alternatively, omit the neutral base and the zero exponents: for two or more active primes any last prime weight is at least 1, so the same upper bound on the cost applies. With only one active prime, $R/R'<1$ is at most $1/2$, already impossible.

The threshold matters: $30\to42$ and $90\to144$ have the same outside parts $(d,f)=(5,1)$ for $S=\{2,3,7\}$ and the same first exposed power $2^1$, but their ratios differ by a factor $8/7$. Conversely, a common ratio need **not** give a unique input (e.g. $6$ and $28$ both have ratio one). For a fixed prefix and a fixed attainable $R$, the exact geometric products give the other half of the count:

$$ e^{-t_i}\le \delta:=1-\frac{1+R}{C_i}=1-\prod_{j\ge i}(1-e^{-t_j})\le r e^{-t_i}. $$

Thus $t_i\in[-\log\delta,\log r-\log\delta]$, an interval of length $\log r$. Its lattice spacing is $\log p_i\ge\log 2$. There are at most $1+\log r/\log 2$ choices for large $t_i$ and at most $1+J/\log 2$ for small $t_i$. There are at most $(r+1)!$ choices of ordered lists, including the empty one: append a separator and then the unused primes in increasing order. The list and all exponents determine $n$. Consequently the total number of inputs with these outside parts is at most

$$(r+1)!\left(2+\frac{J+\log r}{\log 2}\right)^r. \tag{4}$$

This separate count, rather than enumeration of all exponent vectors up to (1), is what makes the bound in terms of **block length** possible.

## 3. Two scales from the same estimates

For large $T$ take $S$ to be all primes at most $P=cF(T)$; using the real cutoff in place of $\max S$ only increases the upper bounds. The prime number theorem and $\log P\sim\tfrac12\log\log T$ give

$$r\sim c\sqrt{\log T/\log\log\log T},\qquad r^2\log\log P\sim c^2\log T.$$

We have $\log D\le r\log\log(2P)+O(r+\log(r+2))$. In $\log(H_*/A)=r\log(4rD)+r\log\log(4rD)$, the lower-order terms are $o(\log T)$: in particular $r^2+r\log\log T=o(\log T)$. Thus (1) gives $H_*\le A T^{c^2+o(1)}$, with the multiplier independent of $d,f$.

For the count, if $df\le T$ then $A\le\log2+3\log(df)+r\log P=O(\log T)$, since $\sigma(d)\le d^2$ and $r\log P\ll P=o(\log T)$. Hence $\log H_*=O(\log T)$ and $\log J\le\log K+O(\log\log T)$. The log of (4) is at most $r\log K+O(r\log\log T+r\log r)\le(c^2+o(1))\log T$, uniformly in those $d,f$. For $Z=T^{1-c^2-\epsilon}$ there are at most $\sum_{d\le Z}\lfloor Z/d\rfloor\le Z(1+\log Z)$ positive pairs with $df\le Z$. Multiplying gives at most $T^{1-\epsilon+o(1)}$ exceptional inputs **in all**, whatever their starting heights. On each nonexceptional edge, at least one endpoint has outside part greater than $\sqrt Z$. Each position touches at most two edges; this gives the stated lower bound on positions. Only the last position could duplicate a source value. The half-count uses the path order and is not an incidence bound for unrelated inputs with shared successors.

For the single-input statement take $T=\log n$ instead. From (1), $T\le H\le A T^{c^2+o(1)}$, so $A\ge T^{1-c^2-o(1)}$. The contribution $r\log P=T^{o(1)}$ in the upper bound for $A$ is negligible, forcing $\log(df)\ge T^{1-c^2-o(1)}$. In both statements the prime bound with coefficient $1-o(1)$ follows by taking **each fixed** $c<1$: a positive outside log requires a prime above $cF(T)$. No uniform error estimate as $c\uparrow1$ is used. ∎

[Exact regressions](../tests/test_effective_prime_support.py) check the rational product identities, coefficient-height bounds and count bookkeeping on finite examples. They do not verify (2), the prime number theorem or an infinite orbit. The bounds are necessary conditions, not a proof that an orbit can or cannot continue to meet them.

[source]: https://github.com/q5m-ai/aliquot/pull/23#issuecomment-7357597808
[BE]: https://irma.math.unistra.fr/~bugeaud/travaux/LinRecBuEv1.pdf#page=7
