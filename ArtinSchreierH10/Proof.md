# Four Artin–Schreier equations and Hilbert's tenth problem over every positive-characteristic rational function field

**Research note.** This is a written proof proposal. It has not undergone independent review or formal verification and carries no priority claim.

## Theorem

Fix any prime $p$. There is an effective positive-existential interpretation of the polynomial ring $\mathbb F_p[T]$ with named $T$ in $k(t)$ with named $t$, valid simultaneously for **every field** $k$ of characteristic $p$. In particular there is no algorithm deciding the existence of rational function solutions of polynomial equations over $\mathbb F_p[t]$ in any such $k(t)$. The reduction has the same answer over all extensions of the constant field.

The main step uses four Artin–Schreier equations to recognize a pair of linearized polynomials with their coefficient lists reversed. Reversal then converts ordinary products modulo Artin–Schreier differences into polynomial convolution. We only need to recognize the powers $t^{p^N}$ of the named element, which is done by the plane quartic in [Q]. No definition of a valuation ring, no global height predicate and no finiteness conjecture is required. The formulas in this note may depend on $p$.

The recent work [F] studies stronger polynomial-subring definability questions over finite constant fields and deductions for general constant fields. The interpretation below uses a separate representation of the polynomial ring. It does not identify its interpreted elements with the ordinary subring $\mathbb F_p[t]$ inside $k(t)$.

## 1. Artin–Schreier classes

Write $U\equiv V$ if $U-V=Z^p-Z$ for some $Z\in k(t)$. This is a positive-existential condition. In necessary-condition arguments we may pass to $\bar k(t)$. For polynomials over $\bar k$, the class modulo these differences has a unique representative with no constant term and only positive exponents prime to $p$. Indeed replace $c t^{p d}$ by $c^{1/p}t^d$ repeatedly and absorb the constant over $\bar k$. For uniqueness, a rational function with Artin–Schreier difference polynomial has no finite pole. The difference of a nonconstant polynomial has degree divisible by $p$.

For sufficiency over $k$ we will only reduce monomials with coefficients in $\mathbb F_p$ and positive exponents. The corresponding Artin–Schreier witnesses are polynomials over $\mathbb F_p$ by telescoping. No assertion of descent of arbitrary Artin–Schreier solutions is needed.

## 2. Recognizing a list and its reversal

Let $N\ge0$, $Q=p^N$, and $u=t^Q$. For $x,y\in k(t)$ let $\mathcal R(u,x,y)$ be the four conditions
$$
t x^{p^j}\equiv u^{p^j}y,\qquad
t y^{p^j}\equiv u^{p^j}x,\qquad j=1,2 .
\tag{1}
$$
In formulas $u$ is a field element, and $N$ is only used to analyze solutions.

**Reversal lemma.** If (1) holds, there are $a_0,\ldots,a_N\in\mathbb F_p$ and constants $c,d\in k$ such that
$$
x=c+\sum_{i=0}^{N} a_i t^{p^i},\qquad
y=d+\sum_{i=0}^{N} a_i t^{p^{N-i}} .
\tag{2}
$$
Conversely every pair (2) with $c=d=0$ satisfies (1) over $k(t)$.

### Finite poles are impossible

Work over $\bar k$. At a finite point $t=\alpha$ suppose one variable has a pole of maximal order $e>0$ among the pair. By symmetry let it be $x$. Modulo differences we can replace $t x^{p^2}$ by
$$
(t-\alpha)x^{p^2}+\alpha^{1/p^2}x .
$$
The first term has pole order $p^2e-1$, strictly larger than $e$ even for $p=2$. The other term and $u^{p^2}y$ have pole order at most $e$. The resulting difference has pole order prime to $p$, impossible for an Artin–Schreier difference. Hence $x,y$ are polynomials.

### Degree control

Let $D$ be their maximum degree, using zero as a lower bound when both are constant. If $D>0$, apply the $j=2$ condition with a variable of degree $D$ on the left. If $1+p^2 D>p^2 Q+D$, the difference has leading degree prime to $p$, a contradiction. Thus
$$
D\le\frac{p^2Q-1}{p^2-1}<pQ.
\tag{3}
$$

### Comparing both supports

