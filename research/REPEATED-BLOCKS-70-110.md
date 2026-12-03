# Repeated blocks with different gaps at cores 70 and 110

The [balance obstruction](BALANCED-70-110.md) leaves open unbalanced patterns. This different restriction, due to [Omar (omr-oai) on #22][source], concerns copying a whole block with **two different gaps**. It does not assume balance.

**Theorem.** In an infinite legal 70/110 itinerary, start with any contiguous word $W_0$ of at least 640 return letters. At each enlargement $W_{i+1}$ must contain both $W_i X W_i$ and $W_i Y W_i$, where the gaps are either two different lengths of a run of the **same** letter (zero allowed), or the single letters A and B. There are at most **759 enlargements**. The gap choices may vary with $i$. More generally the two contexts may be different words $L,R$, each containing $W_i$: the two occurrences required in $W_{i+1}$ are then $LXR,LYR$ with the **same** $L,R$ for both. They may overlap. The bound is on nesting depth, not the number of returns or the length of a legal itinerary.

The return maps, read in time order at $70t$, are

$$A(t)=(37t+72)/35,\qquad Q(t)=(37t+72)/55,\qquad B(t)=(53Q(t)+108)/35=(1961t+9756)/1925.$$

Legal means the cofactors at core 70, and the intermediate $Q$ at core 110 on B, are primes greater than 11 on ordinary aliquot steps. Both return maps increase $t$. We use the [run restrictions](CORE-20-RETURNS.md#a-different-itinerary-70-and-110): at most eight consecutive As, at most 629 consecutive Bs, and never exactly six As between Bs. An infinite itinerary has a B; its first B input is at least 1654 since $1925\mid t+271$. Undoing at most eight earlier As gives $t_0\ge(1654+36)(35/37)^8-36>503$. Every intermediate $Q$ exceeds 503 as well, since its B input is at least 1654. Thus all those primes are nonzero modulo every prime in $\mathcal P=\{13,17,19,23,31,181,503\}$. The theorem works also on a **finite** stretch satisfying the three run restrictions and nonvanishing of all those cofactors modulo $\mathcal P$; it does not assume the restrictions for arbitrary finite prefixes.

## A nonnegative integer that decreases at each enlargement

For $r\in\mathcal P$ and a word $U$, let $C_r(U)$ be the starting residues that pass every nonzero test, including both endpoints and every intermediate $Q$. Write $F_U$ for the unguarded affine composition; both letters permute $\mathbb F_r$. If $W$ occurs inside $V$, transporting a surviving initial residue to that occurrence is injective. Thus $1\le |C_r(V)|\le |C_r(W)|$ on the stretches under consideration. For the finite argument it suffices that the whole word admit a surviving initial residue separately in each field; this need not be a realization by ordinary primes. Set

$$h(W)=\sum_{r\in\mathcal P}(|C_r(W)|-1).$$

A block of length 640 contains B. At B exactly three inputs are forbidden at each prime: the zero input, the root of $Q$, and the root of the output. They are distinct at these seven primes. Hence $0\le h(W)\le h(B)=\sum_{r\in\mathcal P}(r-4)=759$.

Suppose $V$ contains $LXR,LYR$ as in the theorem, and $h(V)=h(W)$. All the cardinality comparisons are then equalities separately at each prime, including those for $L,R,LXR,LYR$. Fix $r$. Every input for $L$ extends through either specified gap and $R$: the possible starts of the longer word are a subset of $C_r(L)$ of the same size. Likewise, at the start of $R$ each occurrence realizes all of $C_r(R)$. With $C=F_L(C_r(L))$ we obtain

$$F_X(C)=C_r(R)=F_Y(C).$$

No equality of the two occurrences' starting **integers** is being assumed. We compare residue sets, and each point of a transported set must pass the neighboring letters at that occurrence.

For $X=A,Y=B$ this is already impossible at $r=23$: $A^{-1}\circ B(t)=11t$, with 11 of order 22. The nonempty $C$ consists of units and would contain all of them. One of these maps to zero under A.

For runs of the same letter $T$, write $L=L'T^j$, $R=T^kR'$ with maximal $j,k$. Both remaining contexts are nonempty since each contains an opposite letter before trimming. This makes the two full run lengths $a$ and $a+d$ with $d>0$, both bracketed by the opposite letter. At the new cuts take $C_-=F_T^{-j}(C)$ and $C_+=F_T^k(C_r(R))$. Then $F_T^a(C_-)=F_T^{a+d}(C_-)=C_+$. Both sets are invariant under $F_T^d$; each must contain a **whole cycle** of this permutation. These are transported sets, not necessarily all survivors for the shortened $L',R'$. Every point must pass the preceding or following guards appropriate to that cut. The first B of $R$ comes after at most eight As, leaving at least seven further letters; the first A comes after at most 629 Bs, leaving at least three. The test continuations below therefore lie wholly inside the common context.

## Finite certificate at the two cuts

| Competing runs | Where tested | Required for a whole cycle of $F_T^d$ | Fields |
|---|---|---|---|
| A: $a<a+d$ in $\{0,1,2,3,4,5,7,8\}$ | Start | An allowed preceding B, then $A^a B$ and the same seven following letters | 13, 17, 19, 23, 31 |
| B: $251\nmid d$ | Start | An allowed preceding A and the first B of the longer run | 503 |
| B: $251\mid d$ | End | The next A and the same three following letters | 17, 23, 181 |

In the first and last rows, for **each** choice of lengths and continuation at least one indicated field excludes every cycle. There are $\binom82 2^7=3584$ cases in the first row. For the middle row B modulo 503 has cycles of lengths $1,251,251$; since 251 is prime, $B^d$ has the same cycles as B whenever $251\nmid d$. None passes both guards. In the last row $d\le629$ leaves just 251 and 502, giving $2\cdot2^3=16$ cases.

**Replay:** `python3 -m research.certificates.spacers_70_110`. The [finite certificate](certificates/spacers_70_110.py) pulls each forbidden zero back to the start of its word by inverting the current affine expression. A preceding-letter check instead transports that letter's forbidden inputs **forward** to the cut. It enumerates cycles in the prime field and asks if any is disjoint from all forbidden residues. The [tests](../tests/test_issue22_spacers.py) independently compare the roots to direct forward iteration, including the intermediate prime. An individual residue surviving some guards is not enough; nor would a surviving modular word establish a prime orbit.

In every case equal height is impossible. Each enlargement strictly lowers a nonnegative integer initially at most 759, proving the bound. ∎

**Consequences and limits.** In a uniformly recurrent candidate (each word recurs with bounded gaps), choose a word $W$ of length at least 640 minimizing $h$ among such words. Choose $H$ so every length-$H$ context contains $W$. If the same two length-$H$ contexts allowed two different fillings of the specified kind, a finite block containing both occurrences would have height below $h(W)$. Thus these contexts determine at most one missing run length for a specified letter, and at most one missing single letter. Here $H$ may depend on the itinerary.

For example, suppose each successive word consists of at least two copies of the preceding word, separated only by runs of As. Later words start and end with the earlier word. If every tail of stages uses at least two different inserted spacer lengths, then for any sufficiently long earlier $W$ some later word contains both $WA^aW$ and $WA^bW$, $a\ne b$. This also covers changes *between* stages that use only one length each. Repeating would exceed 759 enlargements. If instead every spacer from a word $W_N$ onward has the same length $s$, the constructed limit is $(W_N A^s)^\infty$, regardless of the copy counts. This rules out that construction of a **nonperiodic** itinerary; it is not an exclusion of general switching or of escape on an unrestricted orbit.

[source]: https://github.com/q5m-ai/aliquot/issues/22#issuecomment-7362105398
