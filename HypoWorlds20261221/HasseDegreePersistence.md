# Extension worlds of a weighted-cycle evolution-algebra pair

This study concerns a pair over the imaginary quadratic field $K=\mathbb Q(\sqrt{-3})$. It does not address the rational-field Hasse counterexample proposed as Conjecture 7 in the 2026 evolution-algebra survey: [Liu's local-global theorem](https://zenodo.org/records/23631176) rules out such a pair over number fields with a real place, including $\mathbb Q$.

Let $K$ be a field, $N=2^{12}-1=4095$, and let $\alpha,\beta\in K^\times$ have classes of exact orders $3$ and $13$ in $K^\times/K^{\times N}$. Define $A=C_{12}(\alpha\beta)$ and $B=C_{12}(\alpha^2\beta)$, where $C_{12}(a)$ is the weighted cycle evolution algebra with $e_i^2=e_{i+1}$ for $i<11$ and $e_{11}^2=a e_0$.

**Persistence theorem.** For every finite field extension $E/K$ of degree $d$ with $\gcd(d,39)=1$, the algebras $A_E$ and $B_E$ are not isomorphic.

**Proof.** If $\alpha=x^N$ in $E$, then $\alpha^d=N_{E/K}(x)^N$ in $K$. Thus the class of $\alpha$ in $K^\times/K^{\times N}$ has order dividing $d$, contradicting its exact order $3$. The same argument with $\beta$ and its order $13$ shows that neither class dies in $E$. Their orders in $E^\times/E^{\times N}$ therefore remain exactly $3$ and $13$.

The weighted-cycle isomorphism criterion says that $A_E\cong B_E$ only if there is a rotation $s\in\{0,\ldots,11\}$ with

$$
[\alpha][\beta]=[\alpha]^{2^{s+1}}[\beta]^{2^s}
\quad\text{in }E^\times/E^{\times N}.
$$

To see the criterion, write an isomorphism as $e_i\mapsto\sum_j c_{ji}f_j$. Products of distinct source basis vectors vanish, while the target squares $f_j^2$ are linearly independent. Hence each row of $(c_{ji})$ has at most one nonzero entry; invertibility makes the matrix monomial. Preservation of the directed cycle makes its permutation a rotation $s$. Writing $e_i\mapsto\lambda_i f_{i+s}$ and equating squares gives $a_i\lambda_{i+1}=b_{i+s}\lambda_i^2$, where $a_i$ and $b_i$ are the source and target edge weights. Eliminating $\lambda_1,\ldots,\lambda_{11}$ gives $\lambda_0^{4095}=a/b^{2^s}$ for $a=\alpha\beta$ and $b=\alpha^2\beta$, yielding the displayed class equality. Conversely, a root $\lambda_0$ of this equation determines all later nonzero $\lambda_i$ recursively, and the last equation then holds, so the class equality is sufficient too.

The two classes have coprime orders, so their components separate. The order-$3$ component requires $2^{s+1}\equiv1\pmod3$, hence $s$ is odd. The order-$13$ component requires $2^s\equiv1\pmod{13}$. Since $2$ has order $12$ modulo $13$, this requires $s\equiv0\pmod{12}$, a contradiction. $\square$

The same argument classifies all extension worlds: over any extension $E/K$, the two classes still have orders dividing $3$ and $13$. If $[\alpha]=1$, rotation $s=0$ works; if $[\beta]=1$, rotation $s=1$ works. If both classes survive, the incompatible congruences above rule out every rotation. Hence

$$
A_E\cong B_E
\quad\Longleftrightarrow\quad
\alpha\in E^{\times4095}\ \text{or}\ \beta\in E^{\times4095}.
$$

For the explicit instance, let $K=\mathbb Q(\omega)$ with $\omega^2+\omega+1=0$, and let $\zeta$ be a primitive thirteenth root of unity. Define $\theta_i=\sum_{j=0}^3\zeta^{2^{i+3j}}$ for $i=0,1,2$ and $\rho=\theta_0+\omega^2\theta_1+\omega\theta_2$. The finite cyclotomic calculation gives $\rho^3=13(-1+3\omega)\in K$: before imposing $1+\zeta+\cdots+\zeta^{12}=0$, the coefficients of $1,\omega,\omega^2$ at $\zeta^0$ are $(24,72,36)$ and at every nonzero power of $\zeta$ are $(46,42,45)$. Subtraction and $\omega^2=-1-\omega$ give $-13+39\omega$. Take $\alpha=\rho^{4095}=[13(-1+3\omega)]^{1365}$ and $\beta=13183^{315}$; the integer $13183$ is prime.

Here $\alpha^3$ and $\beta^{13}$ are $4095$th powers in $K$. At a prime over $13$ where $\omega$ reduces to $3$, the valuation of $\alpha$ is $1365$, not divisible by $4095$, so its class has exact order $3$. Since $13183\equiv1\pmod3$, it splits in $K$; at either prime above it, the valuation of $\beta$ is $315$, not divisible by $4095$, so its class has exact order $13$. Therefore the explicit 12-dimensional pair remains inequivalent over every finite extension of degree coprime to $39$. The cyclotomic calculation and algebraic argument here are informal; there is no new Lean certificate.

**Ramification refinement.** Let $\mathfrak p_{13}$ be the indicated prime of $K$ above $13$, and let $\mathfrak p_{13183}$ be either prime above $13183$. For any finite $E/K$, it suffices that some prime $\mathfrak P_{13}$ above $\mathfrak p_{13}$ has ramification index not divisible by $3$ and some prime $\mathfrak P_{13183}$ above $\mathfrak p_{13183}$ has ramification index not divisible by $13$. Indeed,

$$
v_{\mathfrak P_{13}}(\alpha)=1365e(\mathfrak P_{13}/\mathfrak p_{13}),
\qquad
v_{\mathfrak P_{13183}}(\beta)=315e(\mathfrak P_{13183}/\mathfrak p_{13183}),
$$

and neither valuation is divisible by $4095$ under the respective condition. Thus both power classes survive, and the same rotation contradiction applies. In particular, unramified extensions at these two primes preserve nonisomorphism at any degree.

**Exact splitting-degree spectrum.** If $A_E\cong B_E$ for a finite extension, the classifier and norm argument show that $3\mid[E:K]$ or $13\mid[E:K]$. Both divisibility classes occur. The element $t=13(-1+3\omega)$ has valuation $1$ at $\mathfrak p_{13}$, so $X^3-t$ is Eisenstein there. Its root $\rho$ generates a cubic extension $K(\rho)/K$; $\alpha=\rho^{4095}$ dies there, and rotation $s=0$ gives an isomorphism. Likewise $X^{13}-13183$ is Eisenstein at a prime of $K$ over $13183$ and gives a degree-$13$ extension in which $\beta=(13183^{1/13})^{4095}$ dies; rotation $s=1$ gives an isomorphism.

For any $m\ge1$, either splitting field has a further extension of degree $m$: choose a rational prime $q$ unramified in that number field and adjoin a root of $X^m-q$, which is Eisenstein at any prime above $q$. Base change preserves the isomorphism. Consequently the possible finite extension degrees for $A_E\cong B_E$ are exactly the positive multiples of $3$ or $13$; the least is $3$.

## Crossover with idempotent existence

[Conjecture 1 of Kaygorodov, Martín González and Viruel](https://arxiv.org/html/2610.22248v1#S2.SS3) asks whether every field with a nontrivial finite separable odd-degree extension admits some perfect evolution algebra without a nonzero idempotent. The conjecture is universal over fields; the following calculation gives one explicit positive field instance and does not settle it globally.

For any $a\in E^\times$, write $x=\sum_{i=0}^{11}x_i e_i\in C_{12}(a)$. The equation $x^2=x$ gives $x_{i+1}=x_i^2$ for $0\le i<11$ and $x_0=a x_{11}^2$. If $x_0=0$ then $x=0$. Otherwise $x_i=x_0^{2^i}$ and $x_0^{4095}=a^{-1}$. Therefore $C_{12}(a)$ has a nonzero idempotent over $E$ exactly when $a\in E^{\times4095}$. When such a root exists, the nonzero idempotents form a torsor for $\mu_{4095}(E)$ and their number is exactly $|\mu_{4095}(E)|$.

The classes of $\alpha$ and $\beta$ over any extension have orders dividing the coprime primes $3$ and $13$. Thus $[\alpha\beta]=1$ or $[\alpha^2\beta]=1$ exactly when both classes are trivial. It follows that $A_E$ and $B_E$ gain nonzero idempotents together, precisely when $\alpha,\beta\in E^{\times4095}$. Over $K$ both are perfect and idempotent-free, giving explicit witnesses for the positive $K$ instance of Conjecture 1; the cubic extension $K(\rho)$ supplies the required odd-degree extension.

Over an algebraic closure of $K$, the polynomial $X^{4095}-a^{-1}$ has $4095$ distinct roots, so either algebra has exactly $4096$ idempotents including zero. The missing $K$-idempotents are therefore an arithmetic power-class obstruction, not a loss of geometric idempotent solutions.

If both classes die in a finite $E/K$, the norm argument forces both $3$ and $13$ to divide $[E:K]$, hence $39$ divides the degree. Conversely, the compositum $K(\rho,13183^{1/13})$ kills both classes and has degree $39$: its degree is divisible by the coprime subextension degrees $3$ and $13$ and is at most their product. Further extensions of any degree exist by the Eisenstein construction above. Hence the finite degree spectrum for nonzero idempotents in either algebra is exactly $39\mathbb Z_{>0}$.

The isomorphism and idempotent worlds now cross exactly, and every row has a field witness:

| $[\alpha]$ survives | $[\beta]$ survives | $A_E\cong B_E$ | Nonzero idempotents in $A_E,B_E$ | Witness $E$ |
| --- | --- | --- | --- | --- |
| Yes | Yes | No | Neither | $K$ |
| No | Yes | Yes | Neither | $K(\rho)$, degree $3$ |
| Yes | No | Yes | Neither | $K(13183^{1/13})$, degree $13$ |
| No | No | Yes | Both | $K(\rho,13183^{1/13})$, degree $39$ |

In the degree-$3$ field, $[\beta]$ survives by the norm argument because $13\nmid3$; in the degree-$13$ field, $[\alpha]$ survives because $3\nmid13$. Thus these are actual realizations of the four worlds, not merely satisfying assignments to abstract propositions. In a hypothetical negative world of the universal Conjecture 1, the counterexample field cannot be this $K$ because $A$ and $B$ are explicit idempotent-free perfect algebras. The conjecture's general positive and negative worlds remain undecided by this construction.

For clarity about those global worlds, write $I(F)$ for “some finite-dimensional perfect evolution algebra over $F$ has no nonzero idempotent” and $O(F)$ for “$F$ has a nontrivial finite separable odd-degree extension.” The positive conjecture world is $\forall F,\ O(F)\Rightarrow I(F)$; the negative world contains a field $F$ with $O(F)\land\neg I(F)$. The cycle calculation gives the unconditional sufficient implication

$$
\bigl(\exists n\ge2,\ a\in F^\times:\ a\notin F^{\times(2^n-1)}\bigr)
\quad\Longrightarrow\quad I(F),
$$

using $C_n(a)$, which is perfect because its squared basis is again a basis. Thus a field in the hypothetical negative world would have every element as a $(2^n-1)$st power for every $n\ge2$. This is only a constraint on a possible counterexample field; it does not refute that world. Our $K$ lies in the positive instance because $K(\rho)/K$ is cubic and $\alpha\beta$ is not a $4095$th power.
