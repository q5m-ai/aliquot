# Can the current supply of 3 and 11 keep 276 growing?

**Update:** [The next export](276-COVERAGE.md) completes the residual at 2169. Its actual successor retains the exact 1782 core. It forces five records after 2170, not permanent renewal. The partial-row argument below concerns the earlier snapshot.

**Unresolved.** With $n_0=276$ and $n_{i+1}=s(n_i)=\sigma(n_i)-n_i$, the [published data][export] in this snapshot go seven steps beyond the [earlier snapshot](ALPOGE-276-RECORDS.md). Every term from index 793 through 2169 is $6\bmod 12$. We can prove membership through **2172** without knowing the next exact value. But two very close replacements for term 2169, keeping all its listed prime powers, behave differently at the crucial supply test. Neither is a term we have identified on 276.

There is also a limitation on **any** attempt to prove permanent growth by tracking a fixed list of prime divisors. Even if the precision can increase without limit and the rule can check residues at arbitrary additional primes not dividing the current number, such congruence classes cannot give a nonempty forward-invariant set on which every step grows. The proof below changes representatives; it does **not** force a drop on 276.

## The proposed induction on the actual orbit

Every multiple $n>6$ of 6 increases: $n/2+n/3+n/6=n$, and 1 is another proper divisor. For $n\equiv6\pmod{12}$, writing $n=2m$ gives $s(n)=3\sigma(m)-2m$. Thus membership continues exactly when $4\mid\sigma(m)$. By the [exit classification](README.md#2-a-growing-class-with-an-exact-exit-criterion), failure means that $m$ is a square, or $m=p^{4j+1}b^2$ with $p\equiv1\pmod4$ prime and $p\nmid b$.

The [two-prime $12rx$ template](TWELVE-SUPPLIER-RENEWAL.md) never occurs in these 2,170 terms. Instead, at 2168 and 2169 the **exact** powers of 2, 3 and 11 have product $1782=2\cdot3^4\cdot11$. Here $\sigma(3^4)=121$ replenishes 11, but $\sigma(1782)=4356$ contains only two factors of 3. For $(v,66)=1$ put

$$U(v)=22\sigma(v)-9v,\qquad s(1782v)=198U(v).$$

Since $U(v)$ is odd and nonzero modulo 11, the exact powers persist **if and only if** $v_3(U(v))=2$. The next cofactor is then $U(v)/9$. Perpetual success would prove escape: the ratio is at least $13/9$. But the test depends on the new divisor sum each time. Even with the residues below, $2159\mapsto3473$ succeeds once and then $U(3473)=48999$ has just one factor of 3.

### What the partial row forces

Write $N=n_{2169}=DC$, where $D$ is 1782 times

```
34494529 * 38999599 * 2251310259670736741 * 1288554508341148732384479410257732667612828279
```

and $C$ is the [specified 134-digit composite][fixture], not an assumed product of two primes. We have $(D,C)=1$. Set $K=\sigma(D)/1782$ and $a=N/1782$. Direct integer arithmetic gives $(K,a)=1$ and

$$n_{2170}=1782v,\qquad v=K\sigma(C)-a\equiv799\pmod{1024},\quad v\equiv8\pmod9,\quad v\equiv3\pmod{11}.$$

All three moduli divide $K$. In particular $v\equiv-1\pmod{24}$. Pairing complementary divisors gives $24\mid\sigma(v)$: $v$ is nonsquare and every unit modulo 24 is its own inverse. Hence

$$n_{2171}=198u,\qquad u=U(v)\equiv1\pmod8,\quad u\equiv6\pmod{11},\quad 3\mid u.$$

The residue 6 is not a square modulo 11. Thus $9u$ is nonsquare, $\sigma(9u)$ is even, and

$$n_{2172}=18w,\qquad w=2\sigma(9u)-11u\equiv1\pmod4.$$

This proves the asserted membership. Since $N$ is a record, **2170 through 2173 are strict records**, whether or not 2173 is still $6\bmod12$. That last membership is equivalent to $4\mid\sigma(9w)$.

* If $u=9t$ with $3\nmid t$, then $w=11(22\sigma(t)-9t)$ and $11\parallel w$. Neither exit shape is possible at $9w$. In particular this works if $27\mid\sigma(v)$.
* If $3\parallel\sigma(v)$, then $3\parallel u$. Write $u=3t$. **If** $t$ is prime then $w=47t+80$. This can itself be a prime $1\bmod4$, causing exit. The formula with $t+1$ in place of $\sigma(t)$ is not available for composite $t$.

These are sufficient cases, not a dichotomy. If $9\parallel\sigma(v)$ there can be cancellation in $U(v)$, and loss of the exact 1782 factorization need not end the run.

### Why not reconstruct the next cofactor from the known suppliers?

For an outside cofactor $rx$ with $(r,x)=1$, the normalized successor is

$$\frac{s(1782rx)}{1782}=\left(\frac{22\sigma(r)}{9r}-1\right)rx+\frac{22\sigma(r)}9 s(x),\qquad (rx,66)=1.$$

For a prime partner $x$, the last $s(x)$ is 1. The slope is divisible by 3 in $\mathbb Z_3$ exactly when $22\sigma(r)\equiv9r\pmod{27}$. Since $3\nmid r$, this requires **exactly two** factors of 3 in $\sigma(r)$. At 2169 the four displayed outside primes supply respectively $0,0,3,1$ factors of 3 via $p+1$. No subproduct supplies exactly two. For the whole known outside part the slope is a 3-adic unit, and the residual $C$ is composite. Both the contraction and the constant term used in the $12rx$ recovery are missing here.

## Testing the induction with the entire known factor $D$

Take $J=2^8 3^4\cdot11\cdot K$ (85 digits), $B=100000000001772287$, and $C'=C+hJ$. In each row $C'=Bq$ with $B,q$ distinct primes, $(C',D)=1$, and $0<(C'-C)/C<10^{-22}$. The symbols $C',v',w'$ denote **comparison values**, not iterates of 276.

| $h$ | $v'=s(DC')/1782$ | $U(v')\bmod27$ | Outcome |
|---:|---:|---:|---|
| 466155795116092259628617443 | $97P$ | 12 | loses one 3, then loses 11 and leaves the phase |
| 466211663216093249771690890 | $107P$ | 9 | retains the exact powers; the following step still has $11\parallel w'$ |

Here $P$ is a different prime in each row. To construct the comparisons use

$$v'=\big(K(B+1)-(D/1782)B\big)q+K(B+1).$$

Fixing $r=97$ or 107 and requiring $r\mid v'$ and $Bq\equiv C\pmod J$ gives linear congruences in $q$. Then $P=v'/r$ and, for the first row, $t=U(v')/3$ and $47t+80$ are linear in the progression parameter. The table gives the witnesses, so there is no assumption about simultaneous primes. Since $2^8 3^4\cdot11\mid B+1$, both comparisons even give $v'\equiv-a\pmod J$. For the **actual** $v$ we assert this only modulo $K$.

In the first row $t$ and $w'=47t+80$ are prime, $w'\equiv5\pmod8$, and the path is

$$DC'\to1782\cdot97P\to594t\to18w'\to21w'+39\equiv0\pmod{12}.$$

The last step is still an increase. These computations disprove an induction based just on the listed factors, the matching residue of $C$ and the displayed relative window. They do not address what the **exact** $C$ or its history might force.

## Why increasing the precision at fixed primes cannot close the proof

**Claim.** Let $A$ be a nonempty set of positive integers with $s(A)\subseteq A$. Suppose that for each $n\in A$ there is a modulus $M(n)$ such that all sufficiently large positive integers congruent to $n$ modulo $M(n)$ are in $A$. The modulus and cutoff need not be bounded or uniform.

1. If the prime factors of $\gcd(n,M(n))$ always belong to a fixed finite set $S$, **some member of $A$ decreases**. This permits arbitrary extra tests at primes not dividing $n$.
2. If even the primes of $M(n)$ must all belong to $S$, **no such $A$ exists**, even allowing decreases.

This adapts the exponent changes in [Omar Ismail's argument, §§3–4](AUTOMATIC-ORBIT-VALUES.md#4-reaching-a-class-where-a-fixed-fractional-decrease-is-frequent). Here we use whole tails of residue classes instead of automata or density estimates. In particular the allowed precision can depend on the individual member of $A$.

**Transfer.** Include 2 in $S$. For $n\in A$ let $d$ be its full part supported on $S$ and $n=du$. For any $H$ supported on $S$ and any integer $T$, there is a $y\in A$ with

$$y\equiv\sigma(d)(u+1)T-du\pmod H.$$

Indeed $u$ is coprime to $\operatorname{lcm}(H,M(n))$ by hypothesis. Modulo that lcm, take distinct primes $r\equiv1$ and $q\equiv u$ outside $S$ by Dirichlet's theorem. Choose $e\ge1$ with $e+1\equiv T\pmod H$. Taking $q$ sufficiently large puts $dr^eq$ in $A$, and its actual successor gives the congruence. **Each transfer can use a different representative.** We get membership in $A$, not reachability from $n$.

**Changing the exponents.** Choose an even $L$ above the initial exponents and divisible by $p(p-1)$ for every $p\in S$. Use $H=\prod_{p\in S}p^{L+3}$. For a current $p^b\parallel d$, $b>0$, put $f=v_p(\sigma(d))$. We can raise $b<L$ to $L$ if $f\le b$ at odd $p$, or $f<b$ at 2. First arrange $p\nmid u+1$ at an odd target, or $u\equiv1\pmod4$ at 2. If necessary transfer with $T=0$; this preserves the exponents and negates the unit at the required precision. Now solve

$$\sigma(d)(u+1)T\equiv du+p^L\pmod{p^{L+1}}.$$

The coefficient has valuation at most $b$, so a solution exists. Set $T\equiv0$ at the full powers of all other primes of $H$ by CRT. The new member has exactly the requested exponents. Its membership modulus can be entirely different.

Each raised power satisfies $\sigma(p^L)\equiv1\pmod\ell$ for every $\ell\in S$, by the geometric sum and Fermat's theorem. Let $d_0$ be the product of the powers not yet raised. If it is a nontrivial power of 2, then 2 is eligible. If it has an odd factor and no prime is eligible, $d_0\prod_{p\mid d_0,\ p>2}p$ divides $\sigma(d_0)$, impossible since

$$\frac{\sigma(d_0)}{d_0}<\prod_{p\mid d_0}\frac p{p-1}\le\prod_{p\mid d_0,\ p>2}p.$$

The denominator of one odd factor absorbs the possible 2. Thus we can raise every power. Now remove the odd primes one at a time: $f=0$, so after the same sign adjustment take $T\equiv1\pmod p$ and zero at the other powers. The new $S$-part ends at 1 or $2^L$ according to the starting parity.

**Conclusion.** For the resulting $n=du$, arbitrarily large primes $q\equiv u\pmod{M(n)}$ give $dq\in A$. If $d=1$, the prime leads to $1\to0$, contradicting positive closure. If $d=2^L$, then $s(dq)-dq=2d-1-q<0$ for large $q$. This proves part 1.

For part 2, in the even case $\sigma(d)$ is a unit modulo $H$. Transfer with $T\equiv d/\sigma(d)\pmod H$ to get $y\equiv d\pmod H$. Consequently $y/d$ is $1\bmod8$ and $1\bmod p$ for each odd $p\in S$. It has square roots to arbitrary precision at all these primes, by the unit-square criterion at 2 and lifting the root 1 at odd primes. This works for the **subsequently chosen** $M(y)$. CRT gives arbitrarily large $dz^2\equiv y\pmod{M(y)}$ in $A$. Its successor is odd, since $L$ is even and a square has odd divisor sum. Starting the argument with this odd member gives the prime contradiction. This square step would not be justified at unrestricted extra primes.

**What is missing for 276.** In particular, no such congruence induction using only fixed primes as divisors can keep 276 inside $6\bmod12$ above 6. An argument using unbounded new divisors, exact factorization shapes or orbit history is not excluded. We have not proved $4\mid\sigma(9w)$ for the actual $w$, much less a rule guaranteeing every later renewal or an eventual return after failure. Nor would an exit itself prove boundedness.

## Reproduction

[Offline tests](../tests/test_276_suppliers.py) check the arithmetic, including divisor enumeration from the supplied large labels. Primality of those labels is a **separate** computation. The optional [audit][fixture] uses [FLINT 3.6.0's proof path][flint] via `is_prime`, not `is_probable_prime`. Without an argument it checks just the listed factors of $D$ and comparison primes. With the export it also checks all 2,169 transitions, products and 7,163 distinct listed prime bases, evenness, distinctness, the growing run and the normalized `index value\n` prefix hash. It does not depend on future additions to the factor list at 2169.

```sh
python3 -m unittest discover -s tests -p 'test_276_suppliers.py' -v
curl -fsSL 'https://factordb.com/elf.php?type=1&aq=276' -o /tmp/276.elf
uv run --isolated --no-project --with python-flint==0.9.0 python -m research.certificates.suppliers_276 /tmp/276.elf
```

The downloaded [export][export] had SHA-256 `833d76d5efc121ed2fac951db208251d7d65b2dd9b5f3ac349d26dc0096bcb79`; the [table][table] gave $C$ separately. The export can change. These are finite computations, not formal verification of the argument or evidence of divergence.

[fixture]: certificates/suppliers_276.py
[export]: https://factordb.com/elf.php?type=1&aq=276
[table]: https://factordb.com/sequences.php?se=1&aq=276&action=last20&fr=0&to=100
[flint]: https://github.com/flintlib/flint/blob/v3.6.0/src/fmpz/is_prime.c#L276-L330
