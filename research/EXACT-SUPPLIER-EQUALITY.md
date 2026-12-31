# Trying to force exact equality on one supplier schedule

**Unresolved.** I tried to turn the [prime approximation](SUPPLIER-PRIME-APPROXIMATION.md) into an orbit, then to construct the factors together instead. There is an incompatibility in the first approach even after removing the two deliberate obstructions. In the second, neither recycling primes at a fixed delay nor switching among finitely many geometric growth patterns with bounded additive errors can work. These exclusions are unconditional. They do **not** exclude unrestricted changing factors.

For primes $r_i\equiv5\pmod{27}$ and $X_i\equiv1\pmod9$, write $U_i=r_iX_i$, $A_i=(4r_i+7)/3$, $B_i=7(r_i+1)/3$. We want, at **every** index of one infinite tail,

$$r_{i+1}X_{i+1}=A_iX_i+B_i. \tag{1}$$

This would give $s(12U_i)=12U_{i+1}>16U_i$ by multiplicativity, hence a counterexample to Catalan–Dickson. If the two factors are written in either order as $p_i,q_i$, the same equality is

$$3p_{i+1}q_{i+1}=4p_iq_i+7(p_i+q_i+1). \tag{2}$$

The last two arguments below need only (2) and **odd positive integers**. That relaxation is for impossibility proofs only: (2) need not compute the divisor sum with composite factors.

## 1. Testing the local approximations at a partner prime

