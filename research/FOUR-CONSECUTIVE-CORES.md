# Four consecutive cores cannot all concentrate on fixed primes

Write $n=dp$, with $p=P(n)$ the largest prime factor, and remove from $d$ **all powers** of primes in a fixed finite set $S$: $d^{(S)}=d/\prod_{r\in S} r^{v_r(d)}$. The following local result is due to [omr-oai's four-term argument on PR #23][source].

**Theorem.** For every finite prime set $S$ and closed interval $I\subset(2/3,3/4)$, there are $\epsilon>0$ and $N$, depending only on $S,I$, such that any four consecutive **even** ordinary aliquot terms $n_i=d_i p_i$ ($0\le i\le3$) satisfying $n_0\ge N$ and $\log p_i/\log n_i\in I$ obey

$$\max_{0\le i\le3}\frac{\log d_i^{(S)}}{\log n_i}>\epsilon.$$

There is **no prime-jump assumption** in this statement, but the height threshold matters. The actual path $18\cdot733\to24\cdot643\to24\cdot967\to24\cdot1453$ lies in the open exponent window, includes prime increases, and has outside part 1 throughout for $S=\{2,3\}$.

In the [record-square crossing](PRIME-REPLACEMENT-BLOCKS.md#the-window-from-two-thirds-to-three-quarters), choose $4\gamma/3<a<b<3/2$ and $b/a>33/32$ as there. From $a\le\log_R n_i\le b+o(1)$ and $1\le\log_R p_i\le\gamma+o(1)$, all the exponents eventually lie in **one** closed interval inside $(2/3,3/4)$: the limiting bounds are $1/b>2/3$ and $\gamma/a<3/4$. Thus **every four-term subblock** of the selected crossing must have a core whose outside part exceeds a fixed power of its term. The assertion concerns a product, not necessarily a single large prime, and it does not force a deficient core. For example $s(12r)/(12r)=4/3+7/(3r)>1$ for prime $r>3$. There is still no upper bound here on the product of the changing core multipliers on one escaping orbit.

## Reduction and the final single-prime contradiction

For $S=\varnothing$ the conclusion follows directly from $d_i=n_i/p_i$. Otherwise, negation gives a sequence of four-term examples with $H=n_0\to\infty$ and all four outside parts $H^{o(1)}$: indeed $n/2\le s(n)\le n(1+\log n)$ for even $n$ gives $n_i=H^{1+o(1)}$ over three steps. Pass to limits $t_i=\lim\log d_i/\log H$; compactness of $I$ puts **all** $t_i$ strictly between $1/4$ and $1/3$. Write $\Sigma_i=\sigma(d_i)$ and $S_i=s(d_i)=\Sigma_i-d_i$ (the indexed $S_i$ are numbers, not the prime set). Since $p_i>d_i$, the aliquot identities and their shifted form, for $U_i=p_i+1$, are

$$ d_{i+1}p_{i+1}=S_i p_i+\Sigma_i,\qquad S_i U_i=d_{i+1}U_{i+1}-d_i-d_{i+1}. \tag{1} $$

Here is why it will suffice to reduce to **one fixed prime** $r$ carrying all the positive exponents on the $\log H$ scale. In that case write $d_i=D_i x_i$, $x_i=r^{v_r(d_i)}=H^{t_i+o(1)}$, with $r\nmid D_i$, $D_i=H^{o(1)}$. Geometric summation gives $S_i=A_i x_i-B_i$, where $B_i=\sigma(D_i)/(r-1)$ and $A_i=rB_i-D_i$ are positive rationals with numerator and denominator $H^{o(1)}$. Set

$$g_i=B_i-A_i x_i,\quad E_i=D_{i+1}x_{i+1},\quad C_i=D_i x_i+E_i.$$

Then $g_iU_i=C_i-E_iU_{i+1}$. Three backward substitutions give

$$g_0g_1g_2 U_0=C_0g_1g_2-E_0C_1g_2+E_0E_1C_2-E_0E_1E_2 U_3.$$

Treating the $x_i$ as variables of degree one, the approximation through degree two is

$$T=\frac{C_0}{B_0}+\frac{A_0 x_0 C_0}{B_0^2}-\frac{E_0 C_1}{B_0 B_1}.$$

Subtract $g_0g_1g_2T$ from the preceding identity: every remaining term has at least three $x$ factors, including the coefficient of the **integer** $U_3$. All other coefficients have logarithmic height $o(\log H)$. Each $v_r(g_i)=v_r(B_i)=o(\log H)$ because $A_i x_i$ has strictly greater valuation. Thus $v_r(U_0-T)\log r\ge(3\min_i t_i-o(1))\log H$ if the difference is nonzero. But $T$ has denominator $H^{o(1)}$ and $|T|\le H^{2\max_i t_i+o(1)}$, whereas $U_0=H^{1-t_0+o(1)}$ and

$$ 2\max_i t_i<2/3<1-t_0<3/4<3\min_i t_i. $$

The difference **is** nonzero, and its numerator in lowest terms is too small for the divisibility just obtained. This is elementary when there is only one possible large prime. We next justify the reduction for **arbitrary** finite $S$; mere finiteness of $S$ does not justify passing to a single prime.

## The finite-place Subspace Theorem with small coefficients

The external input is [Schlickewei's finite-place Subspace Theorem, Theorem 2.3 in Bilu's survey][ST], used only with rational fixed forms. It says that for finitely many places $W$ including infinity and a basis of such forms $L_{vj}$ at each place, the integer solutions in dimension $m\ge2$ of $\prod_{v\in W,j}|L_{vj}(z)|_v\le\|z\|_\infty^{-\delta}$ lie in finitely many proper rational subspaces, for every $\delta>0$. Use product-formula norms ($|r|_r=1/r$).

For clarity, here is the reduction from our **varying**, small-height coefficients to that fixed-form result. Use a nonprincipal ultrafilter on the examples (so finite choices can be frozen). Sequences are identified when they agree on a set in the ultrafilter; bounds and limits below are along it. The rational sequences of logarithmic height $o(\log H)$ form an ordered field $K$ inside this field of sequences. For a reduced rational $a/b$, its logarithmic height is $\log\max(|a|,|b|)$; sums over places always use rational representatives at each example.

Let $W=S\cup\{\infty\}$, $z$ a vector of $m$ entries of logarithmic height $O(\log H)$ independent over $K$, and $F_{vj}$ a basis of forms over $K$ for each $v\in W$. With $\|z\|_v=\max_j|z_j|_v$,

$$\mathcal L(z,F):=\sum_{v\in W,j}\log|F_{vj}(z)|_v +m\sum_{v\notin W}\log\|z\|_v\ \ge -o(\log H).\tag{2}$$

For $m=1$ this is the product formula and the small coefficient heights. For larger $m$, let $B_l'$ be the rational span of coefficient monomials of degree $\le l$ (including 1) in all the $F_{vj}$. Its dimension $b_l$ grows at most polynomially, so $\Delta/b_l=(b_{l+1}-b_l)/b_l$ is arbitrarily small for some arbitrarily large $l$. Choose a basis $u$ of $B_{l+1}'$ extending a basis of $B_l'$, and lift $z$ to $u\otimes z$. These entries are independent over $\mathbb Q$ by $K$-independence of $z$ and $\mathbb Q$-independence of $u$. At each place in $W$, multiply the $m$ forms by each of the first $b_l$ basis elements. They become **fixed rational forms on the lift**: express the products of basis elements and coefficients in the chosen basis of $B_{l+1}'$. They are independent, by independence of the original forms over $K$ and of the $b_l$ elements over $\mathbb Q$. Complete with $m\Delta$ coordinate forms.

With $h_{\rm pr}(z)=\sum_v\log\|z\|_v=O(\log H)$, the resulting left side on the lift is at most

$$b_l\mathcal L(z,F)+m\Delta h_{\rm pr}(z)+o_l(\log H).$$

Indeed completing coordinates have size at most $\|u\|_v\|z\|_v$, outside sup norms factor exactly, and all basis-element height contributions for fixed $l$ are $o_l(\log H)$. The coefficient of $\Delta\log H$ is independent of $l$. A fixed negative saving in (2) would therefore survive for a sufficiently large **fixed** $l$. Scaling the lift to primitive integer coordinates leaves its left side unchanged by the product formula and makes its outside contribution zero. Its projective log height is $O_l(\log H)$. Schlickewei's theorem now puts the lift in a finite union of proper rational subspaces (bounded projective heights also give only finitely many directions). One subspace would contain it on an ultrafilter-large set, contrary to independence. This proves (2).

## Variables for the large prime powers

For each $r\in S$, let $w_{ir}=\lim v_r(d_i)/\log H$, and let $L_i=\{r:w_{ir}>0\}$. Every $L_i$ is nonempty, since $t_i>0$ and the outside part is subpower. For each $r$ choose a rational-vector-space basis from its positive $w_{ir}$, with associated exponent sequences $e_{rj}$. Let $B$ clear all the denominators of the coordinates of the $w_{ir}$ in those bases. Use variables $X_{rj}=r^{\lfloor e_{rj}/B\rfloor}$. For each large $r$ at $i$, $r^{v_r(d_i)}=a_{ir}M_{ir}$ with $M_{ir}$ a Laurent monomial in the $r$ variables and $a_{ir}>0$ in $K$: take exponents $B$ times those rational coordinates, leaving an exponent error $o(\log H)$. The $r$-weight of a monomial is its limiting $r$-valuation divided by $\log H$. In a single $r$ group no nontrivial monomial has zero $r$-weight, and $M_{ir}$ has strictly positive $r$-weight.

Two consequences of (2) are needed to treat the variables as algebraically independent and to control local cancellation:

1. Distinct Laurent monomials are linearly independent over $K$. Otherwise take a shortest relation $\sum_{j=1}^h T_j=0$, $T_j=c_jM_j$, with $c_j\ne0$ in $K$. Use the first $h-1$ as independent entries in (2). At each $v\in W$ the $h-1$ terms other than a largest one give a basis of forms on these entries, since $T_h$ is minus their sum. The sum of logs of **all** terms over $W$ is $o(\log H)$, by the product formula: monomials are $S$-units, and coefficients have small height. For the same reason outside norm contributions are $o(\log H)$. The omitted log maxima sum to $h_{\rm pr}(T)+o(\log H)$. This dominates the height of the ratio of any two terms up to $o(\log H)$; two different monomials differ in weight at some $r$, so that ratio has logarithmic height $\gg\log H$. The resulting saving contradicts (2).
2. For any nonzero Laurent polynomial over $K$, its log absolute value at each $v\in W$ equals the maximum of its constituent monomial log absolute values, up to $o(\log H)$. The upper bound is the triangle inequality and small heights. For the lower bound use its distinct monomials as the independent vector in (2), with coordinate forms, giving zero baseline by the product formula. At just this place replace one maximizing coordinate by the polynomial (nonzero pivot); a fixed-power loss would contradict (2).

Let $D_i$ be the part of $d_i$ prime to all $r\in L_i$. Then $D_i,\sigma(D_i)=H^{o(1)}$. Multiplicativity gives the Laurent expressions

$$d_i=c_i\prod_{r\in L_i} M_{ir},\qquad \Sigma_i=e_i\prod_{r\in L_i}(b_{ir}M_{ir}-1),$$

with positive coefficients in $K$: $c_i=D_i\prod a_{ir}$, $e_i=\sigma(D_i)/\prod(r-1)$, $b_{ir}=r a_{ir}$. In particular $S_i=\Sigma_i-d_i$ has a nonzero constant term and nonzero top monomial. The ratio of the top coefficients of $\Sigma_i$ and $d_i$ is $(\sigma(D_i)/D_i)\prod_{r\in L_i}r/(r-1)>1$. Every nonconstant monomial of these expressions has strictly positive **total weight**, the sum of the prime weights times $\log r$.

## Why the moving primes are Laurent polynomials

First they are in the rational function field $K(X)$. If not, (1) gives $p_0\notin K(X)$ since its recurrences can be solved in either direction. For $D$ variables and each index $\beta\in\{0,\ldots,N\}^D$, use both $X^\beta$ and $X^\beta p_0$ in (2): they are independent over $K$. Three substitutions in (1) give

$$ (d_1d_2d_3)p_3=G p_0+F,\qquad G=S_0S_1S_2, $$

where $F$ is also Laurent. In $G$ the constant coefficient is nonzero and every other shift has positive total weight. Keep coordinate forms at infinity. At each $r\in S$ keep the plain monomials and replace $X^\beta p_0$ by $X^\beta (G p_0+F)$ on the interior of the box: omit a fixed-width boundary covering all shifts in $F,G$. These are a basis: modulo the plain coordinates the replaced rows have the constant coefficient of $G$ as pivot, and every nonconstant shift strictly increases total weight. Ordering by that weight makes the rows triangular, including the unchanged boundary coordinates.

Outside $W$ the sup norm is one. The coordinate baseline in (2) per box index is $\log p_0$, since the variables are $S$-units and $p_0$ is eventually a unit at every $r\in S$. At each interior index the replacements save, summed over $S$, $\log(d_1 d_2 d_3)+o(\log H)$: both $p_0,p_3$ are units there and the cores' outside parts are subpower. If $\rho_N$ is the interior fraction, the left side divided by $(N+1)^D\log H$ is $1-t_0-\rho_N(t_1+t_2+t_3)+o_N(1)$. Since $t_1+t_2+t_3>3/4>1-t_0$ and $\rho_N\to1$, a large fixed $N$ contradicts (2). Thus the primes are rational functions.

**Ruling out a nonmonomial denominator.** Write one such prime as $p_i=P(X)/Q(X)$ in coprime ordinary polynomials over $K$. Let $\mathcal P_N$ denote the polynomials of total degree $\le N$, and set

$$E=P\mathcal P_{N-\deg P}+Q\mathcal P_{N-\deg Q}\ \subseteq\mathcal P_N.$$

For large $N$ its codimension is $O(N^{D-2})$ (zero for $D=1$): the intersection in the sum consists precisely of the multiples $PQ\mathcal P_{N-\deg P-\deg Q}$ by coprimality. Subtract dimensions using $\dim\mathcal P_N=\binom{N+D}{D}$. Use a basis of $E$ chosen from single monomial multiples of $P$ or $Q$, evaluated at $X$, as the independent vector $z$ in (2). For $v\notin W$, $\|z\|_v\le |Q(X)|_v$ because the variables are units and $P(X)/Q(X)$ is an integer. For $v\in W$, freeze the ordering of the monomials of $\mathcal P_N$ by decreasing $v$-absolute value and row-reduce the basis over $K$ in that order. The resulting basis of forms has log sizes at most the log sizes of its pivot monomials plus $o_N(\log H)$. All the monomial logs over $W$ together sum to zero. At any place only $O(N^{D-2})$ are missing, each costing at most $O(N\log H)$, with constants independent of $N$.

By (2) and the product formula for $Q(X)\ne0$, this gives

$$ \frac{\sum_{v\in W}\log|Q(X)|_v}{\log H}\ \le\ \frac{C N^{D-1}}{\dim E}+o_N(1). $$

**First take the orbit-height limit $H\to\infty$ for each fixed $N$; only then increase $N$.** The upper bound tends to zero. But if $Q$ had two distinct monomials, the local maximum formula would give the log projective height of its monomials up to $o(\log H)$ on the left before division. Their ratio differs in weight at a prime, making this height $\gg\log H$. Thus $Q$ is a monomial and each $p_i$ is Laurent. Since $|p_i|_r=1$ eventually, its minimum $r$-weight as a polynomial is zero for every $r\in S$, again by the local maximum formula.

## Reducing the four supports to one prime

On Laurent polynomials with nonnegative minimum $r$-weight, taking the weight-zero part is a ring homomorphism (weights add). If $r\in L_{i+1}\setminus L_i$, apply it to the first identity (1). The left vanishes and the right becomes $S_i(p_i)_{r,0}+\Sigma_i$, since $S_i$ and $\Sigma_i$ do not involve $r$. This would make $S_i$ divide $\Sigma_i$ and hence the Laurent unit $\Sigma_i-S_i=d_i$. Impossible: $S_i$ has both constant and top terms and is not a Laurent unit. Thus $L_{i+1}\subseteq L_i$.

Fix $r\in L_3$, hence in all four sets. Each $U_i=p_i+1$ has nonnegative minimum $r$-weight. In the shifted identity (1) the right side then has strictly positive minimum weight, while $S_i$ has minimum weight zero. Lowest-weight parts multiply without cancellation in this polynomial domain, so $U_i$ has strictly positive minimum weight for $i=0,1,2$. At $i=0$ the lowest-weight part of the right side is therefore $-d_0$, $-d_1$ or $-d_0-d_1$: there is no cancellation between negative monomials with positive coefficients. On the left it is divisible by every $b_{0s}M_{0s}-1$ for $s\in L_0\setminus\{r\}$, by the formula for the weight-zero part of $S_0$. If there were such an $s$, assign the variables positive values in a real closure of $K$ so $M_{0s}=1/b_{0s}$ (solve for one variable with nonzero exponent, setting the others to 1). The left lowest part vanishes and the right stays strictly negative. This proves $L_0=\{r\}$ and hence $L_i=\{r\}$ throughout. The single-prime contradiction above finishes the proof. ∎

[Finite regressions](../tests/test_four_consecutive_cores.py) check the shifted identities, the truncation, and a four-term path with an upward prime step. They do not verify the Subspace Theorem or establish the asymptotic claim by sampling.

[source]: https://github.com/q5m-ai/aliquot/pull/23#issuecomment-7325981206
[ST]: https://arxiv.org/html/0907.2098#S2.Thmlem3
