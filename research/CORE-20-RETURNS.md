# What irregular returns to core 20 would cost

An escaping orbit with cores eventually at most 31 would have to spend a positive fraction of its **ordinary steps** in runs of six consecutive core-20 terms. Yet no single run of **direct returns** could be arbitrarily long. These are compatible necessary conditions on one orbit, not a proof of the core-20 case.

This note incorporates omr-oai's [return-count and record bounds][counts], [frequency and run bound][runs], and [70/110 switch obstruction][switches] on issue #22. The last is a **different** subsystem, not part of the core-31 alphabet; the later [balanced-switching theorem](BALANCED-70-110.md) concerns that subsystem only. The [odd three-prime descent](THREE-PRIME-ODD-DESCENT.md) from the second comment does not assume bounded cores at all. No historical priority is claimed.

## Which cores can recur through 35?

Write $n=ap$, $p=P^+(n)$ the largest prime factor, $a=n/p$ the core, $s=\sigma-\mathrm{id}$, and $f_a=s(a)/a$. On an escaping tail with $a\le K$ we have $n\to\infty$ by distinctness, so eventually $p>K$ and $a\ge2$ (a prime maps to 1). The exact update is

$$s(ap)=s(a)p+\sigma(a)=f_a n+\sigma(a).$$

For $K\le35$, take all cofactors above 83. Parity is constant since $\sigma(ap)=\sigma(a)(p+1)$ is even. The nondeficient cores through 35 are exactly $6,12,18,20,24,28,30$; all deficient cores give strict decreases since $\max \sigma(a)/(a-s(a))=63$ over the deficient cores in $[2,35]$. An odd tail is therefore impossible. From 28 one goes to $28(p+2)$; the next core, divisible by 28, must again be 28. Three successive primes $p,p+2,p+4>3$ are impossible. At every other even core not divisible by 3, $s(a)p+\sigma(a)$ is nonzero mod 3 for either unit residue of $p$ (substitution at $2,4,8,10,14,16,20,22,26,32,34$). Leaving multiples of 3 is irreversible on the tail.

