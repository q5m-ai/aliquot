# How regularly can the two returns at core 70 switch?

A word in A and B is **balanced** if any two contiguous subwords of equal length differ by at most one in their numbers of Bs. For instance `AABB` is unbalanced because of `AA` and `BB`. Balance concerns every length, not just frequencies of individual letters.

**Theorem** ([omr-oai, issue #22][source]). There is an absolute $H$ such that **every** length-$H$ block of an infinite legal 70/110 itinerary is unbalanced. The same $H$ works for finite legal stretches **if** their runs are capped at eight As and 629 Bs. It does not depend on a starting prime, period, or frequency. We do not compute $H$ or exclude an infinite itinerary with frequent failures of balance. A [separate bound on repeated blocks](REPEATED-BLOCKS-70-110.md) limits one way to build such an itinerary even when the blocks are unbalanced.

Here the letters are the [two specified returns](CORE-20-RETURNS.md#a-different-itinerary-70-and-110) to $70t$:

$$ A(t)=(37t+72)/35,\qquad B(t)=(1961t+9756)/1925. $$

Legal means that the core-70 cofactors, and also the intermediate cofactor $(37t+72)/55$ at core 110 on B, are primes greater than 11 and these are actual aliquot edges. Both returns strictly increase $t$. The [run-cap argument](CORE-20-RETURNS.md#a-different-itinerary-70-and-110) already supplies the caps for an infinite itinerary. We now use only its caps and the primes at core 70.

## Keep the prime condition when passing to a limit

If no such $H$ existed, center longer and longer balanced, capped legal words and take a subsequence stabilizing on every finite interval. In the shift orbit closure of the resulting two-sided word, choose a minimal nonempty closed shift-invariant subset $X$ (nested closed sets have nonempty intersection). Every finite factor in its language occurs in a legal stretch. Any two language words occur inside a common balanced factor, since both occur in the original two-sided limit. Thus balance compares words from anywhere in the language. By minimality each factor occurs with bounded gaps in every point of $X$: arbitrarily long gaps would give a point of $X$ omitting it. This is a limit of **words**, not an assertion that a limiting integer realizes an infinite orbit.

Fix a prime $r\notin\{5,7,11,37,53\}$, so both affine maps permute $\mathbb F_r$. For $x\in X$ let $C(x)$ be the starting residues whose forward path under the letters of $x$ never hits zero, counting both the start and all outputs. For a finite prefix, take a longer language word containing two copies separated by at least one letter. Realize that whole word on one legal stretch. Its strictly increasing return primes can equal $r$ at most once; the two copies have disjoint sets of time indices, so one avoids zero including its endpoints. The nested residue sets for longer prefixes are therefore nonempty. Their intersection $C(x)$ is nonempty and proper (it omits 0).

Write $T$ for the shift and $F_a$ for the map of letter $a$. We have $F_{x_0}C(x)\subseteq C(Tx)$, so cardinality cannot decrease. At a point of minimum cardinality, a finite future prefix witnesses failure for every excluded residue. The minimum thus holds on a whole cylinder, and every positive orbit hits that cylinder. Hence the cardinality is constant and the inclusions are equalities. At any point the same finite-witness argument now determines $C(x)$ from a prefix. Compactness gives one prefix length for all points.

## An aperiodic language is impossible modulo 13

Call a word *right-branching* if both of its possible next letters occur. In an aperiodic minimal $X$ there must be one at every length: otherwise the length-$k$ words form a finite deterministic successor graph, and recurrence forces periodicity. There cannot be two at the same length. Their longest common suffix $u$ has opposite preceding letters in the two words, and both right extensions would give $AuA$ and $BuB$, violating balance.

For each language word $v$ (including the empty word), form the bipartite graph of its possible left and right extensions, with edge $(a,b)$ if $avb$ occurs. All vertices have incident edges. A disconnected graph would have to consist of two disjoint edges. Then $v$ is the unique right-branching word of its length, and neither left extension of $v$ branches. But a right-branching word at the next length must have a right-branching suffix. Thus every such graph is connected.

Take $r=13$. If $k+1$ letters suffice to look up $C$, then on each edge for a length-$k$ word $v$ we have $F_a C(av)=C(vb)$. Connectivity makes the right-hand value independent of $b$; $k$ letters suffice. Iterating down to zero gives one nonempty proper set invariant under **both** maps. Modulo 13 the maps are $7t+8$ and $11t+6$. Their two compositions have the same slope and different intercepts. One composed with the inverse of the other is a nonzero translation: it acts transitively and cannot preserve the set.

## A balanced period cannot act as the identity

It remains to exclude a periodic $X$. A least cyclic period $W$ of length $n$ contains $0<k<n$ Bs by the caps. Two facts about any balanced periodic word are useful: $\gcd(n,k)=1$, and if its two letters act as noncommuting permutations then the permutation of its **least period** is not the identity.

Prove both by induction. A constant least period has length one; neither of two noncommuting permutations is the identity. In the mixed case $AA$ and $BB$ cannot both occur. Exchange letters if necessary so $BB$ is absent; pair each B with its preceding A and parse the cycle into $A,AB$. Rename these blocks A,B. Rotating the old period to a block boundary conjugates its permutation, so does not affect the identity test. The shortened period is still least: a proper repeating block would expand to a proper repeating block before parsing.

To check balance after parsing, take a shortest violating pair in the shortened word if one exists. Deleting the first or last letter shows that it must be $AuA,BvB$, where $u,v$ have equal length and equal B count. Write $f(A)=A,f(B)=AB$. Extend the first expanded occurrence by the first A of the next block and drop the first A of the second occurrence. The old word contains $Af(u)AA$ and $Bf(v)AB$: equal length, B counts differing by two. This contradiction proves balance. Parsing subtracts the B count from the A count, preserving their gcd, which equals $\gcd(n,k)$. The first permutation and the product of the two still generate the same noncommuting group. Induction proves both facts.

## A prime that obstructs this period

The slope of $W$ is $M/D$, where $M=37^n53^k$ and $D=35^n55^k$. We will find a prime $r\mid M-D$ outside $\{2,3,47\}$. It automatically avoids the primes of $MD$ by coprimality. The intercepts of the two compositions differ up to sign by $(2/35)(36/1925)(271-36)$, nonzero at this $r$. The maps do not commute there. By the least-period result $W$ is not the identity; its slope is one, so it is a nonzero translation. No starting residue can avoid zero on all its repetitions, contradicting $C(x)\ne\varnothing$.

Suppose instead $M-D=2^a3^b47^c$. Taking quadratic characters yields these equalities modulo 2 (use $M$ at the first three primes, $-D$ at the other two):

| Prime | Parity relation |
|---:|:---|
| 5 | $a+b+c=n+k$ |
| 7 | $b+c=0$ |
| 11 | $a=0$ |
| 37 | $a=n+k$ |
| 53 | $a+b=n+k$ |

Thus $a,b,c$ are even and $n,k$ have the same parity, hence are both odd by coprimality. At each prime $p$ outside $\{2,3,47,5,7,11,37,53\}$, $M-D$ must now be a **nonzero** square. The [finite certificate](certificates/balanced_70_110.py) starts with $(n,k)=(1,1)\bmod 2$. At each modulus $L$ it lifts each surviving pair to **all** pairs $(i,j)\bmod L$ above it, retaining $\gcd(i,j,L)=1$. For each eligible prime $p$ with $p-1\mid L$, it tests membership of $37^i53^j-35^i55^j$ in the table of nonzero squares modulo $p$. Fermat's theorem makes this necessary for the entire exponent class. Previously tested primes do not need retesting after a lift.

| $L$ | 16 | 144 | 720 | 5040 | 115920 |
|---|---:|---:|---:|---:|---:|
| Surviving pairs | 32 | 300 | 234 | 7 | 1 |

The final pair is $(1,1)$; it represents a residue class, **not** the assertion $n=k=1$. Since $4,18,46$ divide 115920, reducing the powers modulo $8,27,47$ respectively gives $M-D\equiv36$ modulo each. Hence $a=b=2$ and $c=0$. Yet $n>k\ge1$ gives $M/D=(37/35)^{n-k}(1961/1925)^k>1961/1925$ and $D\ge1925$, so $M-D>36$. This excludes the periodic case and finishes the compactness proof. ∎

One could search for an explicit $H$: at length $h$, enumerate balanced capped words and test progressively more eligible primes $r$. At each $r$ retain a word if **some** starting residue visits zero at most once, counting endpoints (a return prime might equal $r$). These are necessary tests, not primality certificates. If words survived at unbounded lengths with every fixed $r$ eventually tested, the same limit argument would work: any prescribed prefix occurs twice, separated, inside a factor of one surviving word tested at $r$, so one copy avoids zero. Both contradictions would apply again. This gives termination in principle, not a numerical value of $H$.

**Replay:** `python3 research/certificates/balanced_70_110.py` enumerates exponent classes through the displayed modulus. It neither computes a maximum length of legal stretches nor assumes that an integral affine itinerary consists of primes.

[source]: https://github.com/q5m-ai/aliquot/issues/22#issuecomment-7354598797
