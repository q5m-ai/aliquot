# Where must large primes enter an escaping aliquot orbit?

The [core-19 theorem](approaches/size-change-termination/REPORT.md#the-core-19-theorem) forces an escaping orbit **out of** a set of factorizations, not down in value. Here is a first return that illustrates the difference:

$$
18\cdot251\ \longrightarrow\ 90\cdot59\ \longrightarrow\ 90\cdot97
\ \longrightarrow\ 54\cdot263\ \longrightarrow\ 18\cdot971.
$$

The displayed factors on the right of each product are the largest primes. At both ends the prime is $11\bmod 60$: the parity, modulo-3 and modulo-5 tests at the core-18 source all agree. The proposed direct core-18 successor would need the prime $(7p+13)/6$, which is $295=5\cdot59$ at the start. Yet the actual first return even to *any* core at most 19 is higher, and every intervening step grows. Thus neither ordinary size nor the cofactor prime has to decrease at these returns.

## A necessary condition with no bound on the cores

Write $s(n)=\sigma(n)-n$, $P(n)$ for the largest prime factor of $n>1$, and $c(n)=n/P(n)$. Call a source **high** if $c(n)\ge20$ and **low** otherwise. A terminating orbit stops at 0; all terms of an escaping (nonterminating, nonperiodic) orbit exceed 1. For an edge $n\to m=s(n)$ on such an orbit put $p=P(n)$ and $q=P(m)$.

**Claim.** On every escaping orbit, $q$ is unbounded on the **high-source** edges of the following two kinds taken together:

1. $q>p$ (a local increase, not necessarily an all-time record);
2. $n=p^2$ and $m=p+1=bq$ with $b\in\{6,12,18\}$.

In particular, arbitrarily large primes must enter at high sources: on these edges $q\nmid n$ and $q>p/18$. “Enter” means absent from the immediate source, not necessarily from all previous terms. If the orbit eventually has constant parity, the second kind cannot recur: for odd $p$ it changes parity. In that case the local increases alone must reach arbitrarily large primes.

### Proof: follow the largest prime from one high source to the next

An escaping orbit has distinct terms and tends to infinity. Suppose that both kinds of edge have $q\le B$ on one such orbit. Work far enough along it that all low terms $bq$ have $q>\max(B,50)$; this is possible since $b\le19$. By the core-19 theorem there are infinitely many high terms. We need two facts about what can happen **between** them.

**Entry into cores 6, 12 or 18.** Suppose a high $n=ap$ maps to $bq$ with $b\in\{6,12,18\}$. If $q>p$ this is already an edge of the first kind. If $q\le p$, scale each proper divisor of $a$ by $p$ and add the distinct proper divisor 1. This works even if $p\mid a$, and gives

$$p\,s(a)+1\le s(n)=bq\le bp,\qquad s(a)< b\le18.$$

If $n$ is even, $p\ge q>50$ is odd and $a\ge20$ is even. Since $s(a)\ge 1+a/2$, it suffices to check even $20\le a\le32$. Only 22 and 26 have $s(a)<18$. Their successors $14p+36$ and $16p+42$ are nonzero modulo 3, unlike $bq$. If $n$ is odd, its even successor implies $\sigma(n)$ is odd, so $n$ is a square (pair its divisors). Thus $p\mid a$; unless $a=p$, the proper divisor $p$ of $a$ contradicts $s(a)<18$. This leaves exactly the claimed prime-square form. For instance $2081^2\to 2082=6\cdot347$ is an actual entry with a *smaller* largest prime. We do not claim it causes escape.

**Entry into any other low core.** From a low source $du$ with $u$ the large prime, the successor is $s(d)u+\sigma(d)$. If $d$ is odd, the successor is odd, and every odd $d\le19$ is deficient ($s(d)<d$). The other even cores are $2,4,8,10,14,16$. They too are deficient; their successors, respectively, are $u,1,u,2u,u,1$ **modulo 3**, all nonzero. Their successors are even. Thus neither case can reach 6, 12 or 18 **while still low**. Each step out of these deficient cores strictly decreases the value, since $u>50>\sigma(d)$ for every such $d$. This includes the last step into a high term. The case $d=1$ would terminate, so cannot occur here.

Start at a high term $n$ on this tail. A high-to-high step has $P(m)\le\max(p,B)$. For a high-to-low entry $bq$, we have $q>B$ and so $q\le p$; the first fact rules out $b\in\{6,12,18\}$ by the assumed bound on the second kind of edge. By the second fact every value from $bq$ through the next high term $z$ is at most $bq\le19p$. **At that high term the largest prime is smaller than at the previous high term:**

$$P(z)=z/c(z)\le 19p/20<p.$$

Induction bounds the largest prime at *all* subsequent high terms by the larger of $B$ and the starting largest prime. All intervening low terms are bounded in value by 19 times that bound. Hence the whole tail uses only finitely many primes. This contradicts [Proposition K](GLOBAL.md#proposition-k--finitely-many-adjacent-pairs-with-fixed-prime-support): by the classical S-unit theorem only finitely many distinct sources can have both endpoints supported on a prescribed finite set of primes. This last input concerns adjacent terms, not the false assertion that smooth integers are bounded. ∎

The [effective form of Proposition K](EFFECTIVE-PRIME-SUPPORT.md) also quantifies the primes **present** in arbitrary long blocks or large adjacent pairs. Those primes need not be arrivals; the location argument above serves a different purpose.

## Why this is not yet a proof of Catalan–Dickson

A bound on those two kinds of successor prime **depending only on the seed** would now suffice. Not even a bound in terms of the *source's largest prime* works across seeds. Take $n=6\cdot5^e$ with $e\ge2$: the core is high, $P(n)=5$, and

$$s(n)=6u,\qquad u=(3\cdot5^e-1)/2.$$

Given any $Y\ge5$, choose $e$ divisible by $\ell-1$ for every prime $7\le\ell\le Y$. Then $u\equiv1\pmod\ell$ for all those primes by Fermat's theorem; $u$ is odd, coprime to 15, and greater than 1. So $P(s(n))>Y$. This happens on a growing step **followed by another growing step**, since $6u>n$ and every proper multiple of 6 is abundant. The choice of $e$ changes the seed; it is not a construction of infinitely many such steps on one orbit.

The obstruction is therefore on the actual orbit: we cannot bound how large these prime replacements get for one fixed seed, or make them continue without bound for an explicit seed. The first-return example rules out paying for every replacement by an immediate descent on re-entry. Neither direction of the conjecture follows. [Exact example checks](../tests/test_high_core_prime_arrivals.py) are separate from the proof; no claim of historical novelty or formal verification is made.
