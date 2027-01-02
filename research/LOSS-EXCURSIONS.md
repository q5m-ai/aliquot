# Does recovering the factor 3 pay for losing it?

**No, even when every loss lasts just two terms.** On a genuine aliquot path, two such losses before the next visit to $6\bmod12$ can leave the return more than 10% below the start. With a particular fourth power, even **one** can cost more than 20%. Neither example is on 276.

Counting where strings of misses **start** gives a lower bound that improves with the number of separate runs. For 276 it excludes reentry into the published prefix through index 2187 under explicit restrictions on the losses. **Conditional on Dickson's prime-tuples conjecture**, the bound is an infimum simultaneously for any finite list of ordinary excursions each containing at least one double miss. That part uses varying seeds. We do not know the long-run balance for 276.

## 1. Charge the start of every run

Write $s(n)=\sigma(n)-n$, $A=\{n:n\equiv6\pmod{12}\}$ and $B=\{n:12\mid n\}$. Take successive visits $x,x'$ to $A$ on an even segment above 6, with at least one term missing 3 in between. This is one **loss excursion**. A **double miss** is an edge with both ends missing 3. A maximal string of $k+1$ terms missing 3 contributes a run of $k$ double misses if $k\ge1$. Put

- $J=$ number of these runs, $h=$ sum of their lengths $k$; ignore singleton terms missing 3 in both counts;
- $g=0$ for an **ordinary** return (penultimate term in $B$), $g=1$ for a **direct** recapture from a term missing 3.

Then

