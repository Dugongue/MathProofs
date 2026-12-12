# Which primes can Manin’s bilinear equations see?

## Results

Fix a nonzero integral bilinear map $B: \mathbb Z^m\times\mathbb Z^n\to\mathbb Z^p$. Write $\mathcal B(R)$ for the set of finite systems

$$
\sum_{i,j}a_{qij} B(u_i,v_j)=c_q
$$

solvable in $u_i\in R^m,\ v_j\in R^n$, with $a_{qij}\in\mathbb Z$ and $c_q\in\mathbb Z^p$. Thus even the named vectors have integer coordinates. Write $\mathcal H(R)$ for solvability of finite systems of integer polynomial equations over $R$. All rings here are commutative with identity, and all maps of rings preserve it. Fix a number field $K$. For any set $S$ of finite primes of $K$, put $R_S=\mathcal O_{K,S}$, allowing arbitrary infinite and noncomputable sets.

The distinction between a single ring and a family of rings is sharp. For each fixed subring of a number field, under an arithmetic hypothesis specified below, every nonzero $B$ gives exactly the many-one degree of the full polynomial problem. Yet two different rings can have **identical** bilinear solvability sets and **different** polynomial solvability sets. The second assertion is unconditional. It rules out even one Turing procedure using the bilinear oracle across that family.

The invariant used here is a list of fields $M_i$ containing $K$. Remove the two radicals of $B_\mathbb Q$ and replace its output by its linear span. Call the resulting full nondegenerate map $\beta:U\times V\to W$. Its **centroid** is

$$
C=\{(P,Q,H):\ \beta(Pu,v)=\beta(u,Qv)=H\beta(u,v)\text{ for all }u,v\},
$$

where the three entries are endomorphisms of the respective rational spaces. Use the residue fields of $C\otimes_\mathbb Q K$ for the list $M_i$, retaining the displayed embedding of $K$ in each. Write $S_i$ for the primes of $M_i$ over $S$ in that embedding. Define $D(M)$ to mean that $\mathbb Z$ is Diophantine in the number field $M$, with coefficients in $M$ allowed.

**Theorem 1.** There is an effectively computable integer $N=N(B,K)>0$. If $S,T$ contain every prime above $N$, then

$$
\mathcal B(R_S)\subseteq\mathcal B(R_T)
\quad\Longleftrightarrow\quad
\forall i\ \exists \sigma:K\hookrightarrow M_i,\quad
\sigma(R_S)\subseteq\mathcal O_{M_i,T_i}.
\tag{1}
$$

Embeddings can differ with $i$. The forward implication holds without any condition on $S,T$. If the right side fails, one finite system separates the two rings. This theorem uses no Diophantine definability hypothesis.

**Theorem 2.** Call a field $M_i$ in the list *good* if every $\mathbb Q$-embedding of $K$ into $M_i$ has image the displayed $K$.

* If there is no good field, no single many-one reduction of $\mathcal H(R_S)$ to $\mathcal B(R_S)$ works for all $S$. This already holds on finite $S$ containing the primes above $N$.
* If some good $M_i$ satisfies $D(M_i)$, one reduction works for all $S$, with no excluded primes. If $M_i=K$, this conclusion needs no $D(M_i)$.

In particular, assuming $D(M_i)$ for all the listed fields, the existence of a single such reduction is decidable by finite algebra. Section 5 gives an unconditional separation even for uniform Turing reductions.

**Theorem 3.** Suppose $D(M_i)$ holds for **one** listed field, good or otherwise. Let $R$ be any subring of $K$ with fraction field $K$, and let its integral closure in $K$ be $R_S$. Index the primes of $K$ computably. Put

$$
J(S)=\{e: \exists F\subseteq S\text{ finite with }(e,F)\in W\},
$$

where $W$ is a fixed universal computably enumerable relation, with the machine number and input paired into $e$. Then

$$
\mathcal B(R)\ \equiv_m\ \mathcal H(R)\ \equiv_m\ J(S).
\tag{2}
$$

