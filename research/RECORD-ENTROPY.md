# What does a record reveal about a random threshold it crossed?

**Asymptotically no information about the threshold modulo a fixed integer.** On a hypothetical escaping aliquot orbit, a random threshold supplies plenty of entropy. Its position *within* a jump can absorb that information. This is an obstruction to a particular sampling argument, not a bound on the residues of the record values themselves.

OpenAI's [*Bounded-Step Walks on Gaussian Primes*][moat] samples points on a deterministic walk. In its coverage argument, the same displacement data serve many residue coordinates. Their entropy is too small to account for the combined deficit that a failure of coverage would force. We tested that step for aliquot records. Here we cannot assume a uniform step bound or that the terms avoid zero modulo the primes being tested. The calculation below is independent of the Gaussian-prime theorem.

## Sample one orbit, not a distribution of seeds

Fix $n_0=N$, $n_{i+1}=\sigma(n_i)-n_i$, and suppose the terms remain positive and distinct. Write $M_i=\max_{j\le i}n_j$. Stop a prefix at height $M=M_h>N$ and put $R=\log(M/N)$. Use natural logs. For each strict record step $i<h$ set

$$A_i=M_i,\qquad Y_i=M_{i+1}=n_{i+1},\qquad w_i=\frac{\log(Y_i/A_i)}{R}.$$

The intervals $[A_i,Y_i)$ partition $[N,M)$. Draw $U$ uniformly on $[\log N,\log M)$ and set $K=\lfloor e^U\rfloor$. The index $J$ of the interval containing $K$ has law $w$. This is the only randomness. With $H$ denoting Shannon entropy and $N\le k<M$ an integer,

$$\Pr(K=k)=\frac{\log(1+1/k)}{R},\qquad H(J)\le H(K)=\log R+\frac{\log N+\log M}{2}+O_N(R^{-1}).$$

Indeed $J$ is determined by $K$. Both $U$ and $-\log\log(1+1/K)$ lie between $\log K$ and $\log(K+1)$, and $\mathbb E(1/K)\le R^{-1}\sum_{k\ge N}k^{-2}$. Substitution in the entropy sum proves the estimate.

## Where the information goes

Let $D=Y_J-K$. Given $J$, the displacement and the threshold determine one another. The chain rule gives the conditional entropy for this sampling scheme, not a bound on the shared displacement vector in the Gaussian-prime argument:

$$H(D\mid J)=H(K)-H(J).$$

For example, obtaining $H(D\mid J)=o(\log M)$ would already require at least $M^{1/2-o(1)}$ record steps, since $H(J)$ is at most the logarithm of their count. The sampling construction provides no such lower bound.

In fact for every **fixed** positive integer $q$, the mutual information satisfies

$$0\le I(K\bmod q;J)\le\frac{q}{R}\sum_{i\text{ record}}\frac{1}{A_i}=o(1)\qquad(M\to\infty).$$

To see this, condition on $J=i$. The probabilities on the consecutive integers of the interval are decreasing. Split them into rows of length $q$, padding the last row with zeros. Each column sum is a residue probability. The largest and smallest sums differ by at most the first entry: the last entry in each row is at least the first entry in the next. Thus the maximum probability is at most $1/q+b_i$, where $b_i=\log(1+1/A_i)/(Rw_i)$. Conditional entropy is at least $-\log(1/q+b_i)$. Subtract the average of these lower bounds from $\log q$ and use $\log(1+t)\le t$ to get the inequality.

For the limit, let $t$ be the first index with $n_t>X$. As $X$ grows, $t\to\infty$ and the [distinct-block theorem](ORBIT-LINEAR-BLOCKS.md) gives $X/t\ge M_{t-1}/t\to\infty$. All record values at most $X$ occur before $t$, so there are $o(X)$ of them. The $A_i$ are distinct such running maxima, including the seed. Partial summation gives $\sum_i1/A_i=o(\log M)$.

On this fixed orbit, knowing $J$ gives the actual crossing edge and its entire history. Even that information reveals asymptotically nothing about the sampled threshold modulo a fixed list of primes (take their product). This does **not** cover arbitrary growing moduli, nor show that the actual records have low entropy. What remains unestablished is a lower bound on the joint residue entropy of the sampled record values themselves.

[moat]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Bounded-Step-Walks-on-Gaussian-Primes-September-26-2026/build/main.tex#L129-L174
