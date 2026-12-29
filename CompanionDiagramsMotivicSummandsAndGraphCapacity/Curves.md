# Prescribing companions of a curve over every intermediate field

A companion of a curve over a global field is an isomorphism class of forms isomorphic to it over every completion. The original curve supplies the basepoint.

**Theorem 1.** Fix a finite abelian extension $L/K$ of global fields with group $Q$. Assign a finite abelian group $F_D$ to each subgroup $D\le Q$ and a homomorphism $f_{D,E}:F_D\to F_E$ to each $E\le D$, respecting identities and composition. Assume

$$
F_D=0\quad\text{whenever }D\text{ is contained in a decomposition group of }L/K.
$$

One smooth projective geometrically integral curve over $K$, of arbitrarily large genus, realizes this entire diagram over the fields $L^D$. The identifications are of pointed sets, with base change given by the specified maps. The geometric automorphism group is metabelian and its exact splitting field is $L$. The vanishing condition is necessary for every curve of genus at least two whose automorphisms are defined over $L$.

In particular all remaining cardinalities can be prescribed independently. Take cyclic labels of the desired orders and zero maps on strict inclusions. There is no exponent constraint involving $[L:K]$. Addition belongs to the labels. No intrinsic addition on nonabelian cohomology is asserted.

**Theorem 2.** Over the intermediate fields of a given finite abelian extension $M/K$, every such diagram, without the vanishing condition, can be realized with automorphisms split by an abelian $L/K$ containing $M$ with $[L:M]=4$. If the set over $M$ is nontrivial, four is the minimum among Galois splitting extensions over $K$ containing $M$.

The key is to let conjugation move the nonzero coordinate of a homomorphism. Relations between these moves present the desired diagram. Local tests eliminate the extra coordinates in the presentation.

## 1. Local tests

For a finite étale group scheme with geometric group $A$ split by $L$, the kernel of localization in degree one over $L^E$ consists of the classes in $H^1(E,A)$ trivial on all $E\cap D_v$, for $D_v$ the decomposition groups in $Q$. Indeed on the absolute group over $L$ a locally trivial cocycle becomes a homomorphism trivial at every place. Chebotarev applied to its finite image makes it trivial. It therefore factors through $E$, and conjugacy and local triviality can be tested on the respective images. Chebotarev also makes every cyclic subgroup of $E$ a local test. When $E\le D_v$ we test on $E$ itself.