It cannot stay in multiples of 6 either. From 12, the successor $4(4p+7)$ has exactly two factors of 2; from 24, $12(3p+5)$ has at least three. Among the allowed multiples of 6 these force a return to 12 and 24 respectively. The prime updates multiply $p+7$ by $4/3$, or $p+5$ by $3/2$; indefinite repetition contradicts integrality. From 30, the successor $6(7p+12)$ can have core only 6 or 30. An exit to 6 is followed by $42(p+2)$, impossible within 35 since the largest prime exceeds 83. Repeating 30 multiplies $p+6$ by $7/5$ and cannot continue forever. Only 6 and 18 remain; their infinite itinerary was excluded by the [intermediate-prime argument](approaches/size-change-termination/REPORT.md#the-core-19-theorem). This proves the [issue-body reduction][issue].

Thus for cap 31 the late alphabet is contained in

$$\mathcal A=\{2,4,8,10,14,16,20,22,26\};$$

for cap 35 add 32 and 34. Only 20 can prevent eventual strict decrease, so it must occur infinitely often.

## Counting all visits below a height

For **any fixed integer $K\ge3$**, put $\alpha=\log(K-1)/\log K<1$. On one escaping tail of core at most $K$, there are $O_K(X^\alpha)$ visits to $[1,X]$, **including visits after excursions above $X$**. This gives both a record bound and summability of the error in the logarithmic growth model.

Here is the counting argument of [the first comment][counts]. Put $P=\prod_{\ell\le K}\ell$ over primes. Start with each class $n=r+mt$, $m=P$. Its current formal term is $Ut+V$, initially $U=P,V=r$. The core at every actual visit is exactly the part supported on primes $\le K$. Decode its valuations, keeping $P\mid U$. For each $\ell\mid P$ put $d=v_\ell(U)\ge1$, $e=\lfloor\log_\ell K\rfloor$ and $v_\ell(0)=\infty$:

* If $v_\ell(V)<d$, the valuation is fixed; reject it if greater than $e$.
* Otherwise $d>e$ is impossible. For $d\le e$, split $t$ modulo $b=\ell^{e+1-d}\le K$. Exactly one residue gives divisibility by $\ell^{e+1}$ and is discarded. Substituting $t=c+bt'$ on each other class multiplies $m,U$ by $b$ and fixes its valuation strictly below the new $v_\ell(U)$.

Reject decoded cores outside $[2,K]$. We now have $a\mid V$ and $Pa\mid U$. Applying the affine update preserves integral coefficients and $P\mid s(a)U/a$. No actual start on the tail is lost. Give a class weight $m^{-\alpha}$. A split does not increase total weight: $(b-1)b^{-\alpha}\le1$ since this expression increases for $b\ge2$ up to equality at $K$.

Stop refining when $m\ge X\ge P$. Ignore dead branches and contract deterministic chains; a branch which never splits again is a terminal class as well. Each path has only boundedly many splits before reaching $X$, and each split is finite. The terminal classes have total weight at most $P^{1-\alpha}$ and modulus at most $KX$, so there are $O_K(X^\alpha)$ classes. A class with $m\ge X$ accounts for at most one positive start through $X$. On an infinite nonsplitting branch any two visits **of this same orbit** would have identical infinite core suffixes. Their time difference would give a periodic core schedule, impossible on an escape by [Proposition P](RECOVERY.md#proposition-p--periodic-fixed-core-schedules-cannot-escape). This proves the count, without imposing any time cutoff on returns. The sharper exponents below concern prefix maxima, not all visits below $X$.

Dyadic summation now gives $\sum_i 1/n_i<\infty$. Since $\log(n_{i+1}/n_i)-\log f_{a_i}=\log(1+\sigma(a_i)/(n_i f_{a_i}))=O_K(1/n_i)$, the difference $\log n_h-\sum_{i<h}\log f_{a_i}$ has a finite limit. In particular the log-slope sum tends to $+\infty$, not merely to a positive value on selected short words.

## Direct returns versus detours through core 31

Count the first $k$ completed first returns from 20 to 20 on the late tail. Write $D_k$ for one-step returns and $I_k$ for all others, regardless of their length. A direct return has slope $11/10$. On a detour the last core before 20 must be 2 or 4: cores 8 and 16 cannot output a multiple of 5; $10,14,22,26$ output 2 mod 4. If the last core is 4, its predecessor cannot be 20: the cofactor $t=(11p+21)/2$ at 4 would make $3t+7=20q$ divisible by 11. Neither can it be 16: $4t=15p+31$ gives $t=4\bmod 5$, so $5\nmid3t+7$.

Thus a detour ending via 2 has product at most $(11/10)/2$. Via 4 the preceding slope is at most $7/8$ and the product at most $(11/10)(7/8)(3/4)=231/320$; other interior slopes are below one. The preceding log-sum limit at return times forces

$$D_k-\frac{\log(320/231)}{\log(11/10)}I_k\longrightarrow+\infty.$$

The coefficient is about $3.4194$. A constant direct tail is impossible: $q+21=(11/10)(p+21)$ consumes a factor of 10. Hence infinitely many runs have at least four direct returns. The cap matters: $190420\to209504\to203020$ is an actual **gaining** $20,32,20$ detour.

## Lower bounds for the running maximum

Let $M_j$ be the maximum among the first $j$ terms. Under each indicated eventual restriction, $M_j\ge c j^\gamma$ for all sufficiently large $j$ on an escape (the constant can depend on the orbit).

| Restriction | $\gamma$ |
|---|---:|
| Cores at most $K\ge3$ | $\log K/\log(K-1)$ |
| Cores at most 31 | $4$ |
| Cores at most 35 | $5/2$ |
| Only $20,20$ and $20,8,4,20$ returns | $10$ |

The first row follows by setting $X=M_j$ in the visit count. For the next two put $\alpha=1/4,2/5$ respectively. Write $t_{2,5}=2^{v_2(t)}5^{v_5(t)}$, $d_a=a_{2,5}/s(a)_{2,5}$ and $w_a=f_a^5 d_a^{-\alpha}$. All weights lie strictly between 0 and 1. A word of cores has $L=\prod f_a$, $D=\prod d_a$, $W=\prod w_a=L^5D^{-\alpha}$. The difference of two starting integers realizing this word is multiplied by $L$ at its end. Thus starts are spaced by at least the reduced denominator of $L$, which is at least $D$: at 2 and 5 the denominator uses $\max(0,-v_\ell(L))$, while $D$ uses the signed exponents $-v_\ell(L)$ and need not itself be integral.

The [weight certificate](certificates/core_weights.py) uses a finite graph containing every sufficiently late word. For $ap\to bq$ write $s=s(a)$, $S=\sigma(a)$, $g=\gcd(s,S)$. The equation $bq=sp+S$ with $p,q$ large odd primes forces $\gcd(b,s)=\gcd(b,S)=g$ and $s+S-b=0\bmod 2g$. The state tracks the cofactor modulo $5,7,11,19$, initially unknown units except at 19, where every unit is allowed. Propagate known residues by the equation, rejecting zero cofactors. If the input is unknown and $s$ is a unit, allowing an unknown output only enlarges the graph; if $\ell\mid b$, a known right side must vanish and the output is unknown. For the two specified returns use instead every unit modulo $13\cdot17\cdot19\cdot23$ and test **each intermediate prime**. The two prime-to-prime slopes are $11/10$ and $231/320$; their denominators multiply without cancellation. Use weights $10^{-1/10},320^{-1/10}$ in this graph.

| Case | States | Steps per check | Upper mass from the worst state, in units of $10^{-7}$ |
|---|---:|---:|---:|
| 31 | 31,999 | 128 | 1,571,070 |
| 35 | 44,879 | 128 | 5,774,668 |
| Two returns | 76,032 | 64 returns | 2,739,348 |

Here mass is the sum of products of edge weights over all walks of that length. The program rounds each weight **up** to a multiple of $10^{-5}$ by integer powers, starts the depth-zero mass at 1, and rounds **up** to $10^{-7}$ after each weighted sum. Each certified maximum is below 1. Grouping walks in pieces of that fixed length gives an $O(\rho^h)$ bound, $\rho<1$, on the sum of weights of all realizable length-$h$ words (sum over the finitely many initial states).

For a prefix of maximum $X$, end each block at the first $W\le X^{-\alpha}$. Complete blocks have $\min w_a\,X^{-\alpha}< W\le X^{-\alpha}$ and lengths between two positive constant multiples of $\log X$; any last incomplete block costs $O(\log X)$. Summing the geometric mass bound for these lengths gives $O(X^{\alpha-\epsilon})$ **distinct** complete words for some $\epsilon>0$. We still need to count repeated uses of a word. Choose $0<\delta<\alpha\epsilon/5$. When $L\ge X^{-\delta}$, spacing by $D\ge X^{1-5\delta/\alpha}$ allows at most $1+X^{5\delta/\alpha}$ distinct starts per word. When $L<X^{-\delta}$, start the tail late enough that its remaining total log correction is less than $\log2$; the block multiplies the actual value by at most $2X^{-\delta}$. Only $O(1/\delta)$ such blocks can occur consecutively, since values start at most $X$ and stay at least 1. The strict exponent saving absorbs the $O(\log X)$ length, giving $j=O(X^\alpha)$. For the last row take $\alpha=1/10$; the prime-start spacing is $W^{-10}\ge X$ on a complete block. No shrinking-block argument is needed and each return costs at most three ordinary steps.

## How often, and how long, can 20 repeat?

These bounds from [the second comment][runs] count different things. Let $R(N)$ count starts $i<N$ of **six terms** all of core 20, with overlaps. For a cap-31 escape,

$$\liminf_{N\to\infty}R(N)/N\ \ge\ \frac{\log(1000/999)}{\log(9/4)}>1/1000.$$

Set $d=999/1000$. From every sufficiently late position one can take $1\le h\le134$ steps such that $\prod_{i<h} f_{a_i}/d^h\le1$, or this quotient is at most $9/4$ and six 20s end at the block endpoint, all within the block. At a start other than 20 the first alternative holds immediately. From 20 the [forward certificate](certificates/core_runs.py) keeps a prime $mt+c$ and the forbidden parameter residues at each prime $\ell\le83$ from **all** cofactors so far. For an edge, integrality of $(ut+v)/b$, with $u=s(a)m$, $v=s(a)c+\sigma(a)$, either fails or specifies one class $t=r+(b/\gcd(u,b))z$. Substitute into the old exclusions and exclude zeros of the new cofactor. A full exclusion modulo any test prime kills the branch. Stop when the scaled product is at most 1; at a sixth 20 check the allowance even without testing the final edge. In exact fractions, 67,724 unstopped words including the root, peak width 1,603, leave **zero** at depth 134; no charged exit exceeds $9/4$. Surviving a local test never establishes primality.

Concatenate the blocks, starting each at the previous endpoint. Each charge marks a distinct six-run start; an unfinished block contributes only a bounded multiplier. The actual log corrections are bounded as above (even $o(N)$ suffices). Thus $0\le\log n_N\le O(1)+N\log d+R(N)\log(9/4)$, giving the lower density. The strict numerical comparison follows from the first three binomial terms of $(1+1/999)^{1000}$.

Conversely, sufficiently late there are at most **606,082,176,218 successive direct returns** (edges, not terms). Put $Q=606082176221$ and take all cofactors greater than $Q$. A run of $h$ edges satisfies $p_j+21=(11/10)^j(p_0+21)$. If $h\ge Q-2$ and $11<\ell\le Q$ is prime with $11/10$ of order $\ell-1$, then $\ell\mid p_0+21$: otherwise one of $0\le j\le\ell-2$ gives $p_j+21=21\bmod\ell$. The [backward certificate](certificates/core_runs.py) verifies 105 distinct witnesses by factoring $\ell-1$ by trial division and checking full order; full order proves primality as well. Since $10^h\mid p_0+21$, the entry has form $Mt-21$ with $M=1000\prod\ell$ over the witnesses.

Prepend 27 predecessor cores, excluding 20 only at the first prepend (entry to a **maximal** run). For earliest cofactor $ut+v$ at $b$, the predecessor at $a$ must be $(but+bv-\sigma(a))/s(a)$. Impose integrality by the same linear congruence and substitute into **every** old form. A common divisor of the coefficients of any form is impossible: all slope prime factors are at most $Q$ by construction. Modulo 13 and 17 also reject if every residue kills at least one form. The level widths are

```text
1,2,3,3,5,9,8,9,8,8,5,7,6,5,5,6,7,5,5,2,2,2,2,3,3,1,1,0.
```

No such history survives. Finitely many earlier starts cannot begin an infinite direct run by the denominator argument. This proves the cap $Q-3$; the lower limiting fraction of detours among returns is at least $1/(Q-2)$ since $I$ detours divide the direct edges into at most $I+1$ runs. The history obstruction also works on a **finite** actual path with 27 such preceding cores and non-20 immediate predecessor. At a core-20 run entry the only possible noncoprime cofactor is 5, and $s(100)=117$ ends the run. Otherwise a run of length $h\ge Q-2$ gives $20p_0>10^h$ and increasing cofactors. A preceding cofactor at most $Q$ would put its term below $26Q+1<10^{14}$, and $s(x)<x^2$ would put the entry below $10^{14\cdot2^{27}}<10^h$. Thus the large-prime proviso holds throughout the history without assuming escape.

## A different itinerary: 70 and 110

The [third comment][switches] studies only two specified returns at $70p$. They are $A(p)=(37p+72)/35$ directly and $B(p)=(1961p+9756)/1925$ via $110Q(p)$, $Q(p)=(37p+72)/55$. Multiplicativity at each edge proves the formulas when all used cofactors are primes greater than 11. Both returns increase $p$. Neither constant tail is possible: $A(p)+36=(37/35)(p+36)$ and $B(p)+271=(1961/1925)(p+271)$ have reduced multipliers with denominators greater than one.

* **At most eight consecutive As** in an infinite legal itinerary. Integrality of $Q$ puts a B input at 4 mod 11. Undoing an A via $(35x-72)/37$ gives $4,6,7,2,5,1,10,9,3,0$ mod 11. A ninth preceding A would start at a multiple of 11. Exactly six As **between** Bs are also impossible: the earlier B output $x$ would be 10 mod 11 and its intermediate cofactor $(35x-108)/53$ would vanish mod 11.
* **At most 629 consecutive Bs** in such an itinerary. At the first B, integrality forces $1925\mid p+271$, hence $p\ge1654$. All subsequent return primes are at least this large and all intermediate $Q$ are at least 1114. Starting from all nonzero residues at each of the six primes below, iterate B 630 times, discarding zeros of either $Q$ or $B$. The [switch certificate](certificates/returns_70_110.py) leaves just $-271$ in each field. From these pinned residues every seven-letter word beginning with A forces a zero. The following forbidden prefixes give the complete cover:

  | Prime | Prefix after the Bs | Vanishing cofactor on the last move |
  |---:|---|---|
  | 557 | AB | B output |
  | 79 | AAAA, AAAB | A output, intermediate $Q$ |
  | 911 | AABAB | B output |
  | 263 | AABBA, AABBB | A output, intermediate $Q$ |
  | 269 | AABAAB | B output |
  | 13 | AABAAAA, AABAAAB | A output, intermediate $Q$ |

  Apply this to the **last** 630 Bs before a switch; avoiding all future switches was already excluded. These are bounds on runs in an infinite legal word, not bounds on arbitrary finite prefixes. An actual finite switch, checked by divisor sums, is $70\cdot21246539\to70\cdot22460629\to110\cdot15109879\to70\cdot22880677$.

**Separate bounded computation, no prime guards.** With $1\le p_0\le10^{40}$, even the relaxed integral-only tree has maximum depth 25: 16 words survive at 25, none at 26. At a node parametrize all positive starts by $x+dt$ and their current cofactors by $y+at$, $t\ge0$. For either rule $u\mapsto b(u+c)/e-c$, integrality fixes $t=-(y+c)/a\bmod e$ since $a$ is supported on 37 and 53 and is a unit modulo $e$. Choose the least residue and substitute it plus $e$ times a new nonnegative parameter; prune only if the smallest start exceeds the limit. For B, $p=-271\bmod1925$ also makes $Q$ integral. The comment's even starting cofactor `1010195797798462366948992358610862253354` attains 25 **integral** moves, not 25 prime-cofactor aliquot returns. This excludes only starts up to the stated bound. Neither that computation nor the two run caps decide whether any one starting prime realizes infinitely many legal switches. The [balanced-switching follow-up](BALANCED-70-110.md) proves that every sufficiently long block of such an itinerary would contain two equal-length subblocks whose B counts differ by at least two. The [two-gap obstruction](REPEATED-BLOCKS-70-110.md) also restricts unbalanced patterns: a nested copying procedure with two different permitted gaps can enlarge its block at most 759 times. Neither result bounds the length of an arbitrary itinerary.

**Replay.** From the repository root, `python3 -m unittest discover -s tests -p 'test_issue22*.py' -v` replays the finite certificates, exact arithmetic regressions, and the independent examples. The finite calculations prove the stated finite implications; their uses on infinite orbits require the arguments above. No attempt here gives an infinite orbit for one seed or excludes escape through general core 20.

[issue]: https://github.com/q5m-ai/aliquot/issues/22
[counts]: https://github.com/q5m-ai/aliquot/issues/22#issuecomment-7180716158
[runs]: https://github.com/q5m-ai/aliquot/issues/22#issuecomment-7312020418
[switches]: https://github.com/q5m-ai/aliquot/issues/22#issuecomment-7337998917