$$\boxed{\frac{x'}{x}>\frac76\left(\frac{55}{36}\right)^{1-g}\left(\frac{55}{48}\right)^J 2^{-h}.} \tag{1}$$

**Proof.** Use the [weight](THREE-COVERAGE.md#the-cost-of-losing-3-is-paid-on-the-way-out) $W(n)=n$ at multiples of 3 and $3n/4$ elsewhere. A covered edge (at least one end divisible by 3) does not decrease it. A double miss retains at least $1/2$, improved to $3/4$ at a source divisible by 4. These follow by summing reciprocal divisors: losing or acquiring 3 requires a multiple of 4 at the source, since $3\mid\sigma(2^a)$ for odd $a$.

The first step is from $A$ to $B$ and gains strictly more than $7/6$: the source must be a multiple of 18, since exact 3-exponent one would supply $4\mid\sigma(x)$ and keep the successor in $A$. The number 18 itself has odd successor. For $g=0$ the last step is from $B$ to $A$, requiring $\sigma(n)\equiv2\pmod4$. An odd exponent of 3 would supply a factor 4, so $36\mid n$, giving at least $55/36$.

Now take the **first** double miss of each run, with source $u$.

- If $2\parallel u$, the edge entering $u$ loses 3 from a $B$-term with divisor sum $2\bmod4$. Again its source is a multiple of 36. Its weight gain is at least $(55/36)(3/4)=55/48$.
- If $4\mid u$, the double miss itself gives a factor $(3/4)/(1/2)=3/2>55/48$ above the baseline.

These gains are on separate edges, distinct also from the initial and terminal gains. This proves (1). We can keep the stronger $3/2$ wherever applicable or use the previous [first-source bound](276-RETURNS.md#5-an-escape-criterion-allowing-consecutive-misses) if that yields more. Returns with no loss strictly increase.

**A parity restriction.** If a run has even positive length $k$, either at least one of its double misses starts at a multiple of 4 or the $B$-term entering the run contains a fourth power of a prime $1\bmod3$. In the first alternative one may replace the run's $55/48$ by at least $3/2$.

Indeed, if all $k$ sources have exact 2-exponent one, their steps negate the residue modulo 3. The last term of the string must be $1\bmod3$ to recapture 3: its 2-exponent is even, and any prime $2\bmod3$ to odd exponent would annihilate the divisor sum modulo 3. Thus for even $k$ the first term is also $1\bmod3$. Write the losing source as $2^{2i}3^{2j}b$, $(b,6)=1$. Then $\sigma(b)\equiv1\pmod3$ and $\nu_2(\sigma(b))=1$. As in the [fourth-power argument](276-RETURNS.md#5-an-escape-criterion-allowing-consecutive-misses), exactly one prime has odd exponent, it is $1\bmod3$, and its exponent is $1\bmod4$. Either that exponent is at least 5, or its factor in the divisor sum is $-1\bmod3$ and another prime $1\bmod3$ has exponent $4\bmod6$. A direct recapture requires the same fourth-power condition at the recapturing source.

## 2. The boundary for isolated double misses

Suppose no three consecutive terms miss 3, so $J=h$. Set

$$K=\frac{385}{216}=\frac76\frac{55}{36},\qquad m=\frac{55}{96},\qquad F=Km=\frac{21175}{20736}>1.$$

One isolated double miss on an ordinary excursion still forces growth. Two need not. Here are **all** the terms of an ordinary excursion, one per line with its residue modulo 12:

```text
247726492438580775450   6
417832017246406242468   0
638354470793120648306   2
319177235396560324156   4
246453308344179491364   0
376525887748052000786   2
188262943874026000396   4
145367589573615013524   0
222089372959689604086   6
```

The final value is less than $9/10$ of the initial one. No prime exponent among the sources exceeds two. To reproduce the construction, start at $450p$, with $p=2066444717+4658881536\cdot118162119$. The next term is $36q$, $12q=253p+403$. Use twice

$$36q\to 2u\to 4\cdot79t\to36q',\qquad 2u=55q+91,\quad 316t=u+3,\quad 5688q'=3355q+94397.$$

The final $36q'$ maps to $55q'+91$. The progression for $p$ comes from inverting twice from $q'\equiv5\pmod{12}$. Only the displayed witness is needed; there is no minimality claim.

For a **direct** recapture one isolated double miss already suffices for a drop:

```text
243824935842 → 284462425188 → 434595371906 → 217297685956 → 194661617394
```

Here the fourth power occurs in $217297685956=4\cdot13^4\cdot1902049$. The residues are $6,0,2,4,6$ and the ratio is below $4/5$. The [offline checks](../tests/test_loss_excursions.py) prove the prime labels by trial or Lucas certificates and sum explicitly enumerated divisors for **every** edge of both examples. They also check the second example by divisor pairs.

### A fixed-seed criterion

Suppose an even tail above 6 visits $A$ infinitely often. Across the first $L$ loss excursions on this tail let $H_L,J_L,G_L$ total the double misses, runs and direct recaptures. Escape follows if there are only finitely many loss excursions, or if

$$\liminf_{L\to\infty}\frac{H_L\log 2-J_L\log(55/48)+G_L\log(55/36)}{L}\le\log K. \tag{2}$$

To see this, a bounded tail would have to cycle. A period with no loss excursion is impossible since its returns strictly increase. Otherwise, multiplying (1) around the period, with the other returns increasing, forces the opposite **strict** inequality for the period average. This proves the boundary case too. A nonrepeating positive integer path leaves every finite interval.

For ordinary returns with isolated double misses the threshold is

$$\liminf_{L\to\infty} H_L/L\le\log K/\log(96/55).$$

For example, **28 double misses per 27 loss excursions** suffice, distributed arbitrarily, since $F^{27}m>1$. By contrast $F^{26}m<1$. The conditional result below permits arbitrarily many consecutive groups of 26 excursions, each group with 27 isolated double misses and net shrinkage. This does not show such a balance can persist forever.

[A modulo-7 frequency bound](SEVEN-FREQUENCY.md) limits exposed double misses between visits and can pay for a second one when it forces recovery through a multiple of 28. The same note identifies a 2-adic cancellation in the decreasing example and a necessary prime-reuse rate for iterating the construction below on a fixed seed.

### What this excludes on 276

Use [the verified prefix and five-record bounds](276-COVERAGE.md): $N=n_{2170}$, $X=n_{2174}\in A$, $X/N>367/100$. Every term before index 2170 is at most the previous record $n_{2169}<7N/10$.

Consider a return from $X$ to indices 793–2170 (all in $A$). Suppose the segment is even, all loss excursions are ordinary and double misses are isolated. Then for $L\ge1$ loss excursions with $h$ total double misses the target divided by $N$ exceeds

$$\frac{367}{100} K^L m^h=\frac{367}{100} F^L m^{h-L}.$$

Since $(367/100)m^2>1$ and $F^{27}m>1$, we need $h\ge L+3+\lfloor L/27\rfloor$. With just four double misses they must be in **one** excursion, and the target can only be $N$, since $(367/100)K m^4>7/10$. A direct recapture would change this accounting: even then three isolated double misses leave the target above $7N/10$ by $(367/100)(7/6)m^3>7/10$.

Each isolated double miss needs three distinct edges (loss, miss, recapture), plus the initial and final edges for each ordinary excursion. This costs at least $3h+2L$ steps. Thus under the ordinary, isolated, all-even restrictions, **no return to the published prefix through 2170 is possible before index 2188**, and none to indices through 2169 before 2191. Targets before 793 are covered by the [stronger early-target bound](276-RETURNS.md#5-an-escape-criterion-allowing-consecutive-misses) even on incomplete excursions. We have not excluded odd terms, direct recaptures or longer runs on 276.

## 3. Can the bound be improved by grouping more returns?

**Conditional sharpness.** Prescribe any finite nonempty list of ordinary excursions, specifying for each a nonempty list of positive run lengths $k$. Optionally make the last excursion direct instead. Assuming Dickson's prime-tuples conjecture, there are arbitrarily large starts realizing the whole list consecutively, with each ratio simultaneously as close as desired to (1) from above. If all lengths are odd and all returns ordinary, all sources can be cube-free. In particular, repeating the pattern $(1,1)$ allows any finite number of consecutive returns each below $3/5$ of its predecessor, since $Km^2<3/5$.

The construction uses the following form of Dickson: finitely many integer linear polynomials of positive slope with no prime dividing their product for every input are simultaneously prime at arbitrarily large positive integers. We prove the local condition, **not** this conjecture. The main issue is to avoid a prime forced into a later partner by an earlier slope, even when the prime is much larger than the list length.

### The sources and the formal steps

Write each source as $D_i z_i$, with a fixed core $D_i$ and one variable prime partner $z_i$. At each occurrence choose fresh, distinct large primes for the lower-case letters in the cores. Put $S_e(b)=1+b+\cdots+b^e$. Use the following table, with $V_i=\sigma(D_i)$:

| Source | $D_i$ | $V_i$ | Restriction on core primes |
|---|---:|---:|---|
| Initial $A$ of each excursion | $18a^2$ | $39 S_2(a)$ | $a\equiv-1\pmod3$ |
| $B$ losing 3 before a run of length $k$ | $36b^e$ | $91 S_e(b)$ | odd $k$: $e=2$, $b\equiv-1\pmod3$; even $k$: $e=4$, $b\equiv1\pmod3$ |
| Each double miss | $2$ | $3$ | $k$ copies |
| Recapture into $B$ | $4R$, $R=\prod_{j=1}^7 r_j$ | $7\prod_{j=1}^7(r_j+1)$ | all $r_j\equiv1\pmod3$ |
| Last $B$ before an ordinary return | $36c^2$ | $91 S_2(c)$ | $c\equiv-1\pmod3$ |
| Optional final direct recapture | $4r^4$ | $7 S_4(r)$ | $r\equiv1\pmod3$ |

For each run take the losing $B$, the $k$ copies of 2 and the recapture. The next term is the next losing $B$ or the last $B$ before returning to $A$. Only at the very end may the direct recapture replace both the ordinary recapture and the last $B$. A shared $A$ is the start of the next excursion, not an extra edge.

Number the sources $0,\ldots,M$. With $A_i=V_i-D_i$ (a coefficient, not the set $A$), the equations are

$$D_{i+1}z_{i+1}=A_i z_i+V_i\quad(i<M),\qquad y=A_M z_M+V_M. \tag{3}$$

These are actual aliquot steps whenever the partners are primes larger than every core prime. As first the core primes and then the partners are taken sufficiently large, the individual multipliers approach $7/6,55/36,1/2,3/4,55/36,3/4$ in table order. Each run contributes $(55/36)2^{-k}(3/4)$. This gives (1) in the limit. It remains to construct the partners on **one** progression.

### Preventing large fixed divisors

We use an elementary specialization lemma. For finitely many pairs of nonzero integer polynomials in several variables, each pair coprime over $\mathbb Q$ as polynomials, there is a finite set $S$ of primes that may be enlarged arbitrarily. At each prime in $S$, prescribe any unit residues of the variables modulo a fixed positive power of that prime. We can choose arbitrarily large distinct prime values in these residues so that **outside** $S$ no pair has both values divisible by the same prime. We can additionally keep finitely many nonzero polynomials nonzero.

**Proof.** Induct on the number of variables; for constants include the offending primes in $S$. In the last variable $t$, Bézout over the field of rational functions in the other variables gives, after clearing denominators, a nonzero polynomial in the other variables in the ideal of each pair. Require all these polynomials to stay nonzero. For each pair the collection of all its coefficients in $t$ has no common nonconstant factor. Take one nonzero coefficient and an integer combination of coefficients coprime to it: avoid the finitely many proper linear subspaces for its irreducible factors. Apply induction to those pairs, keeping also one nonzero coefficient of every additional nonvanishing constraint nonzero. Include in $S$ all primes up to one plus the sum over pairs of the larger $t$-degrees. After specialization only primes dividing the nonzero Bézout values can cause trouble. Outside $S$, at least one polynomial of each pair is nonzero modulo each such prime. The degree bound leaves a nonzero residue of $t$ avoiding simultaneous zeros. Combine these last residues with the prescribed prime-power classes in $S$ by the Chinese remainder theorem. The combined class is a unit; apply Dirichlet's theorem on primes in progressions, avoiding also finitely many integer roots and earlier prime choices. This proves the lemma. The [two-letter loss construction](TENSOR-PRIME-SWITCHES.md#4-why-switching-is-a-real-issue) uses the prime-power version at 2.

For $i<j$ define the integer polynomial $E_{ij}$ by composing (3):

$$\left(\prod_{i<l\le j}D_l\right) z_j=\left(\prod_{i\le l<j} A_l\right)z_i+E_{ij},\qquad
E_{i,i+1}=V_i,\quad E_{i,j+1}=A_j E_{ij}+V_j\prod_{i<l\le j}D_l.$$

Apply the lemma to all three pairs

$$(A_i,D_j),\qquad (D_j,E_{ij}),\qquad (A_i,E_{ij}). \tag{4}$$

The first two are coprime by disjoint variables and nonvanishing. For the third, reduce modulo any irreducible factor of $A_i$. The first constant $V_i$ becomes $D_i\ne0$, since $V_i$ is coprime as a polynomial to the monomial $D_i$. If there is a variable core strictly between $i$ and $j$, take the last such core $D_l$. In one of its fresh variables of degree $d$ the term $V_l\prod_{i<u\le l}D_u$ has degree $2d$, whereas $A_l E_{il}$ has degree at most $d$. The leading coefficient remains nonzero after reduction. Subsequent constant cores 2 merely add terms of degree at most $d$, since their $A$-coefficient is 1.

If all intervening cores are 2 and there is at least one, the only nonconstant possible $A_i$ is $91 S_e(b)-36b^e$ at the losing $B$. This is Eisenstein at 7. Modulo it, $E_{ij}$ becomes $36b^e+6(2^{j-i-1}-1)$, not a multiple since it lacks the intermediate powers. This proves (4).

### One progression and its primes at 2 and 3

Include in $S$ all primes through $M+1$ as well as 2 and 3. Use odd core primes in the mod-3 classes in the table. Prescribe their remaining residues in $S$ as below, then specialize by the lemma. In each equation (3) with $i<M$ divide all coefficients by $g_i=3$ at an initial $A$, by $g_i=4$ at a recapture into $B$, and by 1 elsewhere. Write $a_i=A_i/g_i$, $v_i=V_i/g_i$, $d_{i+1}=D_{i+1}/g_i$.

Each $a_i$ is a unit modulo 6. In particular at a recapture $V_i/4$ is even and $-1\bmod3$, while $R\equiv1\pmod3$. Also $a_i$ is coprime to every later $d_j$: use (4) outside $S$, and the nonzero core residues inside $S$ away from 2 and 3. Set $z_M\equiv5\pmod{12}$ for an ordinary end, $1\pmod{12}$ for a direct end. If $z_{i+1}$ has a prescribed class modulo $P$, solve

$$a_i z_i\equiv d_{i+1}z_{i+1}-v_i\pmod{d_{i+1}P}.$$

This works backwards to one class for $z_0$ modulo $12\prod_{j=1}^M d_j$. Varying its integer parameter gives integral linear forms for every $z_i$, with positive slopes

$$12\prod_{l<i}a_l\prod_{j>i}d_j. \tag{5}$$

The last successor is $6\bmod12$ in either case. Backwards, a $B$ leading to an $A$ has partner $5\bmod12$ by (3). A recapture into $B$ has odd partner $1\bmod3$ by the divided equation; the recapturing term is $1\bmod3$ in both types. At a core 2, the partner is the next term minus 3, odd and nonzero modulo 3, and the term negates the next residue modulo 3. Thus the losing $B$ has successor $(-1)^k\bmod3$. Its $V_i$ is $1\bmod3$ for odd $k$ and $-1\bmod3$ for even $k$, so the partner is $1\bmod3$ and odd. Finally at the initial $A$, the divided equation gives an odd partner $-1\bmod3$. This checks both primes and all the prescribed visit types.

### Avoiding zero in the partner forms

For a prime outside $S$, a slope (5) divisible by that prime cannot have its form zero there. Indeed, if an earlier $A_l$ vanishes, use the composition from $l$ to $i$ and $E_{li}\ne0$ modulo the prime; if a later $D_j$ vanishes, use the composition from $i$ to $j$ and $E_{ij}\ne0$. The remaining forms each forbid only one residue, fewer in total than the prime.

For every $\ell\ge5$ in $S$ we now give the promised unit choices for the core primes, simultaneously with nonzero partner residues. Work in the field modulo $\ell$. All $D_i$ and the initial slope in (5) are units here, so one consistent path of residues suffices.

1. At every losing $B$ require the successor to be **6 in the field**, so all core-2 partners are 3 and all subsequent terms through the recapturing source are 6 there. Take $b=-1$ except at $5,11,17$, where $b=1$. Then $q=(6-V_i)/(V_i-36b^e)$ is defined and nonzero for both exponents: at $-1$ the numerator and denominator are $-85,55$; at 1 use $V_i=273,455$. Write $Q=b^e q$.
2. At each initial $A$ choose $a$ with $p=(12Q-13S_2(a))/(7a^2+13a+13)$ defined and nonzero. At most four nonzero choices are forbidden (at 13 the numerator is a nonzero constant). At 5 choose $a=1$, giving $18a^2p=4$; at 7 choose $a=2$, giving $18a^2p=6$.
3. At a last $B$ leading to another excursion's $A$ of residue $Y=18a^2p$, choose $c$ so $91S_2(c)-Y$ and $91S_2(c)-36c^2$ are nonzero. Again at most four exclusions; $c=1$ works at 5. This gives a nonzero partner from (3). At a terminal ordinary $B$ use $c=z_M=1$. At 7, **every** $B$ now has residue $-6$: the losing and connecting ones have successor 6 and divisor sum zero, and $36\equiv-6\pmod7$.
4. At a direct end take $r=1$ and the partner $3/2$. At a recapture into $B$ we need eight units (the seven $r_j$ and the partner) of product $3/2$, with $7\prod(1+u)-6$ equal to the desired next $B$ residue. At 7 this is automatic. At other primes we can make $\prod(1+u)$ **arbitrary** as follows.

Take three pairs $(x,1/x)$ and a final pair of product $3/2$ with neither member $-1$. The nonzero contributions of one reciprocal pair form a set $P$ of size $(\ell-1)/2$: the only collisions of $2+x+1/x$ are reciprocal pairs, and $x=-1$ is excluded. Both square classes occur since the expression is $(x+1)^2/x$. Hence $P$ is not a coset of the index-two subgroup. So $|PP|>|P|$: equality would make every $pP$ identical for $p\in P$, and the stabilizer of $P$ would have size at least $|P|$, making $P$ such a coset. Consequently $PP$ intersects every translate of $P^{-1}$ and $PPP$ contains every unit. Taking $x=-1$ gives zero as well. This finishes the local choices.

We have proved admissibility. The forms are pairwise nonproportional: the composition from $i$ to $j$ has strictly positive additive term $E_{ij}$, so the two forms cannot share a root. Dickson would now supply the partners, proving the conditional statement. No conjecture about primes was used for the general inequality, the two specific drops or the exclusions on 276.

**Remaining obstruction.** Even if every string missing 3 ends after two terms and fourth powers never intervene, successive full returns can lose height. The missing estimate is on the *average number of these runs per return on one fixed orbit*, not just how long each lasts. We also cannot force infinitely many visits to $A$ or rule out prolonged odd stretches. No new complete term of 276 or resolution of Catalan–Dickson follows.
