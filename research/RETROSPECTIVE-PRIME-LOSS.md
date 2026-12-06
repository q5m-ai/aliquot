# Positive loss density after inspecting the prefix

[Omar Ismail's statement (#41)](https://github.com/q5m-ai/aliquot/issues/41) concerns **copies** of primes: when the exponent goes from 5 to 2 there are three losses, whether or not the prime later comes back. For a positive injective aliquot orbit put $B_i=n_i/\gcd(n_i,n_{i+1})$. Given $s$, a constant $c_s>0$ works for all seeds: for every sufficiently long prefix of $T$ steps and every set $S$ of at most $s$ primes,

$$ \sum_{i<T}\sum_{p\notin S}v_p(B_i)\ \ge\ c_s T. $$

Here **the cutoff does not depend on $S$**. The worst set can be chosen after observing the entire prefix. The [original argument](PRIME-EXPONENT-LOSSES.md#3-losses-outside-the-most-frequently-losing-primes) uses a height-independent theorem on unit equations. Below is a different argument for the necessary uniformity, tailored to one finite segment of an orbit. It does **not** prove a uniform count for arbitrary unit equations.

## The local problem

Suppose the outside part $b$ (the product of the full prime powers away from $S$) stays fixed for $N$ consecutive steps. Write the $N+1$ distinct terms as $b x_i$. Multiplicativity of $\sigma$ gives

$$ x_{i+1}=A\sigma(x_i)-x_i,\qquad A=\sigma(b)/b\ge 1, $$

and each $x_i$ is supported on $S$. We show $N\le R(s)$ with no bound on $A$, the prime values, the starting exponents or the largest term. All constants implicit below depend **only** on $s$. The special case $s=1$ has a much smaller bound: every fixed-$b$ edge $bp^e\to bp^f$ has $\min(e,f)=v_p(\sigma(b))$. Two disjoint edges would both visit that same term.

### 1. Few scales for differences of real sizes

Write $T_i=\log x_i$. For $x_i>1$ let $p$ be its smallest prime factor. The Euler product gives

$$ 1/p\ \le\ \sigma(x_i)/x_i-1\ \le\ (1+2/p)^s-1\ \le\ 2(2^s-1)/p. $$

Thus $T_{i+1}-T_i$ is within $O_s(1)$ of $\log(A-1+A/p)$. If $x_i=1$ the increment is exactly $\log(A-1)$ (a positive next term is required). Every $T_i-T_j$ is therefore an integer combination of at most $s+1$ fixed reals with coefficients of absolute value at most $N$, up to additive error $O_s(N)$.

For any real linear form $\beta$ in fixed dimension, sort the integer vectors in this box by $|\beta\cdot u|$ and greedily select independent ones. Each $u$ is spanned by pivots no later than $u$; Cramer's rule on an integer minor bounds its coordinates in this basis by $(N+1)^{O_s(1)}$ times a constant. For a nonzero form value, take the largest pivot magnitude used: it is at most $|\beta\cdot u|$, and the ratio is at most that polynomial times the dimension. Only $O_s(1+\log(N+1))$ dyadic intervals are occupied. The additive error introduces at most this many additional intervals for $1+|T_i-T_j|$: count the small magnitudes directly and absorb the error by a factor two for the others. The same bound holds for

$$ L_{ij}=1+|T_i-T_j|+|T_{i+1}-T_{j+1}|, $$

since one of the two summands with a 1 added is within a factor two of $L_{ij}$.

### 2. The divisor product detects large opposing changes

Set $X_{ip}=p^{v_p(x_i)}$. Form a row $M_i$ with source columns $\prod_{p\in Q}X_{ip}$ for every $Q\subseteq S$ and one target column $y_i=x_{i+1}$. There are $m=2^{|S|}+1$ columns. The following **linear** relation on those columns holds on every row:

$$ y_i=\frac A{\prod_{p\in S}(p-1)}\prod_{p\in S}(pX_{ip}-1)-\prod_{p\in S}X_{ip}. \tag{1} $$

Use the distance $D(i,j)$ which is the maximum, over the source and target endpoints, of the sum over $p$ of the absolute log prime-power displacements. Fix an edge $j$ and divide every column by its value at $j$. In the rows with $D(k,j)\le h$, every normalized entry has rational logarithmic height at most $h$. Choose independent rows and a basis of source columns for their span (the target is in their column span by (1)). Its defining column-exchange equations have coefficient heights $O_s(1+h)$: clear denominators in each augmented row and apply Cramer's rule. Bounds on the *absolute* entries of row $j$ are not needed.

**Span bound.** If normalized row $i$ is in this span then $1+D(i,j)\ll_s h+L_{ij}$. Let $G=h+L_{ij}$ and $d_p=\log(X_{ip}/X_{jp})$. If a $|d_p|$ exceeds $B^{s+1}G$, for a sufficiently large constant $B=B(s)$, there is a gap $(u,Bu]$ with $G\le u\le B^sG$ containing no $|d_p|$. The coordinates beyond the gap include both positive ($P_+$) and negative ($P_-$) ones, since $|\sum_p d_p|\le G$. Divide the normalized row by $Z=\prod_{p\in P_+} X_{ip}/X_{jp}$, and keep exactly the source columns whose set $Q$ contains $P_+$ and avoids $P_-$. On this face only the small factors remain, so all retained entries have rational log height at most $s u$. Every other entry, including the target, has real absolute value at most $\exp(-(B-s-1)u)$.

In each defining equation the partial sum on the face has height $O_s(u)$: multiply rational coefficients and entries and clear the bounded number of denominators. If nonzero it has absolute value at least $\exp(-O_s(u))$. The complementary sum has smaller absolute value for large enough $B$, so the partial sum vanishes. The row cut to the face still satisfies the defining equations, hence also the original relation. But in (1) neither the target nor the subtracted full monomial is on this face. The face of the remaining product is, up to a nonzero constant and sign,

$$ \prod_{p\in P_+}pX_{ip}\;\prod_{p\notin P_+\cup P_-}(pX_{ip}-1)\ne0. $$

This contradiction bounds all source displacements. Expressing the normalized target in the chosen source basis also bounds its height by $O_s(G)$, hence all target displacements. This proves the span bound.

Sort rows by $D(i,j)$ and greedily take row-span pivots. There are at most $m$ pivot radii. Take $h$ to be the last needed pivot radius at or before $D(i,j)$. By the span bound, $1+D(i,j)$ is within a factor depending only on $s$ of $\max(1+h,L_{ij})$ in both directions (use $L_{ij}\le1+2D(i,j)$). By part 1, the number of occupied dyadic scales around any reference $j$ is again $O_s(1+\log(N+1))$.

### 3. Bound the number of rows by descending rank

Take a nonempty subset of the edges, choose a column basis on these rows and write each column $k$ as a linear combination with coefficients $\gamma_{bk}$. Let $g(i)$ be the largest logarithmic rational height of $\gamma_{bk}M_{ib}/M_{ik}$ over nonzero exchanges and choose a row $j$ minimizing it. Then $D(i,j)\ll_s g(i)$. To see this, fix a prime $p$ and tag columns by type: source containing $p$, source missing $p$, or target. Each of the three groups contributes a nonzero part of (1): with signs chosen to subtract the target they contribute $y_i+\delta$, $-\delta$ and $-y_i$, with $\delta>0$. No nontrivial union vanishes. Thus the graph on the three types obtained from nonzero basis exchanges is connected; otherwise cutting the row to a component would preserve the exchanges but violate (1). Along each such edge the difference of the two endpoint displacements at $p$ is bounded by $g(i)+g(j)$, by taking the $p$-valuation in the quotient of the two normalized exchanges. A path of at most two edges compares each type to the type missing $p$, whose displacement is zero. Sum over $p$.

Within bounded distance of $j$ there are $O_s(1)$ possible sources: each prime exponent lies in an integer interval of bounded length, and the sources are distinct. On each larger occupied scale $u\asymp1+D(i,j)$, box the two signed endpoint displacement vectors with side $u/K_s$, for a sufficiently large $K_s$. There are only $O_s(1)$ boxes per scale. A nonempty box cannot have the full rank of the parent: normalize at $i$ in that box. Every other normalized entry in the box has height $O_s(u/K_s)$. Full rank would allow a minor on the *old* column basis, so Cramer's rule would give $g(i)\ll_s 1+u/K_s$, contradicting the lower bound from $D(i,j)$. Rank drops at each subdivision; its initial value is at most $m$. Counting bounded-radius rows and boxes down this finite tree gives

$$ N\ \le\ C_s\bigl(1+\log(N+1)\bigr)^{O_s(1)}. $$

The right side is $o(N)$ for fixed $s$. This gives the required $R(s)$.

## From local changes to lost copies

Take $r=R(s)+1$. In each block of $r$ steps at least one step changes something outside $S$. This alone does not count **losses**: the change might be only a gain. The [retrospective prefix argument](PRIME-EXPONENT-LOSSES.md#3-losses-outside-the-most-frequently-losing-primes) charges each temporary level addition to a later removal, and distinguishes cheap permanent additions by their two-step records. Its errors are uniform over all $S$ of size at most $s$. Choosing the cutoff so the errors consume less than half the change budget gives $c_s=1/(8r)$. For one omitted prime, $r=3$ gives $1/24$.

These assertions restrict the behavior of a hypothetical positive nonrepeating orbit. They neither construct one nor prove the Catalan–Dickson conjecture.
