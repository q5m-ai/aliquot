# Consecutive prime replacements on one escaping orbit

Fix **one** hypothetical escaping orbit of $s(n)=\sigma(n)-n$. Write $P(n)$ for the largest prime factor and call $n$ high if its core $n/P(n)$ is at least 20. Assume the **target primes** $P(s(n))$ are bounded on high-source steps with $P(s(n))>P(n)$. This is not a bound on the difference of the two primes. The [prime-size bands](SQUARE-EXCURSION-HEIGHT.md#gains-across-a-range-of-prime-sizes) force gains that might be scattered in time. The following result, due to [omr-oai's second comment on PR #23](https://github.com/q5m-ai/aliquot/pull/23#issuecomment-7324472143), forces uninterrupted blocks.

**Block theorem.** Put $\gamma=\log_6 7$. There is a measurable set $A\subset(1/2,1)$, depending on the orbit, with

$$\int_A \frac{d\alpha}{\alpha}\ \ge\ \log(2/\gamma).$$

For each $\alpha\in A$ and every $\delta>0$ there is an $\eta>0$ and there are arbitrarily late blocks of **consecutive aliquot terms** $n_0,\ldots,n_k$ such that:

- Every term is even and high, with $n_i^{\alpha-\delta}<p_i=P(n_i)<n_i^{\alpha+\delta}$.
- The largest prime drops at **every** step, and $p_j\nmid n_i$ for all $i<j$ in the block. It need not be a prime never seen before on the orbit.
- $n_k/n_0>n_0^\eta$, with unbounded block lengths. Individual steps need not grow.

The measure bound is at least $\log(2/\gamma)/\log 2=0.88093\ldots$ of the **logarithmic measure of the exponent interval**, not a frequency of terms or a proportion of seeds. In the [concrete window below](#the-window-from-two-thirds-to-three-quarters) one can give an absolute gain exponent without measuring $A$.

## Crossing between record prime squares

On a sufficiently late tail, $P(s(n))\le P(n)$ at every high source, and $P(n)\to\infty$ along high visits. Both facts follow from [finiteness of adjacent pairs on fixed prime support](GLOBAL.md#proposition-k--finitely-many-adjacent-pairs-with-fixed-prime-support), as in the [height argument](SQUARE-EXCURSION-HEIGHT.md#what-if-the-high-sources-stop-introducing-larger-primes). High visits recur by the [core-19 theorem](approaches/size-change-termination/REPORT.md#the-core-19-theorem).

Call a high prime square *exceptional* if its successor has core 6, 12 or 18. Between consecutive high visits the largest prime cannot increase unless the first visit is an exceptional square: a direct step cannot increase it, and every other [excursion through low terms](HIGH-CORE-PRIME-ARRIVALS.md#proof-follow-the-largest-prime-from-one-high-source-to-the-next) starts in a deficient low core and returns with a smaller prime. There must therefore be infinitely many exceptional squares. Take $R^2$ setting a new record **among those squares**, and let $r^2$ be the immediately preceding exceptional square, not necessarily the previous record. We can take $R\to\infty$ on this orbit.

Start at the first high term $z$ after $r^2$ and stop at $R^2$. The [whole-excursion bound](SQUARE-EXCURSION-HEIGHT.md#how-much-of-a-square-can-the-low-cores-recover) gives $z\le Kr^\gamma\le KR^\gamma$. It is even: $r+1$ is even and late low steps preserve parity through their exit. Between $z$ and $R^2$ the primes at high visits are nonincreasing and hence lie in $[R,KR^\gamma]$.

Fix $\gamma<a<b<2$. For large $R$, $z<R^a$. Stop at the **first high visit** at least $R^b$. Start at the next high visit after the **last high visit below** $R^a$ before that stop. This choice allows previous failed crossings. An intervening low excursion could only pass through deficient low cores, returning at a value at most $19P(n)\le19KR^\gamma<R^a$ for its high source $n$. Thus both crossings are direct and there is no low visit inside the chosen block. Its terms are even: before the upper crossing a first even-to-odd step cannot start low, and a high even source changing parity has square odd part. It would be at least $P(n)^2\ge R^2$, whereas every earlier high visit in this segment is below $R^b$.

The bound $s(n)\le n\log n$ limits each crossing overshoot to a factor $O(\log R)$. In particular $\log_R n_0=a+o(1)$, $n_k\ge R^b$, and throughout the block $a\le\log_R n_i\le b+o(1)$. Thus **any fixed** $0<\eta<b/a-1$ gives $n_k/n_0>n_0^\eta$ for large $R$. The length tends to infinity since each step gains at most a factor $O(\log R)$.

Write $n_i=d_i p_i$. Since $p_i\ge R$, we have $d_i\le R^{b-1+o(1)}$ and $\sigma(d_i)\le d_i(1+\log d_i)<R$ eventually. In particular $d_i<p_i$, so multiplicativity gives $s(n_i)\equiv\sigma(d_i)\not\equiv0\pmod{p_i}$. The nonincreasing largest prime must drop strictly even on a size loss. Each later $p_j$ is distinct from $p_i$ and exceeds $d_i$, so divides no earlier term of the block.

## Which prime-size exponents occur?

For $\gamma<x<2$ let $f_R(x)=\log_R P(n)$ at the **first** high visit $n\ge R^x$ between $z$ and $R^2$. Higher thresholds are hit no earlier, so $f_R$ is nonincreasing and $1\le f_R\le\gamma+\log_R K$. Along a single subsequence of records it converges at every continuity point of a nonincreasing $f$ with $1\le f\le\gamma$: select convergence at all rational thresholds by a diagonal subsequence, then squeeze between nearby rationals.

Fix a continuity point $x$ and put $\alpha=f(x)/x$. Choose continuity points $a<x<b$ close to $x$. The entire last-to-first crossing block above occurs no earlier than the first crossing of $R^a$ and no later than the first crossing of $R^b$. Hence $f_R(b)\le\log_R p_i\le f_R(a)$ throughout. Dividing by the bounds on $\log_R n_i$, first choosing $a,b$ close enough and then taking large records on that subsequence, places **every** $\log p_i/\log n_i$ within the prescribed $\delta$ of $\alpha$. The same $a,b$ give a fixed positive gain exponent.

For the measure, put $u=\log x$ and $g(u)=u-\log f(e^u)=-\log\alpha$. As $f$ is nonincreasing, $g(v)-g(u)\ge v-u$ for $v>u$: its inverse on its image is 1-Lipschitz. The continuity points in these coordinates omit at most countably many points from $(\log\gamma,\log 2)$. Choose compact subsets of them with lengths tending to $\log(2/\gamma)$. Their images under $g$ are compact and have at least the original lengths by the inverse Lipschitz bound. Let $A$ be the union of the corresponding compact images under $u\mapsto e^{-g(u)}$. It is measurable, is contained in $(1/2,1)$ since $1\le f(x)\le\gamma<x<2$, and its logarithmic measure is the length of $-\log A$. This proves the stated bound. ∎

## The window from two thirds to three quarters

The interval $(2/3,3/4)$ has logarithmic width $\log(9/8)>\log\gamma$, more than the whole possible complement of $A$ ($7^8<6^9$). In fact **every sufficiently late record segment** gives a block inside this window, with $n_k>n_0^{33/32}$. To see this directly, choose $4\gamma/3<a<b<3/2$ with $b/a>33/32$. This is possible because $7^{11}<6^{12}$ gives $9/(8\gamma)>33/32$. On the crossing block,

$$ n_i^{2/3}<R\le p_i\le KR^\gamma<n_i^{3/4}.$$

The strict margins absorb the overshoots and $K$. In fact any fixed gain exponent below $9/(8\gamma)-1$ works. The blocks in this fixed window need not be the blocks fitted to a particular $\alpha$ in the theorem.

**Can the prime replacements themselves pay for the gain?** For an even block in the window with strictly falling primes, the answer is no. The window is exactly $d_i^2<p_i<d_i^3$. On a step write $d,p$ and $e,q$ for the two core/prime pairs. Then

$$ e q=s(d)p+\sigma(d),\qquad e(p-q)=(e-s(d))p-\sigma(d). $$

Since $q<p$, the integer $e-s(d)$ is at least one. Also $\sigma(d)\le d+(d/2)^2\le d^2/2<p/2$ for $d\ge20$ (every proper divisor is at most $d/2$). As $e<\sqrt q$, it follows that $p-q>\sqrt p/2$. Thus $\sqrt p-\sqrt q>1/4$, which gives $1/p<4(1/\sqrt q-1/\sqrt p)$ on dividing by $\sqrt{pq}<p$. This bounds the **sum** of the prime corrections regardless of block length. Indeed $s(d)\ge d/2$ because $d$ is even, so

$$
0<\log\frac{n_k}{n_0}-\sum_{i<k}\log\frac{s(d_i)}{d_i}
=\sum_{i<k}\log\!\left(1+\frac{\sigma(d_i)}{p_i s(d_i)}\right)
\le 3\sum_{i<k}\frac1{p_i}<\frac{12}{\sqrt{p_k}}.
$$

On the record blocks $p_k\ge R\to\infty$. Choose $b/a$ with the strict margin above and a gain exponent strictly between $1/32$ and $b/a-1$. Then, eventually, even the **product of the core multipliers alone** exceeds $n_0^{1/32}$. Each factor is at most $\log d_i<\log n_0$ since $d_i<R<n_0$. Consequently more than $\log n_0/(32\log\log n_0)$ indices in the block must have an abundant core ($s(d_i)>d_i$); this counts visits, not distinct cores. Perfect cores alone cannot pay for the block, even though $28\cdot21169\to84\cdot7057$ grows from a perfect core inside the window. The actual path $20\cdot2417\to32\cdot1663\to32\cdot1613$ has a net gain despite its last step losing size. These are [finite arithmetic checks](../tests/test_prime_replacement_blocks.py), not examples of indefinite escape.

**What four consecutive cores must contain.** The strict crossing margins give a closed prime-exponent interval strictly inside $(2/3,3/4)$. [The four-term theorem](FOUR-CONSECUTIVE-CORES.md) then applies to **every** four consecutive terms of the block: for any fixed finite prime set $S$, at least one core has part outside $S$ exceeding a positive power of its term. This is a product of factors, not necessarily one large prime; even a core with a large outside part can be abundant.

**What is still missing.** Monotonicity of the primes only gives $n_k^{2/3}<p_k<p_0<n_0^{3/4}$, hence $n_k<n_0^{9/8}$: this is compatible with the required $n_k>n_0^{33/32}$. A bound $\prod_{i<k}s(d_i)/d_i\le n_0^{1/32}$ on all sufficiently late blocks of this kind on one fixed orbit would contradict the required gain. We have no such bound. The $d_i$ are changing cores of actual terms, not an aliquot orbit of their own: the identity above gives $d_{i+1}>s(d_i)$, not equality. The prime-gap estimate controls the error but not that product. This leaves the bounded-target-prime case open, and says nothing against escape with unbounded target primes on high-source increases. No historical novelty is claimed.
