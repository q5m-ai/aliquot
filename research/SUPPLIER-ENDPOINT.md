# Can integrality at the endpoint force an infinite aliquot orbit?

**Yes, under the concentration condition below. I have not proved the condition for any initial pair.** This is a reformulation of the [exact renewal problem](EXACT-SUPPLIER-EQUALITY.md), not a disproof of Catalan–Dickson. It puts no growth, recurrence or balance condition on the primes. The finite tests do not even require integrality of the intermediate values.

## One fixed pair, all other data allowed to change

At position $i$ list two primes $r_i\equiv5\pmod{27}$ and $X_i\equiv1\pmod9$. Set $U_i=r_iX_i$ and define

$$F_a(z)=m_a z+\frac{7(a+1)}3,\qquad m_a=\frac{4a+7}{3a}.$$

Both choices $a=r_i,X_i$ give the same value at $U_i$:

$$V_i=F_{r_i}(U_i)=F_{X_i}(U_i)=\frac{4U_i+7(r_i+X_i+1)}3=\frac{s(12U_i)}{12}.$$

This is an odd integer, $5\bmod9$, with $4U_i/3<V_i<2U_i$. Indeed $9\mid(4r_i+7)/3$, $7(r_i+1)/3\equiv5\pmod9$, and $r_i\ge5$, $X_i\ge19$. The two affine maps coincide **only** at $U_i$ since their slopes differ.

**Endpoint test.** Choose a length-$h$ list of such pairs, a real input $z$ and a real target $b$. Starting at $z$, at each position independently choose one of the two maps with probability $1/2$. Apply the maps in time order. Count a success if the **final** value lies in $b+\mathbb Z$. Write $C_h$ for the largest possible success probability over $z,b$ for this list. The maximum exists because there are only $2^h$ words. There is no rounding or reduction modulo one between steps.

**Theorem 1.** Fix just the initial pair $(r_0,X_0)$. The following are equivalent:

1. There is an infinite list starting at this pair with $V_i=U_{i+1}$ for every $i$.
2. For arbitrarily large $h$ there is a length-$h$ list starting at this pair with $C_h>7/8$.

The lists in 2 need not extend one another. All later primes, $z$ and $b$ can change with $h$. There is no size bound on any of them. The probability is over formal evaluations on the **same list**, not over starting seeds. In 1 the orbit from $12U_0$ grows by more than $4/3$ each time. Taking $z=U_0,b=0$ gives $C_h=1$ for all $h$. The issue is the reverse implication.

**Theorem 2.** For one fixed infinite list, $C_h$ has a limit. It is positive if and only if $V_i=U_{i+1}$ for all sufficiently late $i$. Here even an arbitrarily small nonvanishing fraction suffices, but the conclusion need not start at the first pair.

## Why large denominators force real coincidences

Two arithmetic facts about $m_a$ are needed. Let $\mathcal P$ be the union of the two allowed prime classes.

* Every $\ell\in\mathcal P$ dividing $4a+7$ is **smaller** than $a$. For a supplier $a$ use $27\mid4a+7$. For a partner, $4a+7\equiv2\pmod9$, and after removing $\ell$ the odd quotient is $2$ or $4\bmod9$, hence at least 11.
* The reduced denominator of **any** product of $k$ slopes is at least $(209/166)^k$. In particular this allows cancellations between different times.

For the latter, define a completely multiplicative weight on positive rationals by $H(p)=p/2$ at primes in $\mathcal P$ and $H(p)=1$ at all other primes. For integers $n>0$, $1\le H(n)\le n$. At a supplier,

$$H(m_r)\le \frac{2(4r+7)}{27r}\le\frac25.$$

At a partner put $n=4X+7$. If $n$ has a prime factor outside $\mathcal P$, it is at least 11: $n$ is odd, prime to 3 and 7, and $5\in\mathcal P$. Otherwise, counting with multiplicity, the number $k$ of supplier factors has $5^k\equiv2\pmod9$, hence $k\equiv5\pmod6$. So $H(n)\le n/11$ in the first case and $H(n)\le n/32$ in the second. Thus

$$H(m_X)\le\frac{2(4X+7)}{11X}\le\frac{166}{209}.$$

Apply multiplicativity and $H(A/B)\ge1/B$ to the reduced product. This adapts the [denominator weight method](ALPOGE-RETURN-INDICES.md) to either orientation of a pair.