The reduction from $J(S)$ can use **one fixed finite bilinear system with a single varying integer parameter**. Its shape can be fixed for $B,K,M_i$, independently of $R$, with finitely many ring-dependent integers entered as constants. Thus every computably enumerable $S$ gives a halting-complete problem even with fixed numbers of unknowns and equations. The theorem includes nonmaximal orders and their infinitely localized analogues. The reductions in (2) can depend on $R$.

**Arithmetic status.** [Bhargava and Burungale, Theorem A and Corollary 1.4](https://arxiv.org/abs/2612.08971) give $D(M)$ for totally real $M$ and deduce it from the abc conjecture over $M$ in general. Consequently the all-number-field versions using those corollaries are conditional on abc over the indicated fields. The announced number-field abc result of Alpöge and collaborator would suffice. No verification of that announcement is assumed here. In particular, the field that matters can be larger than the coefficient field $K$.

## 1. Encoding the centroid with integer data

The question comes from [Manin, §7](https://arxiv.org/abs/2007.10632). The frame construction in [Ganz, *Manin’s bilinear conjecture and the decidability of map extension*](https://hexagonmath.org/pdf/2612.00484v2) motivates the proof. The output endomorphism in the centroid will be important for transporting solutions in the reverse direction of (1).

Fullness and nondegeneracy make each component of a centroid element determine the others. Two such elements commute on the output by evaluating $\beta(Pu,Q'v)$ in two orders. They consequently commute in every component, and their coordinatewise product is again in $C$. Thus $C$ is a nonzero finite-dimensional commutative algebra. It is found by linear algebra, and forming it commutes with extension of the ground field.

We use the following two implications for any integer polynomial system $E$. There is an effective bilinear system $b(E)$, independent of $S$, such that

1. a solution of $E$ over any subring $R$ of $K$ yields a solution of $b(E)$ over $R$,
2. a solution of $b(E)$ over $R_T$ yields a solution of $E$ over **each** $\mathcal O_{M_i,T_i}$.

For the proof, take the quotients of the two integer input lattices by their saturated radicals and choose bases $e_j,f_k$ with integral lifts. The quotient lattices are free. Use the original output coordinates for the columns $w_{jk}=\beta(e_j,f_k)$. Write all rational relations among these columns using a finite basis with denominators cleared.

Introduce frame vectors $a_j,b_k$ with rows $B(a_j,b_k)=w_{jk}$. Over $K$ their projections are the columns of maps $A,D$ satisfying $\beta(Au,Dv)=\beta(u,v)$. Nondegeneracy makes $A,D$ invertible. Over $R_T$ their inverses are integral there too. Indeed the injective rational map $\Phi(u)=\beta(u,-)$ has a rational left inverse with denominator $d>0$. For every $\ell\ge1$,

$$
\Phi(A^{-\ell}u)=\Phi(u)\circ D^\ell.
$$

Hence $d A^{-\ell}$ has entries in $R_T$. Taking determinants and valuations at each prime outside $T$ gives $\ell v(\det A)\le(\dim U)v(d)$ for all $\ell$, whence $v(\det A)=0$. The same argument applies to $D$. We can therefore transform every projected unknown by $(A^{-1},D^{-1})$ without changing any row, making the projected frame standard. This argument is needed only over $R_T$.

For each ring variable $X$, introduce columns $x^X_j,y^X_k$. Require

$$
B(x^X_j,b_k)=B(a_j,y^X_k).
$$

Require also that $B(x^X_j,b_k)$ satisfy the recorded linear relations among the $w_{jk}$. In normalized coordinates these conditions say precisely that the projected columns give $P_X,Q_X$ and that a well-defined $H_X$ acts on the span of the $w_{jk}$. This is a centroid element over $K$. Equality and addition are tested on all columns $B(x^X_j,b_k)$. An integer $c$ is represented by $c w_{jk}$. A multiplication $Z=XY$ is imposed by

$$
B(x^Z_j,b_k)=B(x^X_j,y^Y_k)
$$

for every $j,k$, since the right side is $H_X H_Y w_{jk}$. A circuit for $E$ now gives $b(E)$.

For a scalar solution, take the standard frame and scalar multiples of its integral lifts. Conversely, after normalization each $P_X$ has entries in $R_T$. Cayley–Hamilton and faithfulness of the first component show that the centroid element is integral over $R_T$. Its images in the residue fields are therefore in $\mathcal O_{M_i,T_i}$, and they obey the circuit. This proves both implications. No assumption of semisimplicity or of an integral splitting entered the argument.

## 2. Proof of Theorem 1

Fix an integral primitive element $\alpha$ of $K$ with minimal polynomial $f$. Suppose that for a particular $i$ every embedding fails the required inclusion. For each such embedding $\sigma$ choose $z_\sigma\in R_S$ with $\sigma(z_\sigma)\notin\mathcal O_{M_i,T_i}$ and write $z_\sigma=h_\sigma(\alpha)/b_\sigma$ with integer polynomial $h_\sigma$ and positive integer $b_\sigma$. Use the finite system

$$
f(t)=0,\qquad b_\sigma y_\sigma=h_\sigma(t)\quad\text{for every }\sigma.
$$

It has a solution in $R_S$. Any solution in $\mathcal O_{M_i,T_i}$ chooses an embedding by its root $t$. The test for that embedding fails. Applying Section 1 proves necessity and supplies the separator.

For sufficiency we explain exactly where a finite set of primes enters. The reduced algebra $C_{\rm red}$ is a product $\prod_a L_a$ of number fields. It lifts to a subalgebra of $C$. Indeed, lift the idempotents through the nilpotent radical, and in each local factor lift a primitive element by Newton iteration on its separable minimal polynomial. The derivative is a unit, the error squares at every step, and the radical is nilpotent. Idempotents lift by the same argument with $X^2-X$, splitting off one factor at a time. These steps are effective, for example the radical is the nullspace of the trace pairing in characteristic zero. To see this last fact, on a local factor the trace of multiplication is the field trace on the residue field times the length, by filtering by powers of the maximal ideal.

The lifted product splits $U,V,W$ into matching summands and cross terms vanish because orthogonal idempotents have product zero. On the $a$th summand the map is $L_a$-bilinear. Choose $L_a$-bases. The products

$$
L_a\otimes_\mathbb Q K=\prod_{i\ {\rm over}\ a} M_i
$$

are precisely the indicated fields, because the radical remains nilpotent and the displayed tensor products are reduced. Over $K$ the three spaces are now direct sums of copies of $M_i$, and the projected map on each component uses only coefficients from $L_a$.

Use the input quotient lattices and the saturated output lattice $W\cap\mathbb Z^p$. Each is a direct summand in the relevant sense, by the structure theorem for free abelian groups. In the new coordinates its scalar extension to $\mathcal O_K$ and the chosen direct sum of $\mathcal O_{M_i}$-lattices are full $\mathbb Z$-lattices in the same rational space. Compute a common positive integer $N$ killing all their mutual index quotients, using sums and intersections. Include denominators of the structure constants. Inverting $N$ makes the lattices equal. Further localization at $S$ gives exactly the sums of $\mathcal O_{M_i,S_i}$, since one can invert a generator of a principal power of each prime of $S$. These are finite index and basis computations over number fields.

Take a solution over $R_S$. Its constant vectors lie in $W$, and after projection their coordinates on summand $a$ belong to $L_a$ before base change. For the desired target component $i$ over $a$, choose $\sigma$ as in (1). The map

$$
L_a\otimes K\longrightarrow M_i,\qquad
\lambda\otimes x\longmapsto\lambda\,\sigma(x)
$$

factors through some source field $M_j$ over $a$. Its embedding $M_j\to M_i$ takes $\mathcal O_{M_j,S_j}$ into $\mathcal O_{M_i,T_i}$ by integrality over $R_S$ and integral closedness of the target ring. Apply it to that source solution. It fixes the $L_a$-data and yields the required target solution in component $i$. The choices for distinct $i$ can be combined by the lattice equalities. Lift the two input quotients to the original modules. This proves (1).

## 3. Uniform reductions and the obstruction from conjugates

First record the precise arithmetic tool for the positive assertions. If $D(M)$ holds, there is a system $I_M(X,Y)$ over $\mathbb Z$ whose solutions over $M$ project to rational integers $X$, and every integer $X$ has **integer** witnesses $Y$.

To prove this, start with a definition over $M$. Expand each existential variable in a fixed rational basis of $M$, leaving the free variable intact. Expand the resulting polynomials in that basis and require every coordinate polynomial to vanish, clearing integer denominators. For integer $X$ a witness in the original definition gives rational coordinate witnesses. Conversely, even for coordinates in $M$, vanishing of the coordinate polynomials implies the original equations on recombining. Thus the new system is sound over $M$.

Choose primes $p,q$ congruent to $1$ modulo $8$ with $(p/q)=1$ and none of $p,q,pq$ square in $M$. This is possible by Dirichlet’s theorem, choosing $q\equiv1\bmod p$ and avoiding the finitely many quadratic subfields. The polynomial

$$
\Gamma(t)=(t^2-p)(t^2-q)(t^2-pq)
$$

has no root in $M$ but has a root modulo every positive integer. Indeed at an odd prime away from $pq$ one of the three units is a quadratic residue. At $p,q$ the other prime is a square by reciprocity, and $p$ is a square in $\mathbb Z_2$. Apply Hensel lifting and the Chinese remainder theorem. Replace each rational coordinate unknown by $A_j/\Gamma(t)$ and clear powers of $\Gamma(t)$. For a rational witness choose $t$ such that $\Gamma(t)$ is a multiple of its common denominator. This gives the claimed system.

For the positive direction of Theorem 2, take $M=M_i$ good. For a given system $E$ defining an instance of $\mathcal H$, add $f(t)=0$ as in Section 2. For each original variable $x$ require

$$
b x=\sum_{j=0}^{[K: \mathbb Q]-1} a_j t^j
$$

with $a_j,b$ constrained to be integers by $I_M$, and $b>0$ encoded as one plus four squares of similarly constrained integers. Compile this enlarged system by Section 1. Given a solution over $R_S$, take $t=\alpha$, clear denominators of each coordinate expansion and use integer witnesses. Conversely a bilinear solution gives an enlarged solution over $\mathcal O_{M,S_i}$. The root $t$ generates the displayed $K$ by goodness. All original variables therefore lie in $K\cap\mathcal O_{M,S_i}=R_S$. When $M=K$ one simply compiles $E$ directly.

Here is the unconditional converse. Choose a common finite Galois extension $P/\mathbb Q$ containing all $M_i$ with the displayed $K$ identified. Set $G=\operatorname{Gal}(P/\mathbb Q)$ and $H=\operatorname{Gal}(P/K)$. For $S$ write $\widetilde S$ for all primes of $P$ over $S$. If $\sigma:K\to M_i$ extends to $g\in G$, then

$$
\sigma(R_S)\subseteq\mathcal O_{M_i,T_i}
\quad\Longleftrightarrow\quad g\widetilde S\subseteq\widetilde T.
\tag{3}
$$

One direction follows by tracking poles. For the other, every prime of $S$ occurs as the sole pole of the inverse of a generator of a principal power of that prime. Upon lifting, this element has a pole at every prime above it. This also proves (3) for infinite sets.

If no field is good, choose one embedding for each $i$ with extension $g_i$ outside the normalizer $N_G(H)$. By Chebotarev choose a rational prime away from $N$ splitting completely in $P$. Label the primes of $P$ above it by $G$ using its free transitive left action. On this fibre prescribe

$$
\widetilde S=H,\qquad \widetilde T=\bigcup_i H g_i H .
$$

These are left $H$-invariant and so descend to $K$. Add all primes above $N$ to both sets and no others. Now (3) and Theorem 1 give $\mathcal B(R_S)\subseteq\mathcal B(R_T)$. But no automorphism of $K$ takes $R_S$ into $R_T$, since its extension belongs to the normalizer, disjoint from the displayed union. The finite root-and-denominator test of Section 2, applied with target $K$ itself, gives an element of $\mathcal H(R_S)\setminus\mathcal H(R_T)$. The preimage of an inclusion under a common many-one map must be an inclusion. This proves Theorem 2.

## 4. A finite choice of denominators for each fixed ring

We prove Theorem 3. Since $\mathbb Q R$ is a finite-dimensional domain over $\mathbb Q$, it is the field $K$. Choose $n>0$ such that $n\mathcal O_K\subseteq R$ by clearing denominators in a basis. Then $A=R\mathcal O_K$ is integral over $R$, and $n A\subseteq R$. Every overring of $\mathcal O_K$ inside $K$ is $R_S$ for the union $S$ of the pole sets of its elements. Indeed if $x$ has a pole at $\mathfrak p$, the fractional ideal $\mathcal O_K+x\mathcal O_K$ contains $\mathfrak p^{-1}$. Products now give all fractional ideals supported in the allowed denominators. In particular $A=R_S$ is integrally closed, hence is the normalization. The quotient $A/nA$ is finite, being a localization of a finite ring.

It follows that membership in $R$ is enumerable using only positive information about $S$. Fix representatives $r_1,\ldots,r_k\in R$ of $R/nA$. An element $x\in K$ belongs to $R$ iff some $(x-r_j)/n$ has all its poles in $S$. Enumerating solutions of polynomial systems in $K$ and testing their finitely many coordinates this way gives $\mathcal H(R)\le_m J(S)$. Coordinate expansion gives $\mathcal B(R)\le_m\mathcal H(R)$.

For the reverse reduction, fix $M=M_i$ satisfying $D(M)$. Work in a Galois closure $P$ as before. Choose an integral primitive element $\alpha\in R$ of $K$, for example $n$ times an integral primitive element. For each embedding $\sigma:K\hookrightarrow M$ that fails

$$
\sigma(A)\subseteq\mathcal O_{M,S_i},
\tag{4}
$$

choose $z_\sigma\in A$ witnessing the failure. Use the tests

$$
f(t)=0,\qquad b_\sigma y_\sigma=n h_\sigma(t),
\qquad z_\sigma=h_\sigma(\alpha)/b_\sigma.
$$

At $t=\alpha$ these have solutions in $R$ since $nA\subseteq R$. In $\mathcal O_{M,S_i}$ they exclude all the unwanted embeddings **provided** $n\sigma(z_\sigma)$ still has a pole outside $S_i$. Ensure this by first replacing $z_\sigma$ by a sufficiently high positive power. This step is essential at primes dividing the conductor. For every embedding surviving the tests, an extension $g\in G$ satisfies $g\widetilde S\subseteq\widetilde S$ by (3). Because $g$ has finite order, inclusion is equality even for infinite $S$.

For a finite set $F$ of primes of $K$, choose effectively a nonzero integer of $K$, denoted $u_F$, whose principal ideal has support exactly $F$. Take a product of generators of principal powers and use $u_\varnothing=1$. These can be found by search using finiteness of the ideal class group. Write

$$
u_F=\frac{1}{b}\sum_{j=0}^{[K: \mathbb Q]-1}a_j\alpha^j,\qquad b\ge1,
$$

using a fixed computable convention. The relation on $(e,b,a_0,\ldots,a_{[K: \mathbb Q]-1})$ saying that these coordinates arise from some $F$ with $(e,F)\in W$ is computably enumerable. By the Davis–Putnam–Robinson–Matiyasevich theorem it has one fixed existential polynomial representation over $\mathbb Z$. Signed integers can be coded by differences, and nonnegativity by four squares. Require $I_M$ for every variable of this representation, including the coordinate tuple, leaving the input $e$ fixed.

Finally add the single equation, with a new unrestricted variable $y$,

$$
y\sum_j a_j t^j=nb.
\tag{5}
$$

Compile the whole system by Section 1. If $e\in J(S)$, use a witnessing $F\subseteq S$, the standard root, integer witnesses and $y=n/u_F\in R$. Conversely the solution in $\mathcal O_{M,S_i}$ gives an actual integer tuple for some $F$ with $(e,F)\in W$, and (5) implies $n/\sigma(u_F)$ is integral outside $S_i$. To remove any possible cancellation by $n$, in the coordinate convention above take each principal power exponent **larger than every valuation of $n$ in $K$**. Then every prime above $F$ remains a pole of $n/u_F$ in $P$, since valuations of numerator and denominator scale by the same ramification index. Thus $g\widetilde F\subseteq\widetilde S$. As $g\widetilde S=\widetilde S$, we get $F\subseteq S$. This proves (2).

For the fixed-shape assertion one may fix once and for all an integral primitive element $\theta$ of $K$ and take $\alpha=n\theta$. Use coordinates of $u_F$ in the $\theta$-basis with exponents computed from $n$, treating $n$ as an additional integer input of the same computably enumerable relation. Substitute $t/n$ for $\theta$ and clear powers of $n$ in (5) and the minimal polynomial. The embedding tests have bounded degree and their number is at most $[K: \mathbb Q]$. Pad unused tests with $y=0$. Only the integer constants vary. The circuit has fixed size, and the input $e$ can enter by a single gate fixing a variable to $e$. All uses of $D(M)$ are confined to the integer constraints, independently of $R$. If $S$ is computably enumerable, $J(S)$ is computably enumerable and already computes the halting problem by allowing empty finite witnesses.

**A consequence for other rings.** The same proof of the integer constraints gives a single halting reduction for every ring admitting a map to a fixed number field $K$ when $D(M_i)$ holds for some $i$. Indeed take a fixed integer Diophantine representation of the halting set with $I_{M_i}$ on all its unknowns. Positive instances have integer witnesses, hence bilinear witnesses in every such ring. Negative instances would map to bilinear solutions over $K$, contradicting Section 1 with $T$ all primes. This argument requires neither a domain nor an effective presentation of the source ring.

## 5. Literal bilinear data can lose information even to a Turing oracle

Take a Galois field $P/\mathbb Q$ with group $G=S_4$. For concreteness use the splitting field of $X^4-X-1$. Modulo $2$ the polynomial is irreducible, as it has no linear factor and is not divisible by the unique irreducible quadratic. Modulo $7$ it has the root $3$ and no other root, and this root is simple. The remaining cubic is irreducible. Thus the group contains a four-cycle and a three-cycle, so has order divisible by $12$. The index-two subgroup $A_4$ contains no four-cycle, giving $S_4$.

Put $H=\langle(12)\rangle$, $K=P^H$, $J=\langle(12),(34)\rangle=N_G(H)$ and $g=(13)(24)$. Let $B$ be multiplication on $\mathcal O_P$ in an integral basis. The centroid of field multiplication is the field itself, by evaluating the three defining identities at $1$. Hence all factors of $P\otimes K$ are copies of $P$, with identifications that can be chosen to fix the displayed $K$.

As in Section 3, at a completely split prime prescribe $\widetilde S=J$ and $\widetilde T=gJ$. Both descend to $K$ since $g$ normalizes $J$. Add the common primes above $N$. The element $g$ interchanges the lifted sets. Equations (1) and (3) in both directions give

$$
\mathcal B(R_S)=\mathcal B(R_T).
$$

Yet no automorphism of $K$ moves the first prime set into the second, since every extension belongs to $J$ and $gJ$ is disjoint from $J$. The denominator tests separate $\mathcal H(R_S)$ and $\mathcal H(R_T)$. Even an adaptive machine with unrestricted access to the common bilinear oracle cannot compute these two different polynomial answers from the same input. This separation involves finite sets of primes and uses no form of abc.

## Context

The use of positive finite information in Section 4 follows the framework of [Miller, *Non-coding Enumeration Operators*](https://pmc.ncbi.nlm.nih.gov/articles/PMC7309498/). For background on Hilbert’s tenth problem in rings defined by sets of primes, see [Eisenträger, Miller, Park and Shlapentokh](https://arxiv.org/abs/1601.07158). The main distinction here is that after passing to a fixed bilinear map the prime information is tested through embeddings into the residue fields of its centroid. A single ring permits finitely many tests tailored to those embeddings. A family need not admit such a choice.