Write $E_x,E_y$ for the sets of **positive** exponents occurring in $x,y$. For $d\in E_y$ write $d=p^a b$ with $p\nmid b$. By (3), $0\le a\le N$. In the reduced representative of $u^{p^j}y$ this term contributes at the exponent
$$
p^{N+j-a}+b .
$$
For fixed $j=1,2$ these exponents are distinct as $d$ varies. Indeed for fixed $a$ they are distinct, and all lie strictly between $p^{N+j-a}$ and $2p^{N+j-a}$ because $d<pQ$. Those intervals are disjoint for distinct $a$. None of the exponents equals one, which is the only possible contribution from the constant term.

On the other side $t x^{p^j}$ is already reduced, with positive-support contributions $1+p^j e$ for $e\in E_x$, and the constant of $x$ can only contribute at one. Equality of representatives therefore gives, for each $j=1,2$, a bijection $E_y\to E_x$ taking
$$
d=p^a b\quad\longmapsto\quad p^{N-a}+\frac{b-1}{p^j}.
\tag{4}
$$
The first bijection is pointwise at least the second, with strict inequality whenever $b>1$. But their sums over the finite set $E_y$ are equal since both have image $E_x$. Hence every $b$ is one. This eliminates all exponents except pure $p$-powers and gives the reversal of supports.

### Coefficient comparison

For the term $b_i t^{p^i}$ of $y$ and its matched term $a_{N-i} t^{p^{N-i}}$ of $x$, both comparisons give
$$
a_{N-i}^{p}=b_i^{1/p^i}=a_{N-i}^{p^2}.
$$
Thus both coefficients lie in $\mathbb F_p$ and are equal. The constant coefficients are in $k$ since the original polynomials are. This proves necessity. For the converse with zero constants the matched monomials reduce identically in both directions over $\mathbb F_p$, proving the lemma.

## 3. The one power predicate needed

We require a positive-existential predicate $\mathcal P(u)$ defining
$$
u=t^{p^N}\quad\text{for some }N\ge0.
$$
Here is a direct consequence of [Q], with the extraction of the value made explicit. For $p=2$ take $a=b=1$ in that note. On its quartic every point has $Z\ne0$ and $Y/Z=t^{2^N}$, and all $N$ occur.

For odd $p$ choose a finite field $E=\mathbb F_{p^r}$ and an $a\in E$ avoiding the finitely many excluded parameters of [Q]. This can be done effectively by enumeration. For $0\le i<r$ use $b=a^{p^i}$, also admissible. Seek a point $[X:Y:Z]$ of the corresponding quartic over
$$
k(t)\otimes_{\mathbb F_p} E
$$
with $Z$ invertible. In the notation $U,V$ of [Q, Section 2], impose also
$$
2uVZ^2=(2X+Y+Z)^2-UY^2-VZ^2.
\tag{5}
$$
Use the disjunction over $i$. All operations in the finite free algebra are a fixed finite system of equations on coordinates over $k(t)$, using an $\mathbb F_p$-basis of $E$ and its multiplication table. One may put $Z=1$. Denominators in $U,V$ are invertible by admissibility.

To check (5), the trivialization in [Q] sends $[w:Y:Z]$ in the coordinates $w=2X+Y+Z$ to $[w:\sqrt U Y:\sqrt V Z]$. Its quotient coordinate on the constant target is precisely the right side of (5) divided by $2VZ^2$. All the maps classified in [Q] send the source quotient parameter $t$ to $t^{p^N}$ because the remaining sign changes act trivially on the quotient. Thus projecting the finite algebra to any field factor after constant extension gives the required necessity. Conversely if $u=t^{p^N}$ choose $i\equiv N\bmod r$ and use the explicit points of [Q, Section 5] over $E(t)$, which have $Z\ne0$. This supplies witnesses over the entire algebra even when it splits. The power predicate is proved.

## 4. Multiplication by reversal

For $P(T)=\sum a_i T^i\in\mathbb F_p[T]$ write
$$
L_P(t)=\sum a_i t^{p^i},\qquad
L_{P,N}^{*}(t)=\sum a_i t^{p^{N-i}}\quad(\deg P\le N).
$$
Use as domain all $x$ such that $\exists u,y\ (\mathcal P(u)\land\mathcal R(u,x,y))$. Decode $x$ by ignoring its constant term, so it represents $P$ when $x=c+L_P$. By the lemma every code has a unique decoded polynomial and every polynomial has the canonical code $L_P$.

