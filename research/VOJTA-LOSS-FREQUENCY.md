# How often can large square factors pay for exceptions to the mod-7 rule?

**Conditional on the effective truncated Vojta inequality**, there is a restriction on one way a fixed orbit can keep [incurring charges modulo 7](SEVEN-FREQUENCY.md#1-counting-the-exceptions). It concerns *composite* sources $2r^2p$ of double misses. It is not a bound for all sources, or a conclusion about the unknown continuation of 276.

The input is [Theorem A][A] of OpenAI's *Vojta's conjecture and strong Bombieri–Lang*, from the arithmetic tensor geometry work. I assume its inequality for rational points, not its effectivity, and have not verified its proof. The new step here is to differentiate a **whole block of successor equations**, keeping the cores fixed. The denominators of all those derivatives must fit under **one** truncated prime count, not a count for each step. A very structured block can evade this: the theorem's exceptional set cannot simply be dropped.

## A frequency consequence first

For example, take square bases between $n^{1/10}$ and $n^{3/20}$. In a block of any **fixed** length starting at a background term and consisting only of hits and background terms as defined below, **eleven** such hits force an exact polynomial relation once the starting value is sufficiently large. The bound on how large depends on the length. This is not a uniform bound of ten on the total hits in an infinite orbit.

Write $n_{i+1}=s(n_i)=\sigma(n_i)-n_i$. Consider one even orbit tending to infinity. Call a term $n$ a hit if it is a source $C$ ($2\parallel n$, $3\nmid n$) with $4\mid s(n)$, of the form

$$n=2r^2p,\qquad r,p\text{ primes},\qquad r\equiv2\pmod3,\qquad n^\delta\le r\le n^{1/4-\delta},\qquad 0<\delta<1/8.$$

Every such source misses 3 at both ends of its edge since $3\mid\sigma(n)$. The condition $4\mid s(n)$ is necessary for immediate recapture on the next edge, **not sufficient**. The proof does not assume recapture. We may optionally require a positive charge in the definition of a hit. Whichever definition we use, suppose all other terms, except possibly a set of indices of density zero, are background terms $cz$ with $z$ prime, $z\nmid c$, $c=n^{o(1)}$. The exceptional set of indices here is an assumption on the orbit, **not** the algebraic exceptional set in Vojta's inequality.

If the hits have positive upper density, put $k=\lfloor1/\delta\rfloor+1$. Then on a positive-upper-density set of starting indices we must see **the same finite pattern**: a background term $x=c_0z_0$ followed at fixed offsets by $k$ hits, with no other hits or exceptional indices through the last one. Moreover:

- One fixed polynomial with integer coefficients in the background cores, their divisor sums, the $k$ square bases and the initial partner $z_0$ must vanish there. It is a **nonzero polynomial in $z_0$ even after the other data are substituted**. Within this alternative, fixing the auxiliary data leaves boundedly many candidate partners, not merely a restriction to an arithmetic progression.
- For one fixed integer vector $(a_0,\dots,a_k)\ne0$ the square bases $r_1,\dots,r_k$ in time order must obey

$$\boxed{a_0+\sum_{j=1}^k a_j\frac{\log r_j}{\log x}=o(1).} \tag{1}$$

For instance, if for every such fixed pattern and nonzero integer vector the proportion of starts within distance $\eta$ of that linear equality has upper limit tending to zero with $\eta$, the hits have density zero. We have **not** proved this nonconcentration on an actual unknown orbit. Assuming escape here describes a necessary condition, not a way to infer escape from an already nonrepeating tail.

## A denominator test for a single block

Fix $h\ge1$ and $I\subseteq\{1,\ldots,h\}$. Write the actual terms as

$$n_i=d_i z_i\quad(0\le i\le h),\qquad d_i=\begin{cases}c_i r_i^2&i\in I,\\ c_i&i\notin I.\end{cases}$$

Here $d_i>1$, $z_i$ is a prime not dividing $d_i$, and for $i\in I$ the prime $r_i$ does not divide $c_i$. The primes may repeat across positions. Write $v_i=\sigma(c_i)$ for $i<h$. Then $V_i=\sigma(d_i)$ equals $v_i(1+r_i+r_i^2)$ at marked positions and $v_i$ elsewhere. With $A_i=V_i-d_i=s(d_i)>0$ the exact equations are

$$d_{i+1}z_{i+1}=A_i z_i+V_i. \tag{2}$$

In the block calculation the square bases are indexed by their **offsets** rather than their order in (1). Use the auxiliary data $w=((c_i)_{0\le i\le h},(v_i)_{i<h},(r_i)_{i\in I})$. In the algebraic argument we treat $c_i,v_i$ as coordinates; we **do not** differentiate the arithmetic function $\sigma$. Define

$$J_0=1,\qquad J_j=\frac{z_0\prod_{i<j}A_i}{z_j\prod_{1\le i\le j}d_i},\quad
D=\operatorname{lcm}_{0\le j\le h}\operatorname{den}(J_j),\quad M=\max_i n_i.$$

The denominators are reduced **after** multiplying along the path. This is the same signed-index bookkeeping as in [comparing two stretches](ALPOGE-RETURN-INDICES.md#what-cancels-when-an-ordered-list-repeats), but now there need not be a second copy of the word. Put $R=\operatorname{rad}(\prod_i z_i\prod_i c_i\prod_{i<h}v_i\prod_{i\in I}r_i)$, counting each prime once.

**Claim.** For each fixed $h,I$ and $\epsilon>0$ there is a finite list of integer polynomials $P(w,T)$ such that, for sufficiently large $M$, either

$$\boxed{D\le R M^\epsilon} \tag{3}$$

or a polynomial on the list satisfies $P(w,z_0)=0$ with $P(w,T)$ not identically zero at these $w$. The list and threshold are independent of the seed and of all the prime labels. No numerical threshold for 276 is asserted.

### Proof using the new height inequality

Work on the open set of the affine $(w,z_0)$ space where the coordinates, the $d_i$ and the recursively defined $z_j$ are nonzero. Restrict to an irreducible closed subvariety $Y$ of this open set, over $\mathbb Q$. It suffices to prove the alternative on a nonempty open of $Y$: apply Noetherian induction on the components of its complement, starting with the whole space. Write $K=\mathbb Q(Y)$.

If $z_0$ is algebraic over $\mathbb Q(w)$ in $K$, clear denominators in a polynomial relation and remove the locus where its leading coefficient vanishes. This is precisely the polynomial alternative. **Relations among the cores alone** need not force this branch.

Otherwise select a transcendence basis $t$ of $\mathbb Q(w)$ from the $w$ coordinates. Now $z_0,t$ form a transcendence basis of $K$. The rational top forms

$$\omega_j=d\log z_j\wedge\bigwedge_l d\log t_l$$

satisfy $\omega_0\ne0$ and $\omega_j/\omega_0=J_j$: modulo the span of the $dt_l$, all differentials of $w$ vanish in characteristic zero, so (2) gives $d_{i+1}\,\mathrm dz_{i+1}=A_i\,\mathrm dz_i$. This is where we use the successor relation.

Use the [logarithmic form argument](VOJTA-ALIQUOT.md#1-getting-a-radical-bound-without-assuming-away-the-exceptional-set) on a smooth projective model of $Y$. Resolve the functions $w,z_0,\ldots,z_h$ to morphisms to the projective line, with the reduced union $B$ of their zero and pole divisors simple normal crossings. Each $\omega_j$ is a section of $K_Y+B$ on this model: at a prime divisor each logarithmic differential is a regular form plus a multiple of the same $\mathrm du/u$ for a local parameter $u$. Their wedge has at most a simple pole. Off the base locus, the height of their projective values is at most $h_{K_Y+B}+O(1)$ (resolve the linear system and subtract the effective fixed divisor).

Theorem A, applied over $\mathbb Q$ off its proper closed set, bounds this last height by

$$N^{(1)}(B)+\eta h_{\rm ample}+O(1)\le\log R+O_Y(\eta\log M)+O_{Y,\eta}(1).$$

Indeed, away from finitely many primes, reduction into $B$ forces at least one listed function to reduce to zero or infinity, and even simultaneous contacts cost **one** $\log p$. On an open where the original coordinates lift to the model, their heights bound the ample height up to fixed factors by the rational map to a projective embedding. All coordinates have height $O(\log M)$ since $v_i\le c_i(1+\log c_i)$. Take $\eta$ sufficiently small on this fixed model. The projective height on the left is **exactly** $\log D$: (2) gives $0<J_j\le1$ at our positive points, and clearing the common denominator in $[1:J_1:\cdots:J_h]$ gives a primitive vector. This proves (3) on the required open. The induction handles the discarded closed sets and yields only finitely many polynomials.

## Which primes can cancel the bound?

Set

$$S=\prod_{i\in I}r_i,\qquad Z=\prod_{p\mid \prod z_i,\ p\nmid S}p,\qquad
G=\gcd\left(S^2 Z,\prod_{i\in I,\ i<h} A_i\right).$$

The product defining $Z$ is over **distinct** primes. Whenever (3) holds, it implies

$$\boxed{\frac{S^2}{\operatorname{rad}S}\le M^\epsilon z_0 G\left(\prod_{i=0}^h c_i\right)\left(\prod_{i<h}v_i\right)\left(\prod_{i<h,\ i\notin I}A_i\right).} \tag{4}$$

Indeed $D z_0\prod_{i<h} A_i$ is divisible by every $z_j\prod_{1\le i\le j}d_i$, including $j=0$. The last unreduced denominator contains $S^2$ and the whole list covers $Z$, coprime to $S$. Removing the marked $A_i$ leaves $(S^2 Z)/G\mid D z_0\prod_{i<h,\ i\notin I} A_i$. Use $R\le Z\operatorname{rad}(S)\prod c_i\prod v_i$ and cancel $Z$. This argument does not require the partners to be distinct. Repetition of a square base increases the left side relative to $S$.

### Applying (4) at positive density

For the hits in (1), take $I$ to be their offsets, $c_i=2$ at a hit. Then

$$A_i=r_i^2+3r_i+3.$$

No marked base divides **any** such $A_i$: modulo a prime $r\equiv2\pmod3$, a root would give a nontrivial cube root of unity by $t=r_i+1$, $t^2+t+1=0$. For fixed block length, $1/2\le s(n)/n\le\log n$ at even sources gives $n_i=x^{1+o(1)}$ throughout. Thus every marked $A_i$ is at most $x^{1/2-2\delta+o(1)}$, while every partner is at least $x^{1/2+2\delta-o(1)}$. This rules out the remaining cancellations in $G$, so $G=1$.

The other factors on the right of (4), apart from $M^\epsilon z_0$, are $x^{o(1)}$. Its left side is at least $S\ge x^{k\delta-o(1)}$. Since $k\delta>1$, choose $0<\epsilon<k\delta-1$. Then (4) fails for all sufficiently late such blocks, leaving only the polynomial alternative.

To justify the frequency assertion, take prefixes of length $N$ with at least $\rho N$ hits for a fixed $\rho>0$. Divide into bins of fixed length $b>2(k+1)/\rho$. Discard bins containing any exceptional index, costing $o(N)$ positions, and a final partial bin. A positive proportion of bins have at least $k+1$ hits. No two hits are consecutive because $4\mid s(n)$ at a hit. Choose the start immediately before the second hit and stop at the $(k+1)$-st; the start is a background term.

There are finitely many lengths, offsets and polynomials, so some fixed choices recur at positive upper density. Group the chosen polynomial by monomials in $z_0,r_1,\ldots,r_k$, evaluating all remaining coordinates first. The nonzero coefficients are integers of size $x^{o(1)}$. At least two distinct monomials survive, as the specialized polynomial in $z_0$ is nonzero yet vanishes at a positive value. The largest absolute term and some other term differ in magnitude by a bounded factor, by cancellation. Taking logs and using $z_0=x^{1+o(1)}$ gives (1) for a fixed pair of monomials on a further positive-upper-density set.

## A finite check and what the inequality cannot see

The actual passage on a different seed

```text
23394564 → 35741786 → 21211012 → 16096188
```

has classes $B,C,D,B$ in the [mod-7 test](SEVEN-FREQUENCY.md). At the charged source $2\cdot17^2\cdot61837$ (a hit for $\delta=1/12$) the multiplier numerator $s(2\cdot17^2)=343$ does not cancel the square of 17. Use the cores $36,578,796,12468$. The common denominator $D=3050708305445898497304$ is the product of the last three terms divided by 4. The **last derivative alone** has denominator only $1851415736136$. The [offline checks](../tests/test_vojta_loss_frequency.py) verify the transitions, the prime partners, the joint denominator and a repeated-partner case. This does not test the asymptotic threshold or Theorem A.

**Exact limitation.** On a fixed-length block made only of background terms, $I$ is empty. Then $D$ divides $\operatorname{rad}(\prod z_i)\prod_{i=1}^h d_i$, since each unreduced denominator uses just one $z_j$ and a prefix of the $d_i$. So $D/R\le M^{o(1)}$ and (3) is automatic, **even if charges recur at the prime sources** $2p$ with $p\equiv1,13,73\pmod{84}$. This height estimate alone cannot control those charges. Nor have we excluded the polynomial branch or proved the background hypothesis for 276. A [different test using field-cover spectra](TENSOR-PRIME-SWITCHES.md) conditionally constrains switches between long repetitions even for prime-only partners.

[A]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L223-L290
