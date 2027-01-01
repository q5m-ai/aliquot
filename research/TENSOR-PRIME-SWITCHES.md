# Can an orbit switch freely between repeated prime losses?

**No, conditional on the number-field spectrum below.** There is a restriction even on the prime-only blocks where [the truncated height bound](VOJTA-LOSS-FREQUENCY.md#a-finite-check-and-what-the-inequality-cannot-see) is automatic. It compares **two** stretches on the **same path**. The prime partners can be arbitrarily large and need not repeat. What matters is repetition of the smaller factors.

Consider consecutive passages

$$36q\longrightarrow 2p\longrightarrow 4rt\longrightarrow 36q',\qquad r\ge13,\quad r\equiv1\pmod3.\tag{1}$$

Here $q,p,t,q',r$ are primes, $q,q'>3$, $p,t$ odd, $t\ne r$. A letter is the choice of $r$; the final $q'$ becomes the next $q$. Every passage has one isolated double miss of 3. We can even require $p\equiv73\pmod{84}$ throughout: each such loss costs one unit while **preserving** the [modulo-7 level](SEVEN-FREQUENCY.md#1-counting-the-exceptions).

**One wrong letter in a long alternation has a cost.** If the sequence of passages is $(rs)^h(sr)^h$ for distinct letters $r,s$, then for all sufficiently large $h$,

$$\boxed{\max(r,s)>\exp(h^{1/1000}).}\tag{2}$$

The two halves have **identical slopes**, but the phase changes at the middle $ss$. The threshold is uniform, not chosen after seeing the primes or the starting value. The same bound holds for $r^h s^h$. More generally, two long repetitions with a short intervening word must continue the *same periodic sequence*, under a coprimality condition on letter counts.

**Conversely, assuming Dickson's prime-tuples conjecture**, any finite word on two letters is possible, reusing exactly the same prime for every occurrence of each letter and keeping every $p$ in class 73. Every passage can shrink the value by a ratio arbitrarily close to $55/96$. The primes and starting value depend on the word. We prove the required local admissibility without Dickson.

The first result does **not** assume Dickson, and the second does **not** assume the spectral theorem. Neither bounds the rate of isolated losses with arbitrary changing factors, proves escape, or determines a new term of 276.

## 1. The obstruction at a switch

At a source $n=dz$ with $d>1$, $z$ a prime and $z\nmid d$, multiplicativity gives the actual step

$$F_d(n)=\frac{s(d)}d n+\sigma(d),\qquad s(d)=\sigma(d)-d.$$

For a word $W$ of such cores let $F_W$ be the composition in time order. Use the integral matrices and cost

$$M_d=\begin{pmatrix}s(d)&d\sigma(d)\\0&d\end{pmatrix},\quad
M_W=\begin{pmatrix}a&b\\0&c\end{pmatrix},\quad
C(W)=\sum_{d\text{ in }W}\log\|M_d\|_\infty,$$

where later matrices multiply on the left and the norm is maximum row sum. The empty word costs zero. All entries are at most $\exp C(W)$. Write $A_W=a/c$ for the slope and $u_W=b/(c-a)$ for the rational fixed point when $A_W\ne1$. The point need not be an aliquot value.

**Switch theorem.** Assume the spectrum in §2. Suppose the *sources* of a genuine orbit segment have core word $U^h B V^h$, with $B$ any intervening word, possibly empty. Let $A_U,A_V$ be positive rationals that are not $k$-th powers in $\mathbb Q$ for any $k\ge2$. They can be equal. Uniformly for $C(U),C(V)\le (9/2)h^{1/1000}$ and sufficiently large $h$,

$$\boxed{F_B(u_U)=u_V\qquad\text{or}\qquad C(B)>h/100.}\tag{3}$$

In particular a slope below one followed by a slope above one **always** costs $>h/100$ in between: a positive fixed point cannot go to a negative one. For several disjoint stretches of at least $h$ copies, use the last $h$ copies on the left and first $h$ on the right of each gap. Every incompatible gap costs separately. Thus the number of such gaps is at most $100/h$ times the total cost outside the stretches. This uses no bound on the height of the orbit and no assumption that it escapes.

**Proof.** Put $x=h/2$. By §2 there are primes $\ell\le x$ at which **both** slopes have order $\ell-1$, with sum of $\log\ell$ at least $x/25$. Discard primes dividing any of $abc(c-a)$ in either end matrix; the loss is $O(h^{1/1000})$. In particular the initial core of each word is a unit, since it divides $c$.

At starts of successive copies of $U$, the values are

$$n_j=u_U+A_U^j(n_0-u_U),\qquad 0\le j<h.$$

If $n_0\not\equiv u_U\pmod\ell$, these visit **every** residue except $u_U$ twice or more, since $2(\ell-1)\le h$. In particular they visit zero twice. The fixed initial core times a prime must then equal that core times $\ell$ both times. Two equal checkpoints under a positive affine slope different from one force exact constancy, a contradiction. This two-lap argument removes even a lower cutoff on the partners. Thus the input and output of the entire stretch are $u_U$ modulo $\ell$. The same holds for $V$.

Write $u_U=m/n$, $u_V=m'/n'$ with the displayed unreduced numerators and signed denominators, and $M_B=\left(\begin{smallmatrix}a'&b'\\0&c'\end{smallmatrix}\right)$. The product of all retained primes divides

$$J=(a'm+b'n)n'-c'nm'.$$

Indeed the bridge has the integer identity $c' y=a' z+b'$ from its input $z$ to its output $y$. **Do not** discard primes dividing its coefficients or invert $c'$ in a residue field. If $J\ne0$ then

$$h/50-O(h^{1/1000})\le\log|J|\le C(B)+C(U)+C(V)+\log 3,$$

since the discarded weight is at most $4(C(U)+C(V))$. Thus $C(B)\ge h/50-45h^{1/1000}-\log3$, giving (3). The alternative $J=0$ is exactly rational transport. This differs from the [single-run test at core 20](CORE-20-RETURNS.md#how-often-and-how-long-can-20-repeat): even a huge initial partner cannot pay for a mismatch of fixed points.

## 2. Where the number-field spectra enter

Use two inputs from OpenAI's *The arithmetic tensor curve*: the trivial-character case of [Paper II, Theorem 1.2][spectrum] identifies the harmonic spectrum on a field cover with the nontrivial Dedekind zeros $1/2+it$; [Paper IV's positive-time trace formula][wave] reads off local returns. We assume these statements, not an independent verification of the manuscripts. [The authors explain][dependency] that they already use Dedekind GRH in constructing the curve; this is not another proof of it.

The key is to **tensor before taking the trace**. Multiplying two counts of primes would count pairs of possibly different primes. The tensor coefficient below tests *both stretches at the same prime*, including when their fields overlap. We use Hooley's division into ranges with slopes allowed to vary. For these permutation coefficients the proof can equivalently be made with classical explicit formulas under **Dedekind GRH**; it needs no stronger Langlands claim. The rational zeta spectrum or Dirichlet GRH alone does not give the field input used here.

**Joint estimate.** Write $H(a)$ for the maximum of the numerator and denominator in lowest terms. Let $a,b>0$ be rational nonpowers as in (3), with $\log H(a),\log H(b)\le 5x^\theta$, $\theta=1/1000$. For sufficiently large $x$,

$$\sum_{\substack{\ell\le x\ \mathrm{prime}\\ \operatorname{ord}_\ell(a)=\operatorname{ord}_\ell(b)=\ell-1}}\log\ell\ \ge\ x/25.\tag{4}$$

Orders require units. Below ignore 2 and primes supporting either rational; their total weight is $O(1+x^\theta)$.

**One joint coefficient.** For a finite Galois extension $L/\mathbb Q$ of degree $n$, let $P_L$ be its regular permutation representation divided by $n$, pulled back along the Galois projection. Work with rational linear combinations, not necessarily honest representations. At an unramified prime its Frobenius trace is the indicator of complete splitting. Its invariant dimension is $1/n$, and $P_L\otimes P_M=P_{LM}$: the diagonal action on the product of the two sheet sets is a union of free orbits of the compositum group. Write $E_d=\mathbb Q(\sqrt d)$ and $K_{q,d}=\mathbb Q(\zeta_q,d^{1/q})$. Use the signed tensor

$$\mathcal T=(1-P_{E_a})\otimes(1-P_{E_b})\otimes
\left(1-\sum_{d=a,b}\ \sum_{3\le q\le y,\ q\ \mathrm{prime}}P_{K_{q,d}}\right),\qquad y=x^{1/2-2\theta}.$$

The outer sum uses both slots even if equal. Away from the supports, 2 and primes $\le y$, its trace is a **lower** bound for the indicator that both bases are nonsquares and neither index has an odd prime divisor through $y$. If several tests fail the trace may be negative. Indeed $q\mid (\ell-1)/\operatorname{ord}_\ell(d)$ exactly when $\ell\equiv1\pmod q$ and $d$ is a $q$-th power there, precisely splitting in $K_{q,d}$.

**Reading the trace uniformly.** Take a fixed smooth $0\le w\le1$ compactly supported in $(0,1)$ with $I=\int w\ge0.99$. Test the centered wave on positive times with $f(u)=e^{u/2}w(e^u/x)$, for $x$ large. For each $P_L$ in the expansion, write $m_L(t)$ for the multiplicity on the field cover, $D$ for its absolute discriminant. [The time exponents][times] and [induction and local terms][wave] give

$$\sum_{\ell}\log\ell\, w(\ell/x)\operatorname{Tr}_{P_L}(\mathrm{Frob}_\ell)
=\frac{xI}n-\frac1n\sum_t m_L(t)\widehat f(t)
+O(1+\sqrt x\log x+\log x+x^\theta).$$

Here the sum is over primes outside the supports of $a,b$ and above $y$ (the support of $w$ already puts them above $y$). Indeed $e^{u/2}$ cancels the local return factor. The two even degrees contribute $(xI+O(1))/n$, the archimedean terms are $O(1)$ after normalization, and higher returns cost $O(\sqrt x\log x)$ since the normalized local power traces have modulus at most one. For each summand ramification is confined to 2, at most one $q$, and the supports of $a,b$. Their first returns cost $O(\log x+x^\theta)$. The same bound holds for $(\log D)/n$: the local different bound gives $v_p(D)/n\le 1+v_p(n)$ at ramified primes, and $n\le4q(q-1)$ for the composita involving $q$.

For $\widehat f(t)=\int f(u)e^{itu}\,du$ we have $|\widehat f(t)|\ll_w\sqrt x/(1+t^2)$ by translation and integration by parts. To avoid any field-dependent constant in counting frequencies, take $\xi_L(s)=s(s-1)\Lambda_L(s)$ with the discriminant included. Its order-one product paired about $1/2$ gives

$$\sum_t\frac{(3/2)m_L(t)}{9/4+t^2}=\frac{\xi_L'}{\xi_L}(2)\ll \log D+n.$$

The pairing uses the functional equation, including any central zeros; the bound follows from the gamma factors and absolute Euler product at 2. Thus each summand gives $xI/n$ with error

$$O_w\left(\sqrt x\,(\log x+x^\theta)\right).\tag{5}$$

There are $O(y)$ summands, so the total error is $o(x)$. This is why we divide by the field degree **before** summing. Alternatively, without the curve comparison, [Grenié–Molteni, Corollary 1.2][gm] under Dedekind GRH gives the unsmoothed prime-ideal sum

$$\frac{\psi_L(x)}{n}=\frac xn+O\left(\sqrt x\log x\left(\frac{\log D}n+\log x\right)\right).$$

Only complete splitting gives unramified degree-one terms here. After stripping the same higher powers, ramification and primes through $y$ (cost $O(y\log x)$ per field for the last), one gets the same joint estimate with $I=1$: the total error is $O(x^{0.998}\log^2 x+x^{0.999}\log x)=o(x)$.

**How much survives?** The first two factors impose two negative quadratic signs, excluding index divisible by 2. Their tensor has invariant dimension $\delta=1/4$ for independent square classes and $1/2$ for identical classes, by the compositum rule. The main weight is this dimension times $xI$ before the subtractions.

The degree of $K_{q,d}$ is $q(q-1)$: some valuation of $d$ is prime to $q$, and stays so in $\mathbb Q(\zeta_q)$ since ramification indices divide $q-1$. The extension by the radical thus has degree $q$. Its odd order means every quadratic subfield lies in the cyclotomic part, which has just one, $\mathbb Q(\sqrt{(-1)^{(q-1)/2}q})$.

Tensoring the two sign factors with $P_{K_{q,d}}$ therefore removes main weight $\delta xI/[q(q-1)]$ per $d$ if the quadratic compositum meets $K_{q,d}$ trivially. Otherwise:

- If the quadratic subfield is the field of $a$ or $b$, the signs are impossible, removing nothing.
- The only remaining case is independent classes and the field of $ab$. This doubles the indicated removal, but occurs for at most **one** $q$, necessarily $q\ge5$ since $ab>0$.

These intersection tests suffice because an elementary abelian 2-quotient of the Kummer group factors through the cyclic cyclotomic quotient. Thus the signed trace leaves weight at least

$$\delta xI\left(1-2\sum_{j\ge3,\ j\ \mathrm{odd}}\frac1{j(j-1)}-\frac2{20}\right)-o(x)>0.07x$$

for sufficiently large $x$, since the sum is $1-\log2$. There is no disjointness assumption between different $q$.

**Remaining indices.** Up to $Y=x^{1/2+\theta}$, a single Brun–Titchmarsh bound on $\ell\equiv1\pmod q$ covers **either** base. By the prime reciprocal estimate, the lost weight for $y<q\le Y$ is at most

$$\frac{2x}{1/2-\theta}\sum_{y<q\le Y,\ q\ \mathrm{prime}}\frac1{q-1}
=\left(\frac{2}{1/2-\theta}\log\frac{1/2+\theta}{1/2-2\theta}+o(1)\right)x<0.025x.$$

For $q>Y$ the order is below $x/Y$. Writing $d=u/v$, all such primes divide the nonzero product of $|u^j-v^j|$ over $1\le j\le x/Y$. Its log is $O((x/Y)^2 x^\theta)=o(x)$ per base. Since $w\le1$ this proves (4). The hypotheses of (3) give the required heights at $x=h/2$ since $(9/2)2^{1/1000}<5$.

## 3. Repeated isolated losses

At (1) we have exactly

$$2p=55q+91,\quad 8rt=55q+97,\quad 36q'=(3r+7)t+7(r+1).$$

The word $W_r=(36,2,4r)$ acts on the $q$ coordinate by

$$T_r(q)=\frac{55(3r+7)q+56r^2+347r+679}{288r},\qquad
Q_r=\frac{56r^2+347r+679}{123r-385}.$$

Its fixed point in orbit coordinates is $36Q_r$. The slope lies strictly between zero and one, and has valuation $-1$ at $r$, so is not a power. The $Q_r$ increase strictly for $r\ge13$: the derivative numerator is $6888r^2-43120r-217112>0$ there. In applying (3) to a word of passages we substitute $W_r,W_s$ for its letters. The factor 36 between the two coordinates cancels in the test for rational transport.

### The rational alternative determines the entire order

Let $U^h B V^h$ now denote words of passages on two distinct primes $r,s$. Assume the counts of the two letters in $U$ are relatively prime, and likewise in $V$ (so a single letter works). Retain the cost bounds in (3). Then for all sufficiently large $h$,

$$\boxed{U^\infty=B V^\infty\qquad\text{or}\qquad C(B)>h/100.}\tag{6}$$

The infinite words here just test equality of periodic patterns. No infinite aliquot realization is assumed.

**Why the counts suffice.** Order the primes $r<s$. Then $s\nmid 3r+7$: the quotient would be a positive even integer below 4, but would have to be $1\bmod3$. For $i,j$ occurrences of $r,s$, the slope has valuations $-j$ at $s$ and $-i+j\nu_r(3s+7)$ at $r$. Their gcd is one, so the slope is not a power.

**Why order matters.** Use $z=(q-Q_r)/(Q_s-Q_r)$ and write $\alpha_r,\alpha_s$ for the slopes. The *inverse* steps are

$$G_r(z)=z/\alpha_r,\qquad G_s(z)=1+(z-1)/\alpha_s.$$

Both inverse slopes have 3-adic valuation exactly two. On rationals integral at 3 the images are therefore $0$ and $1\bmod9$ respectively, even if the original fixed points agree modulo 9. The inverse of any nonempty word has integral translation and slope divisible by 9 in this coordinate, so its fixed point is integral at 3. It is also the forward fixed point.

For a word $D=d_1\cdots d_k$, its inverse is $G_{d_1}\circ\cdots\circ G_{d_k}$. Thus the normalized fixed point of $U$ lies in the image of every finite prefix of $U^\infty$ on rationals integral at 3. The inverse bridge applied to the fixed point of $V$ does the same for $B V^\infty$. If the strings first disagree after $k$ common letters, their points differ with valuation **exactly $2k$**: the next two images differ by a unit and the prefix multiplies the difference by a slope of valuation $2k$. They cannot be equal. This proves (6) from (3).

For (2) use $U=rs$, $V=sr$, and empty $B$. Directly $C(W_r)=\log(3331\cdot7(28r^2+31r+7))=2\log r+O(1)$. If $\log\max(r,s)\le h^{1/1000}$ both words therefore meet the cost cutoff for sufficiently large $h$. Their periodic strings disagree immediately. The same proof works for $U=r,V=s$.

**Spacing on one orbit.** Whenever the strings differ, a bridge of $k$ passages must have

$$k>\frac{h}{100\max(C(W_r),C(W_s))}.$$

For example, suppose $\log\max(r,s)\le h^{1/1000}$. Between consecutive maximal constant runs of lengths at least $h$ (ignoring shorter runs), the strings necessarily differ, even when both long runs use the same letter. Thus if there are $m\ge1$ such long runs, the shorter runs must total at least $(m-1)h/(100\max(C(W_r),C(W_s)))$ passages. This still permits short, irregular switching.

**An actual switch, independent of either conjectural input.** Take $79$ then $127$:

```text
1523218881034404 → 2327139957135986 → 1163569978567996 → 898452768261924
                 → 1372636173733586 → 686318086866796  → 524195704143252
```

To reproduce it, solve backwards as in §4 from final $q'\equiv1\pmod{42}$. The starting $q$ is $732534433+2184465024\cdot19369$. The residues are $36,62,76,36,62,76,36\bmod84$. Both $p$'s are $73\bmod84$, and the value falls by more than 65% in six steps. This is **not** a complete excursion from $6\bmod12$.

For these letters the following are unconditional:

- At 59 the slopes are 39 and 34, both of order 58, but the fixed points in $q$ are 46 and 14. Thus 116 consecutive copies of one letter followed by 116 of the other are impossible.
- Take $U=(79,127)$ and $V=(127,79)$. At 13 both slopes are 2, of order 12. Their fixed points are 7 and 9 respectively, each allowing all three prime partners to stay nonzero forever in its own repeated pattern modulo 13. But **$U^{12} V^{12}$ is impossible**. One lap suffices: $q=13$ cannot occur at the start of either passage since $8r\nmid55\cdot13+97$. Thus at the switch $q$ would have to be both 7 and 9 modulo 13. Inserting a single 79 between the patterns restores the alternating order and removes this particular obstruction.

Neither finite test alone is uniform for changing $r,s$.

## 4. Why switching is a real issue

Fix any finite nonempty word on two letters. We show that one can choose distinct arbitrarily large primes $r,s$ and an arithmetic progression of starting $q$ such that the formal partner forms for the whole word are integral, positive for large parameters, and **admissible**: no prime divides their product for every parameter. Every indicated $p$ is $73\bmod84$. In particular this works for $h$ copies of one letter followed by $h$ of the other. This construction has no small upper bound on $r,s$.

Use the source cores $D_i=36,2,4R$ for each letter $R$ (one of two **reused variables**), ending with an extra $36$ to test the last partner. Write $V_i=\sigma(D_i)$ formally as $91,3,7(R+1)$ and $A_i=V_i-D_i$. The equations are $D_{i+1}z_{i+1}=A_i z_i+V_i$. We adapt the [specialization lemma and progression argument](LOSS-EXCURSIONS.md#preventing-large-fixed-divisors). The fresh-variable proof there does **not** apply to repeated letters.

For $i<j$ define $E_{ij}$ by composing:

$$\left(\prod_{i<l\le j} D_l\right) z_j=\left(\prod_{i\le l<j} A_l\right) z_i+E_{ij},\qquad E_{i,i+1}=V_i,\quad E_{i,j+1}=A_j E_{ij}+V_j\prod_{i<l\le j} D_l.$$

The pairs $(A_i,D_j),(D_j,E_{ij}),(A_i,E_{ij})$ are coprime over $\mathbb Q$ as polynomials. The only possible nonconstant factors from $D_j,A_i$ are $R$ and $3R+7$.

- At **both variables zero**, every $A_l,V_l$ is positive and $D_l\ge0$, so $E_{ij}>0$. This handles $R$, even deep inside a repeated word.
- At **both variables $-7/3$**, a $4R$ step forgets its input and outputs $-28/3$. The next $q=-7/27$ gives $2p=55q+91>0$ and $4Rt=p+3>0$, then the output is $-28/3$ again. Nothing vanishes. Starting at a $4R$ step with $A_i=0$, the composition therefore gives $E_{ij}\ne0$ for every $j>i$. This handles $3R+7$.

By the lemma, enlarge a finite set $S$ containing all primes through the number of forms and through 7 so that we can specialize to distinct primes avoiding simultaneous zeros of all those pairs outside $S$. Prescribe both primes to be $15\bmod16$ and $1\bmod3$. At each $\ell\ge5$ in $S$ take both variables $-1$, except take $+1$ at $17,61,97,127$. The following constant assignments work for **every** word:

| $R$ | $q=q'$ | $p$ | $t$ |
|---|---|---|---|
| $-1$ | $-97/127$ | $3111/127$ | $-873/127$ |
| $+1$ | $-541/131$ | $-8917/131$ | $-2131/131$ |

The exceptions are exactly the primes above 3 dividing a numerator or denominator in the first row. At 7 the first row gives $q=1,p=3$.

Divide each last equation of a passage by 4, giving successive slopes before division by the next core $a_i=55,1,(3R+7)/4$ and denominators $d_{i+1}=2,4R,9$. The divided constants are $91,3,7(R+1)/4$. Every $a_i$ is a unit modulo 42 and coprime to all later denominators by the choices above. Solve backwards from terminal $q\equiv1\pmod{42}$ as in the [progression construction](LOSS-EXCURSIONS.md#one-progression-and-its-primes-at-2-and-3). This gives integral forms of slopes $42\prod_{l<i}a_l\prod_{j>i}d_j$.

Backwards from odd $q'\equiv1\pmod3$, the divided equation $9q'=((3R+7)/4)t+7(R+1)/4$ gives $t$ odd and $1\bmod3$. Then $p=4Rt-3$ is $1\bmod12$ and $55q=2p-91$ gives $q$ odd and $1\bmod3$. Modulo 7 the terminal choice forces the first row throughout. Thus $p\equiv73\pmod{84}$. For all other primes of $S$, the initial slope is a unit and the denominators are units, so one parameter realizes the indicated row. Outside $S$, a zero slope modulo $\ell$ cannot have zero constant: use the composition from an earlier vanishing $A_l$ or to a later vanishing $D_j$, and the corresponding nonvanishing $E$. Each remaining form excludes at most one residue and there are fewer forms than $\ell$. This proves admissibility. Positive $E_{ij}$ after specialization excludes proportional forms.

Dickson would now make all partners simultaneously prime and as large as needed, so the equations really are aliquot steps. Taking the core primes large first, the slopes tend to $55/96$; taking the partners large next makes every ratio approach its slope. One can even concatenate all words up to a prescribed length before choosing the two primes. This is not indefinite switching from one seed.

**Checks and remaining obstruction.** [Offline checks](../tests/test_tensor_prime_switches.py) verify the actual switch, the shared-prime obstruction and the specialization arithmetic, not the analytic theorem or Dickson. We still lack a bound for frequent charges without long exact repeated core words. The spectrum controls splitting of auxiliary primes, not the sequence of cores chosen by the aliquot map. No step identifies the map with partial Frobenius on a shtuka.

[spectrum]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/II/paper.tex#L220-L245
[dependency]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L455-L487
[times]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/IV/paper.tex#L508-L539
[wave]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/IV/paper.tex#L638-L701
[gm]: https://arxiv.org/pdf/1312.4463v4#page=3