Let $M_m$ denote the corresponding maximum probability of reaching a **single real point** at time $m$, optimizing the starting point too. Both tests are finite even with arbitrary real inputs. For a proposed group of words, subtract one reference map. To give the same fractional part each difference $sz+t$ must be integral. Check constant differences directly. Two nonconstant conditions $sz+t,uz+v\in\mathbb Z$ are compatible exactly if $sv-ut\in s\mathbb Z+u\mathbb Z$. Pairwise compatibility suffices: scale the resulting rational arithmetic progressions to integer progressions and apply the generalized CRT. For example, the list $(5,19),(5,109)$ has $M_2=1/2$ but $C_2=3/4$.

For a fixed prefix of length $m$,

$$C_h\le M_m\qquad\text{for all sufficiently large }h, \tag{1}$$

**uniformly over every continuation of that prefix.** To prove it, fix the last $h-m$ choices. Their composite has rational slope $S$. For the successful prefix words, subtract one reference prefix map from each of the others, obtaining rational affine differences $d_j$. Success requires $S d_j(z)\in\mathbb Z$ for all of them.

If the differences have no common zero, an integer linear combination of them is a fixed nonzero rational $c$: use a nonzero constant difference or eliminate the variable between two incompatible equations. Hence $Sc\in\mathbb Z$. The reduced denominator of $S$ must divide the numerator of $c$, impossible for a sufficiently long suffix. There are only finitely many subsets of the $2^m$ prefixes, so one threshold works for all subsets. Thus each successful subset has a real coincidence point, not necessarily the $z$ used for the endpoint test. Its fraction is at most $M_m$. Averaging over the fixed suffixes proves (1).

## Why the first pair suffices even with unbounded later choices

The obstacle to taking a limit of finite lists is that the second pair alone might go to infinity. Here is the step that prevents that.

**Record-prime test.** If $C_h>7/8$ and $P=\max(r_{i+1},X_{i+1})>\max(r_i,X_i)$ for two adjacent positions of the list, then $P\mid V_i$.

Suppose not. Fix the earlier choices giving the real input $y$ at $i$. For a suffix after $i+1$ of slope $S$ (1 if empty), ask whether **all four** middle choices hit the target. If so, with $d_j=m_{r_j}-m_{X_j}$, comparing the two second choices gives

$$S d_{i+1}\big(F_a(y)-U_{i+1}\big)\in\mathbb Z\qquad (a=r_i,X_i). \tag{2}$$

In particular $y$ is rational. Use $d_j=7(X_j-r_j)/(3r_jX_j)$.

If no chosen suffix prime exceeds $P$, then $v_P(S)\le0$ by the smaller-divisor fact. Also $v_P(d_{i+1})=-1$ and $v_P(d_i)=0$. Thus $F_a(y)\equiv U_{i+1}\equiv0\pmod P$ for both choices, in the rational $P$-adic sense. Subtract to obtain $d_i(y-U_i)\equiv0\pmod P$. Since both slopes at $i$ are $P$-integral, this implies $P\mid V_i$, a contradiction.

Otherwise let $L>P$ be the largest prime chosen in the suffix, selected $k$ times. Now $v_L(S)=-k$, while both $d_i$ and $d_{i+1}$ are $L$-adic units. Repeating the subtraction in (2) modulo $L^k$ gives

$$L^k\mid V_i-U_{i+1}.$$

This difference is nonzero by $P\nmid V_i$, and even. Its half has absolute value below $P^2$ since $V_i<2U_i<2P^2$ and $U_{i+1}<P^2$. There is at most **one** possible prime $L>P$, and it must be selected exactly once. If that prime is offered at $t\ge1$ suffix positions, the probability of selecting it exactly once is $t/2^t\le1/2$. If none is possible, the probability is zero.

So with probability at least $1/2$ over the suffix at most three middle choices succeed. The total success probability is at most $1/2+(1/2)(3/4)=7/8$, proving the test.

**Finish Theorem 1.** Every next prime is at most $V_i$: this follows from the test for a new maximum, and from $V_i>U_i$ otherwise. Inductively there are only finitely many possible prefixes at each fixed depth starting from the chosen pair. From arbitrarily long successful lists extract a subsequence stabilizing at each depth. For every fixed $m$, (1) gives $M_m>7/8$ on the resulting prefix. But once the two maps give different results from a single point, the largest point mass is $1/2$ and cannot increase: each of the two injective maps preserves the maximum separately and we average them. Thus all $m$ steps must be deterministic from some real input, necessarily $U_0$, and each later input must be $U_i$. This proves every required equality.

## Why any positive limiting fraction works on a fixed list

For a fixed infinite list $M_h$ decreases weakly and $C_h\ge M_h$. Together with (1) this proves $\lim C_h=\lim M_h$. If equality holds from $I$ onward, take a real preimage of $U_I$ under any one length-$I$ word. Its continuations alone give $M_h\ge2^{-I}$ for $h\ge I$.