Forget the deliberate exclusion of divisors of the recovered $c_i$. Also **stop** forcing extra factors into $A_iX_i+B_i$. Keep just these two features of the [prime selection argument](SUPPLIER-PRIME-APPROXIMATION.md#the-construction):

* At each prime $\ell$ there is a solution $\xi_{i,\ell}\in\mathbb Z_\ell^\times$ of (1) in place of $X_i$, consisting of units throughout the tail. The chosen $X_i$ agree with it eventually modulo every fixed power of $\ell$.
* The sieve avoids $r_i\equiv-7/4\pmod\ell$ for primes $11\le\ell\le\log(i+3)$.

**No schedule with these features can satisfy (1) on an infinite tail.** For the proof, use the first feature alone. Pick any index $j$ in the exact tail starting at $I$ and use the prime $\ell=X_j$ itself. It never equals a supplier by the residue classes. Put $e_i=X_i-\xi_{i,\ell}$. Then

$$v_\ell(e_j)=0,\qquad e_{i+1}=\frac{A_i}{r_{i+1}}e_i.$$

Thus $\ell\nmid A_i$ for $I\le i<j$, since otherwise $e_j$ could not be a unit. And

$$v_\ell(e_n)=\sum_{i=j}^{n-1}v_\ell(A_i)\quad(n>j).$$

Agreement to every fixed precision forces **infinitely many** future indices with

$$r_i\equiv-7/4\pmod{X_j}. \tag{3}$$

But $X_j\ge19$, so the second feature eventually forbids every such index. This contradiction is independent of prime gaps or the size of the real errors. For example, for the [three genuine sources](TWELVE-SUPPLIER-RENEWAL.md) the first partner 19 divides none of $14121,153,9$, the three successive $A_i$. A supplier 383 would give $A=513=27\cdot19$, increasing the precision by just **one** digit at 19.

This is stronger than observing that a particular sequence was designed to miss. It is also important **not** to infer (3) for arbitrary exact orbits. Eventual agreement of successive terms with the recurrence modulo every integer is different from agreement with a single local solution that was a unit even at index $j$.

## 2. Can a future factor supply the missing equality?

Try $U_i=t_i t_{f(i)}$ for one stream of odd integers, where $i<f(i)\le i+D$ and every sufficiently late index is in the image of $f$. This includes every fixed delay $f(i)=i+d$. Put $d_i=f(i)-i$ and $\lambda=4/3$. The shared factor cancels exactly:

$$\frac{t_{f(f(i))}}{t_i}=\frac{U_{f(i)}}{U_i}>\lambda^{d_i},\qquad c_i=3^{d_i}t_{f(f(i))}-4^{d_i}t_i>0.$$

**The integers $c_i$ cannot stay bounded.** If they did, some two sufficiently late blocks of $4D$ labels $(d_i,c_i)$ would agree. For starts $a<b$ put $\Delta_j=t_{b+j}-t_{a+j}$ for $0\le j<4D$. They are not all zero since $U_b>U_a$. Let $m$ be the smallest 2-adic valuation among the nonzero differences.

For $2D\le j<4D$, take two successive preimages of $a+j$, obtaining $a+k$ with $0\le k<j$. The same lags work in the other block. Subtracting the equal $c$ labels gives

$$3^{d_{a+k}}\Delta_j=4^{d_{a+k}}\Delta_k.$$

So $2^{m+2}\mid\Delta_j$ throughout the second half. Now use (2) **backwards**:

$$t_i=\frac{3t_{i+1}t_{f(i+1)}-7(t_{f(i)}+1)}{4t_{f(i)}+7}.$$

The denominator is odd. All three indices on the right are later and within the matched blocks when descending through their first halves. Hence all differences are divisible by $2^{m+2}$, a contradiction.

If the two factors stay within a bounded ratio, they are both $\asymp\sqrt{U_i}$. Equation (2) gives $U_{i+1}/U_i=\lambda+O(1/\sqrt{U_i})$. Over at most $D$ steps the same error holds around $\lambda^{d_i}$, so $c_i=O(1)$. This rules out bounded-delay recycling with comparable factors, even for aperiodic lags.

**For fixed delay no balance assumption is needed.** Then $t_{i+2d}>\lambda^d t_i$, hence $t_i\gg\lambda^{i/2}$ on all residue classes. The relative corrections to $\lambda$ in (2) are summable, giving $U_i\asymp\lambda^i$ and then $t_i\asymp\lambda^{i/2}$. This is the excluded case.

One handoff really works: the triples $(t_0,t_1,t_2)=(19,5,37)$ and $(1531,383,2053)$ both give an actual step $12t_0t_1\to12t_1t_2$ with $d_0=1$ and $c_0=35$. The contradiction needs a repeated **block**, not just one repeated label.

## 3. Can independently chosen factors follow geometric growth?

Instead of sharing primes, try to choose both near the natural scale $\rho^i$, where $\rho=\sqrt{4/3}$. Even allowing arbitrary switching, including nonperiodic switching, the following is impossible:

**Theorem.** No infinite solution of (2) in odd positive integers has

$$p_i=a_i\rho^i+O(1),\qquad a_i\in S$$

for a fixed finite set $S$ of positive reals. The ordering of the two factors can be chosen separately at each step. Mere comparability or a relative error tending to zero is **not** this hypothesis.

### Extracting the same variables at different times

Write $H_i=p_iq_i/\lambda^i$. Then

$$H_{i+1}=\left(1+\frac7{4p_i}\right)H_i+\frac{7(p_i+1)}{3\lambda^{i+1}}.$$

The two perturbations are $O(\rho^{-i})$, so $H_i$ is bounded by the convergent product and sum, and $H_i=H+O(\rho^{-i})$ for some $H>0$. Thus $q_i=b_i\rho^i+O(1)$ with $b_i=H/a_i$.

Pass to a subsequence of starts $n\to\infty$ on which, for each fixed offset $i\ge0$, the type $t_i=(a_{n+i},b_{n+i},i\bmod 2)$ stabilizes and the two bounded additive errors converge to $z_i,w_i$. This uses diagonal extraction, not a periodicity assumption. Put $\delta_i=\lambda^{\lfloor i/2\rfloor}$. Whenever $t_i=t_j$ and $j>i$, the numbers

$$p_{n+j}-(\delta_j/\delta_i)p_{n+i}$$

converge to $z_j-(\delta_j/\delta_i)z_i$. They lie in a fixed rational grid, so are eventually equal to this limit. The same holds for $q$. For each type $t$ choose one representative offset $k$ and set $(D_t(n),E_t(n))=((p_{n+k},q_{n+k})-(z_k,w_k))/\delta_k$. Then the vector $Y(n)=(D_t(n),E_t(n))_t$ satisfies

$$(p_{n+i},q_{n+i})=(z_i,w_i)+\delta_i(D_{t_i}(n),E_{t_i}(n)) \tag{4}$$

for every fixed $i$ and all sufficiently late $n$ depending on $i$. In particular $Y(n)-Y(m)$ is rational coordinatewise and $Y(n)=\rho^n V+o(1)$, where the pair in $V$ for type $(a,b,\varepsilon)$ is $\rho^\varepsilon(a,b)$. The error is **absolute** because the limiting errors have been subtracted.

### Separating the quadratic and linear equations

For an edge $t=t_i\to v=t_{i+1}$ put $h=\delta_{i+1}/\delta_i$, determined by the parity in $t$. Substitution in (2) gives the polynomial

$$P_i=\delta_i^2 Q_{tv}+\delta_i L_i+C_i,$$

where

$$Q_{tv}=3h^2 D_v E_v-4D_t E_t,$$

$$L_i=3h(w_{i+1}D_v+z_{i+1}E_v)-(4w_i+7)D_t-(4z_i+7)E_t.$$

Here $C_i$ is the constant term. Its size and the coefficients of $L_i$ are bounded uniformly in $i$.

Each $P_i(Y(n))$ eventually vanishes. In fact **one threshold works for all the polynomials**: they belong to a finite-dimensional space of degree-at-most-two polynomials in the type variables. Choose a basis of their span from among them and take the largest threshold for that finite basis. This does not assert a uniform threshold for (4).

For any edge occurring infinitely often, hold such an $n$ fixed, divide by $\delta_i^2$ and let $i\to\infty$ through its occurrences. This gives $Q_{tv}(Y(n))=0$. Hence $\delta_i L_i(Y(n))+C_i=0$ at each such occurrence. Divide by $\rho^n$ and let $n\to\infty$ to get $L_i(V)=0$; then $L_i(Y(n))=o(1)$, so $C_i=0$ and $L_i(Y(n))=0$ exactly.

After discarding finitely occurring edges the finite directed graph contains a cycle. For each edge on a cycle choose two occurrences $i<j$ and set $s=\delta_j/\delta_i$. Replace $L_i$ by $(L_j-sL_i)/(1-s)$. This replaces each of its four offsets by a rational 2-adic unit. For example,

$$\frac{z_j-sz_i}{1-s}=\frac{p_{n+j}-sp_{n+i}}{1-s}$$

for sufficiently late $n$; the integers are odd and $v_2(s)>0$. The same $s$ works at the two output offsets. The resulting homogeneous linear equations and the $Q_{tv}$ vanish on every sufficiently late $Y(n)$.

### Getting a rational direction, even for irrational scales

Discard the initial exceptions and fix $Y_*$ from this sequence. The real span $W$ of the differences $Y(n)-Y_*$ has a rational basis $H_j$ chosen from those differences. It contains $V$ by taking limits after division by $\rho^n$, and then $Y_*$ by taking limits of $\rho^n V-(Y(n)-Y_*)$. The linear equations vanish on $W$.

For each cycle quadratic $Q$ write $B_Q(X,H)=Q(X+H)-Q(X)-Q(H)$. The rational linear system

$$X\in W,\qquad B_Q(X,H_j)=-Q(H_j)\quad\text{for all }Q,j$$

has the real solution $Y_*$ because $Y_*+H_j$ is a sequence point. By rational row reduction it has rational solutions arbitrarily close to $Y_*$. For any solution, $Z=X-Y_*\in W$ satisfies $B_Q(Z,W)=0$. In particular $2Q(Z)=B_Q(Z,Z)=0$ and $B_Q(Z,Y_*)=0$, so $Q(X)=0$. We can therefore take a **positive rational** solution of all the homogeneous equations by choosing $Y_*$ sufficiently late and approximating closely.

### Contradiction at 2

Follow the cycle repeatedly, multiplying both coordinates at each successive vertex by the cumulative product of the edge factors $h$, starting at 1. Write $d,e$ for these scaled coordinates and $d',e'$ for the next pair. On each edge,

$$3d'e'=4de,\qquad 3(Ad'+Be')=(4C+7)d+(4D+7)e,$$

where $A,B,C,D$ are rational 2-adic units. Parity alternates, so a cycle of length $m$ has $m/2$ edges with $h=1$ and $m/2$ with $h=\lambda$. A full traversal multiplies both coordinates by $\lambda^{m/2}$, raising both valuations by $m$.

If the valuations of $d,e$ differ, the right side of the linear equation has the smaller valuation. The sum of the output valuations increases by two, so equal output valuations would both exceed that minimum. The outputs must therefore have different valuations and the same minimum. This persists, contradicting the increase after one traversal.

Otherwise write $d=2^a x,e=2^a y$ with $x,y$ odd rational units. The next pair must be $2^{a+1}x',2^{a+1}y'$ with odd units. After dividing by $2^a$ the left side of the linear equation is divisible by 4, so $x+y\equiv0\pmod4$. Thus $xy\equiv-1\pmod4$. But $3x'y'=xy$ gives $x'y'\equiv1\pmod4$, contradicting the same test at the next vertex. This proves the theorem.

## Where the construction stops

At any exact step the integer $A_iX_i+B_i$ is already fixed. To continue, it must have exactly two prime factors in the required classes. If it does, the different classes force the ordered pair uniquely. A schedule could have a small, irregularly changing supplier and a much larger partner, with neither bounded-delay recycling nor bounded errors around finitely many scales. No argument above proves that this forced factorization continues forever for one seed or fails for every seed. Even excluding (1) entirely would not prove Catalan–Dickson.

[Testing only the endpoint](SUPPLIER-ENDPOINT.md) gives an equivalent condition with no regularity hypotheses. Only the first pair must be fixed across finite tests. The later primes can change with the horizon, as can the real input and the target fractional part.

[Finite checks](../tests/test_twelve_supplier_renewal.py) cover the arithmetic examples and valuation identities, not the infinite arguments. The proofs are for review, not formal verification.