In genus at least two the automorphism scheme is finite étale. Galois descent identifies forms with degree-one cohomology of this scheme, compatibly with extension of the ground field. One may use the tricanonical embedding for effective descent. This proves necessity. For sufficiency we construct the scheme and apply [Bragg, Theorem 1.2](https://arxiv.org/pdf/2304.02778#page=1), which realizes a prescribed finite étale automorphism scheme on such curves in arbitrarily high genus.

## 2. A presentation by translations

Write abelian groups additively. Put $B=\bigoplus_{D\le Q}F_D$, with inclusions $i_D$. Define

$$
N_H=\big\langle i_D(x)-i_H(f_{D,H}x):D\ge H,\ x\in F_D\big\rangle\le B.
$$

In particular $N_1=B$ since $F_1=0$. Put

$$
W_H=(Q/H)^{N_H},\quad W=\prod_H W_H,\quad
P=\ker\left(\bigoplus_H N_H\xrightarrow{\mathrm{sum}} B\right).
$$

Index the coordinates of $W_H$ by the elements of $N_H$. Let $P$ translate these indices using its $H$-component. Set $A=W\rtimes P$. The homomorphism $\rho_0:Q\to W$ places $q+H$ at coordinate zero of each $W_H$ and zero elsewhere. Give $A$ the action by conjugation through $\rho_0$. This defines a finite étale group scheme over $K$.

Multiplying a cocycle on $E$ on the right by $\rho_0$ identifies its class with a homomorphism $\rho:E\to A$ up to $A$-conjugation. The local condition is conjugacy to $\rho_0$ on each test subgroup.

Cyclic tests force the image into $W$. In $W_H$ each $\rho(e)$ is zero for $e\in H$ and otherwise has the single entry $e+H$ at some index. For fixed $H$ all nonzero entries must use the same index. Distinct indices for $e,e'$ would give two nonzero coordinates for $e+e'$. Call $H$ active at $E$ if $E\not\le H$. Every locally admissible homomorphism thus chooses one $a_H\in N_H$ per active $H$.

Conversely every such choice defines a homomorphism. Before imposing local tests the conjugacy classes within this family are classified by

$$
\sum_{H\ {\rm active}} a_H\quad\text{in}\quad
J_E=B\Big/\sum_{H\ge E}N_H .
$$

Indeed differences of choices can be completed to a translation in $P$ exactly when their sum can be offset using inactive indices. Every label occurs, since for $E\ne1$ the active term $N_1=B$ suffices, and $J_1=0$. Restriction to $R\le E$ is the quotient map $J_E\to J_R$. Newly inactive entries disappear in that quotient. In particular restriction is conjugate to the original homomorphism exactly at the zero label.

## 3. Elimination of extra coordinates

There is an explicit isomorphism

$$
J_E\simeq F_E\ \oplus\!\!\bigoplus_{D\,\mid\, E\not\le D} F_D .
$$

Send $i_D(x)$ to $f_{D,E}(x)$ in the first summand when $D\ge E$ and retain its own coordinate otherwise. Functoriality kills every defining relation, and the relations with $H=E$ give the inverse by inclusion of the displayed summands.

For each outside summand choose $e\in E\setminus D$. Restriction to $\langle e\rangle$ retains that very summand as a free coordinate, so local triviality kills it. On the remaining $F_E$ the local tests are exactly $f_{E,R}$ for local subgroups $R$. They vanish by hypothesis. This gives the identifications and their compatibility.

To ensure exact splitting, multiply $A$ by the additive regular module $\mathbb F_2[Q]$ with left translation action. This action is faithful. On any subgroup it is a sum of regular modules with first cohomology zero by Shapiro's lemma. The product remains metabelian. Bragg's theorem proves Theorem 1.

If only the cyclic labels are assumed zero, the same construction gives a formula for every finite separable $U/K$. Put $E=\mathrm{Gal}(LU/U)\le Q$ and let $E_w$ be its decomposition groups. The companions over $U$ are labelled by

$$
\ker\left(F_E\longrightarrow\prod_w F_{E_w}\right).
$$

Indeed the proof over $LU/U$ uses the restricted action and cyclic tests still eliminate the outside coordinates. Base change restricts the prescribed maps.

## 4. A sharp enlargement independent of the diagram

We construct a locally cyclic biquadratic extension $N/K$ disjoint from $M$. For number fields take rational primes $p,q$ unramified in a normal closure of $M/\mathbb Q$, both $1$ modulo $8$, with $q\equiv1\bmod p$. Dirichlet's theorem supplies them. In the biquadratic extension generated by their square roots, each prime splits in the other quadratic field by reciprocity, and 2 and infinity split completely. At unramified places decomposition groups are cyclic. Each quadratic subfield ramifies at one of the chosen primes, proving disjointness from $M$ before base change.

For function fields choose a separating rational subfield $k(t)$ over a finite field so that $M/k(t)$ is separable. Choose distinct monic irreducibles $p,q$ outside its branch locus. In odd characteristic take even degrees and $q\equiv1\bmod p$ by Dirichlet's theorem for polynomials. Polynomial reciprocity and splitting at infinity give the same square-root construction. In characteristic two take equal degrees and use Artin–Schreier parameters $q/p$ and $p/q$. Each has a single simple pole, and the other parameter vanishes there. Both extensions are unramified at infinity. Their sum has both simple poles. In either case every quadratic subfield ramifies outside the branch locus of $M$, and every local group is cyclic. Base change to $K$ preserves local cyclicity and gives the required disjoint $N$.

Now $L=MN$ has group $\mathrm{Gal}(M/K)\times V_4$. On subgroups containing $V_4$ use the original diagram via the quotient, and on all others put zero, with all maps involving a zero group zero. This is functorial because the first collection is upward closed. No decomposition group contains $V_4$, by projection to $N$. Apply Theorem 1. Finally a Galois splitting extension containing $M$ of relative degree less than four is cyclic over $M$. The local test over $M$ then forces a singleton, proving sharpness.

For related work on infinite companion sets in higher dimension see [Ganz's sixfold construction](https://hexagonmath.org/2612.01546v1). Here the finite automorphism scheme lets us classify the entire local kernel on a curve.