For clarity about constants, comparison at exponent one in (1) gives
$$
c^{p^j}=d^{1/p^{N+j}},\qquad j=1,2.
$$
Raising the second equality to $p$ and comparing shows $c^{p^3}=c^p$, hence $c^{p^2}=c$. The same holds for $d$. Thus equality of decoded polynomials on this domain is defined by $(x-x')^{p^2}=x-x'$. Addition uses the same test on $x+y-z$. The decoded zero, one and $T$ have representatives $0,t,t^p$ respectively.

For multiplication we use two bounds. Take $u=t^{p^D}$ and $v=t^{p^N}$ via $\mathcal P$ and require
$$
u v\equiv t u^p .
\tag{6}
$$
The exponent of the reduced monomial on the right is $1+p^{D+1}$. On the left, if $D\ne N$, it is $1+p^{|N-D|}$. If $D=N$, it is two in odd characteristic and one in characteristic two. Therefore (6) is equivalent to $N=2D+1$. Sufficiency holds by telescoping.

Use canonical representatives for the computation. More precisely, for input codes representing $P,R$ and output code representing $B$, quantify replacement codes $x,y,z$ equivalent to them by the equality test above. Require
$$
\mathcal R(u,x,x'),\qquad \mathcal R(u,y,y'),\qquad
\mathcal R(v,y,y^*),\qquad \mathcal R(v,z,z^*),
$$
with all auxiliary variables existential. Finally impose
$$
x y^*\equiv t z^* .
\tag{7}
$$
The first two conditions bound both input degrees by $D$. In the reduced class on the left each product of positive-degree terms at indices $i,j$ contributes its coefficient at exponent
$$
1+p^{N-i-j}
$$
since $N-j>i$. The positive-degree terms on the right at indices $l<N$ contribute at $1+p^{N-l}$. A possible term at $l=N$ contributes at two for odd $p$ and at one for $p=2$. Products involving a constant of $x$ or $y^*$ can contribute only at exponent one or in the constant class.

To avoid loss of the top output coefficient in characteristic two, **also require** $\mathcal R(u,z,z')$. This harmlessly bounds the output degree by $D$ as well, so the index $N$ never occurs on the right. All the positive-index tests just described now concern exponents strictly greater than two. Their equality is exactly the equality of every coefficient of $PR$ and $B$, since $\deg(PR)\le2D<N$. Conversely if $PR=B$, take $D$ at least all three degrees and use the canonical codes with zero constants and their stated reversals. The exponents match and the required congruences hold over $\mathbb F_p(t)$ by telescoping. This proves the multiplication test on the full quotient domain.

## 5. Consequences

All the predicates used are finite positive-existential ring formulas with the single named element $t$. Denef's theorem [D] gives undecidability of the Diophantine problem for $\mathbb F_p[T]$ with named $T$. Translating equations using the interpretation proves the theorem. If a single equation is desired, disjunction uses products and conjunction of $A=0,B=0$ uses $A^2-tB^2=0$, since $t$ is nonsquare by its order at zero in every $k(t)$, including characteristic two.

For the translated instances every positive answer already has witnesses over $\mathbb F_p(t)$, by the constructions above, and a negative answer stays negative over $\bar k(t)$ and every other constant extension of characteristic $p$. The argument is for the rational function field with a distinguished variable. It makes no assertion about removing that variable from the language.

## References

* [D] J. Denef, [The Diophantine problem for polynomial rings of positive characteristic](https://www.sciencedirect.com/science/article/pii/S0049237X08716239), Logic Colloquium '78, Studies in Logic and the Foundations of Mathematics 97 (1979), 131–145.
* [F] A. Fehm, [Existential definability in $\mathbb F_p(t)$](https://arxiv.org/abs/2612.11560), preprint. No result from this preprint or its companion is used in the proof.
* [Q] *One plane quartic for every Frobenius orbit, including characteristic two*, accompanying note. We use the explicit point classification and quotient coordinate in Sections 2–5.