Conversely let $\lim M_h\ge\delta>0$. For each $m$ use an input attaining $M_m$, and let $\mu_i$ be its distribution at step $i\le m$. Each distribution has a point of mass at least $\delta$. With the squared norm taken by summing over the finite support, injectivity gives

$$\|\mu_i\|_2^2-\|\mu_{i+1}\|_2^2=\frac14\|(F_{r_i})_*\mu_i-(F_{X_i})_*\mu_i\|_2^2. \tag{3}$$

Suppose $\mu_i(y)\ge\delta$ at $y\ne U_i$. Put $T=F_{X_i}^{-1}F_{r_i}$. Its slope is positive and different from 1, and its only fixed point is $U_i$. Thus $y,Ty,\ldots,T^Ny$ are distinct, with $N=\lceil2/\delta\rceil+1$. Some point on this list has mass at most $\delta/2$. The norm on the right of (3) before squaring equals $\|T_*\mu_i-\mu_i\|_2$. Summing differences along this chain and using Cauchy–Schwarz gives a decrease in (3) of at least $\delta^2/(16N)$.

If $V_i\ne U_{i+1}$ for $i\le m-2$, either there is already such a point away from $U_i$, or $U_i$ has mass at least $\delta$ and both maps carry it to $V_i\ne U_{i+1}$. Thus a decrease occurs at $i$ or $i+1$. Each decrease is counted at most twice and the initial squared norm is 1. The number of failed equalities through $m-2$ is therefore bounded independently of $m$ **and of the optimizing input**. Only finitely many can fail on the fixed list. This proves Theorem 2.

## Trying to produce the concentration by prime selection

**Even fixing the entire supplier sequence $r_i=5$ is not enough if the initial partner can change.** There are lists of every finite length with $C_h=1$ and every internal equality false. Yet an infinite exact tail with these suppliers is impossible: $5X_{i+1}=9X_i+14$ would give $5(2X_{i+1}+7)=9(2X_i+7)$, requiring every power of 5 to divide one fixed positive integer.

For example take $(5,199),(5,19)$. Both first choices take 995 to 1805. The second choices give 3263 and 2675, both integers, although the prescribed second input was 95. Neither is the actual $s(12\cdot1805)/12=3529$.

For any $h\ge2$ choose primes $X_i>9^h$ working backwards from $i=h-1$ to 0. Require $2X_i+7\equiv0\pmod{3^h}$, which gives $X_i\equiv1\pmod9$. For $i<h-1$ also require $X_i>X_{i+1}$ and

$$X_i\equiv T(X_{i+1})\pmod{5^{h-1-i}\prod_{j=i+1}^{h-1}X_j},\qquad T(x)=\frac{5x-14}{9}.$$

This residue is a unit at 5. At $X_j$ with $j>i$, the intervening congruences give the prescribed residue

$$T^{j-i}(0)=-\frac72\left(1-(5/9)^{j-i}\right)\not\equiv0\pmod{X_j},$$

since $0<9^{j-i}-5^{j-i}<X_j$. CRT and Dirichlet's theorem therefore give arbitrarily large primes at each choice.

Now $V_i-U_{i+1}=9X_i+14-5X_{i+1}$ is divisible by $\prod_{j=i+1}^{h-1}15X_j$: the congruence with $T$ handles the part prime to 3, and twice the error is $9(2X_i+7)-5(2X_{i+1}+7)$. Start at $U_0$. The deviation from the next prescribed input is the previous deviation times the selected slope plus $V_i-U_{i+1}$. Each such additive error is divisible by the denominator of every later partial slope product. All intermediate and final values are therefore integers for every word. Yet $V_i>U_i>U_{i+1}$ at every internal step.

For instance $h=3$ works with $(X_0,X_1,X_2)=(11679004049509,842869,739)$. The same backwards congruence at 5 gives $5^{h-1}\mid 2X_0+7$ by induction. The initial partner cannot stabilize.

**Remaining obstruction.** The record-prime test prevents using the same freedom in the forward direction. Once the first pair is fixed, a new largest prime in a successful list must already divide the preceding prescribed output. The concentration argument forces exact alignment if the tests keep succeeding, but gives no reason they do so for one initial pair. Conversely, on an aligned path (3) loses exactly zero energy. I have no argument proving decay there without first excluding that path. Even universal failure of these tests would exclude only this particular family of potential counterexamples.

[Finite checks](../tests/test_supplier_endpoint.py) test the examples, affine arithmetic and counting, not the infinite conclusions. The proofs are unformalized and for review.
