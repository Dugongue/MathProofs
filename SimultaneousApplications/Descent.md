# Simultaneous descent of Laurent retractions

Put $S=\mathbb Z((u))$ and $S_m=(\mathbb Z/m)((u))$. For either ring take sequences whose lowest exponents tend to infinity, modulo sequences of finite support. Denote the modules by $T$ and $T_m$. Reduction gives $T/mT=T_m$ by lifting coefficients without decreasing order and dividing divisible tails termwise after discarding a finite prefix.

**Splitting theorem.** Let $i:T\to B$ be linear over $S$. For any set of primes, injectivity of the induced maps modulo each power of each indicated prime suffices for simultaneous linear left inverses modulo all products of these powers, commuting with every reduction.

**Proof.** Fix $p$, let $H$ be the submodule of $B$ killed elementwise by powers of $p$, and put $C=B/H$. If $i(t)=pb+h$ with $p^a h=0$, then $p^a t$ vanishes modulo $p^{a+1}$ by injectivity there. Thus $t$ vanishes modulo $p$, as seen on every sufficiently late Laurent series. Consequently $T/pT$ embeds into $C/pC$.

Multiplication by $p$ is injective on $C$ and on $T$. Choose a basis of $T/pT$ over the field $\mathbb F_p((u))$, lift to $T$, and extend its image to a basis of $C/pC$, lifting the additional vectors to $C$. For either module $V$ these lifts are bases of $V/p^a V$ over $S_{p^a}$ for every positive $a$. Subtract a finite expansion modulo $p$ and repeat on the residual multiple of $p$, for $a$ steps. In a finite relation all coefficients vanish modulo $p$. Divide coefficients by $p$ and cancel $p$ in $V$ to obtain the relation one level lower. Induction proves independence.

Project along the additional vectors, first passing from $B$ to $C$. The projections commute with reduction by construction. The Chinese remainder theorem on coefficients and modules puts them together for all indicated moduli.

## Ground fields of arbitrary cardinality

Write $M_k$ for the dimension completion of the Grothendieck ring of varieties over $k$ localized at the affine line $\mathbb L$, with $u=\mathbb L^{-1}$. Level $a$ before completion is generated additively by $[X]\mathbb L^{-b}$ with $\dim X-b\le -a$. Take $A_k$ to be the $S$-span of the localized ring inside the completion. Allowing denominators $\mathbb L^n-1$ for positive $n$ gives the same span by geometric series. Put $B_k=M_k/A_k$ as a module.

**Theorem.** For any sequence $x_j$ of uniformly bounded virtual dimension in the localized ring over the rationals use
$$
i_k(f)=\left[\sum_j f_j x_{j,k}\right]\in B_k .
$$
If over the complex numbers this map is injective modulo every power of the indicated primes, it splits modulo all their products compatibly over **every** characteristic-zero field. On all subfields of a fixed characteristic-zero field the splittings can be chosen to commute with inclusions. If the inputs multiply pairwise to zero in the completion over the rationals, all sums representing the sections have pairwise zero products.

**Proof.** The dimension bound gives convergence, finite changes land in $A_k$, and continuity gives the product statement. Suppose for a prime power $m$ a sum lies in $A_k+mM_k$. Write the equality with finitely many Laurent multiples of localized classes and a multiple of one completed element. Represent that element at successive filtration levels by localized classes.

At one level the sum and scalar products truncate to finite expressions. Record witnesses for the equality there and for coherence of successive representatives. These require only finitely many field elements per level. Membership in a filtration level uses a finite sum of generators, equality in the localization clears after multiplication by a power of the line, and a relation in the presented Grothendieck group uses finitely many scissor relations and isomorphisms. Schemes, closed pieces, maps and inverses use finitely many equations on finite affine covers and gluings. Adjoin their coefficients and the finite witnesses of the identities. Dimension is unchanged by field extension and reducedness descends by faithful flatness. Characteristic zero ensures reduced finite type schemes remain reduced on extension.

The combined data generate a countable field, embeddable in the complex numbers by sending a transcendence basis to an algebraically independent set and extending algebraically. Transporting every level along the same embedding gives the equality over the complex numbers. The rational inputs and integer coefficients are unchanged. Thus the tail was zero modulo $m$. Apply the splitting theorem. For subfields choose the projections over the largest field and precompose with scalar extension from each subfield. The sums come from the same rational inputs, so these composites remain left inverses.

**Detector criterion.** It suffices to have continuous $S$-linear complex-side tests on $M_{\mathbb C}$ into $S_{d_j}$, where each indicated prime power divides every sufficiently late $d_j$. Suppose each member of $A_{\mathbb C}$ tests zero eventually and test $j$ reads zero on $x_i$ for $i\ne j$ and a unit on $x_j$. Testing a proposed divisibility gives $f_j=0$ modulo the required power eventually. This proves the hypothesis without uniform continuity estimates across the tests. The projections are algebraic. No descent of an individual complex test is assumed.
