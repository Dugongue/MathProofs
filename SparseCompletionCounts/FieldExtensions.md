# Prescribing isomorphism after field extension for sparse rank-two completions

Fix a finite Galois extension $L/\mathbb Q$ with group $G$ and a nonempty finite set $I$ of labels. Assign an equivalence relation $\sim_H$ on $I$ to each subgroup $H\le G$. Suppose the following hold.

1. Conjugate subgroups have the same relation.
2. If $J\le H$, equivalence at $H$ implies equivalence at $J$.
3. At every decomposition subgroup of $L/\mathbb Q$, including at infinity, all labels are equivalent.

For **every** characteristic-zero field $K$, choose $L\hookrightarrow\overline K$ and let $H_K$ be the image in $G$ of the absolute Galois group of $K$. Its conjugacy class suffices.

**Theorem.** There are two families $(S_i)$ and $(T_i)$ of rank-two completion schemes of binary partial matrices, all with a prescribed identity of order two and at most four prescribed entries on each row and column. Within each family the matrix dimensions agree, as do the isomorphism types of the separate graphs of zeros and ones. The families have these properties.

* Within either family the schemes are mutually isomorphic over $\mathbb R$ and over every $\mathbb Z_p$. Their functors on finite commutative rings are naturally isomorphic.
* The $S_i$ are smooth over $\mathbb Z$, with empty fibers over one common finite set of primes. The $T_i$ have a section over $\mathbb Z$ and isomorphic smooth reductions. Their distinguishing data are in a nilpotent ideal of cube zero.
* For either family, denoted by $W$, and **arbitrary finite multisets** $U,V$ of labels,
$$
 \prod_{i\in U} (W_i)_K \simeq_K \prod_{i\in V} (W_i)_K
 \quad\Longleftrightarrow\quad
 U,V\text{ have equal multiplicities in every }\sim_{H_K}\text{ class}.
$$
Empty products are permitted. For $S$ the same test holds after adjoining any common finite type $K$-scheme with a $K$-point. For $T$ it holds after adjoining any common smooth finite type $K$-scheme with a $K$-point.

Thus the same local tests can miss a prescribed loss of distinctions under extension of the ground field, including all multiplicities under products. Conditions 1 and 2 reflect conjugacy and base change, and condition 3 is forced for families everywhere locally isomorphic and governed by the indicated rule. This concerns the selected schemes. We do not claim to enumerate all their forms.

## 1. Finite actions with independent marks

The mark of a finite $G$-set $A$ at $H$ is $m_H(A)=|A^H|$. Marks add on disjoint unions and multiply on Cartesian products. On the transitive sets $G/J$ the matrix of marks, taking one representative per conjugacy class on both axes, is triangular in an order by size. Indeed a fixed coset requires containment in a conjugate and the diagonal is $[N_G(J):J]$. Thus marks distinguish finite actions and the matrix is invertible over $\mathbb Q$. This is the usual [Burnside ring argument](https://lamfa.u-picardie.fr/bouc/burnamscorr.pdf).

We construct finite $G$-sets $A_i$ such that
$$
 A_i|_H\simeq A_j|_H\quad\Longleftrightarrow\quad i\sim_H j,
$$
and the same assertion holds for products with the multiset criterion of the theorem.

Let $b_H$ be the marks of the disjoint union of one copy of each transitive set. All are positive. Let $d$ be a positive integer clearing the denominators of the inverse mark matrix. For every subgroup representative $H$ and every class $C$ of $\sim_H$, select a different prime $l_{H,C}$ not dividing $d$. Let $P$ be the product of the squares of all selected primes. Choose an integer $r_{H,C}$ so that $d r_{H,C}$ is congruent to $l_{H,C}$ modulo its square and to one modulo every other selected prime square. This is possible by the Chinese remainder theorem.

For a sufficiently large multiple $M$ of $P$, prescribe
$$
 m_H(A_i)=M b_H+d r_{H,[i]_H}.
$$
Inverting the matrix gives integral orbit multiplicities. The first term contributes $M$ copies of every orbit and the perturbations are bounded independently of $M$. Hence all multiplicities are positive. The marks at the trivial subgroup give a common size $N>1$, by conditions 2 and 3.

At $H$, the valuation of a product mark at $l_{H,C}$ counts exactly the labels in $C$. Thus isomorphic restricted products force the prescribed multiplicities. Conversely matching classes at $H$ gives matching classes at every subgroup of $H$ by condition 2. Their product marks agree. Apply the same triangular argument inside $H$ to conclude.

## 2. Two geometric realizations

Write $E_i$ for the finite étale $\mathbb Q$-algebra corresponding to $A_i$, explicitly the product over its orbits $G/J$ of $L^J$. Let $O_i$ be its maximal order, the product of the rings of integers. Over $K$ the action on embeddings is the restriction through $H_K$. Indeed the embeddings into $\overline K$ are the points of the given set and the absolute Galois group acts through this image. Finite separable algebras are recovered as equivariant functions from these points into $\overline K$. This is the [finite étale correspondence](https://stacks.math.columbia.edu/tag/04JI).

In particular the $E_i$ are isomorphic over each local field of $\mathbb Q$. At a finite place this carries the corresponding integral closures to each other, giving isomorphisms of $O_i\otimes\mathbb Z_p$. We used here that completing the integers of a number field at $p$ gives the product of the local integer rings above $p$.

The smooth realization, before common torus and affine factors, is $\operatorname{Spec}O_i[1/M_0]$ for a common integer $M_0$ divisible by the discriminant primes. Section 3 explains the choice. Over $K$ the geometric connected components of the resulting completion scheme give exactly $A_i$, because the torus and affine factors are geometrically connected. Products give products of these sets. Adjoining a common finite type $K$-scheme $Z$ with a $K$-point multiplies the component sets by the finite Galois set of geometric connected components of $Z$. That set has a fixed element, the component containing the point. Take the finite joint image of the absolute Galois group on all sets involved. All marks of the common factor are positive, hence cancel. After cancellation the actions factor through $H_K$, and Section 1 proves necessity. Sufficiency follows by matching individual labels and extending the corresponding algebra isomorphisms across the common factors.

For the second realization define the augmented algebra
$$
 B(O)=\mathbb Z\oplus O\oplus O,
$$
with the displayed summands in degrees zero, one and two. Multiplication from degree one to two is ordinary multiplication in $O$, and products of positive degrees summing to more than two vanish. Use [the integral nilpotent construction](SparseJets.md), Theorem 1, simultaneously on $B(O_i)$. This gives the $T_i$ and their integral sections. The two copies of $O_i$ form the nilradical, so reduction leaves just the smooth common factor.

We show that products of these thickenings retain the multiset of **individual** algebras $E_i\otimes K$. In a product over $K$ with a common smooth factor admitting a rational point, the nilradical $J$ is the sum of the positive ideals of the thickenings. The quotient is smooth. At any closed point of that quotient, the graded pieces of the nilradical filtration are obtained from the graded tensor product of the $B(E_i\otimes K)$ by extending to the residue field. This follows from the displayed grading since the degree-two piece is generated by products of degree-one elements. In fact the same description holds as constant bundles over the entire reduced base.

In the degree-one bundle consider the locus $v^3=0$ in degree three. Over an algebraically closed field this is the union of the individual summands. Indeed if $v_i,v_j$ are two nonzero components, the component $3v_i^2\otimes v_j$ cannot vanish, because each étale algebra is reduced. A vector in just one summand has zero cube. Each individual summand is therefore a maximal linear subspace of that locus, since a vector space over an infinite field is not a finite union of proper subspaces. The empty product has zero degree-one space.

For one summand, the multiplication $b(x,y)=xy$ into its square recovers its algebra. In fact
$$
 \{P\in\operatorname{End}(E): b(Px,y)=b(x,Py)\text{ for all }x,y\}
$$
is precisely multiplication by elements of $E$, as seen by taking $y=1$. This endomorphism algebra is intrinsic, independently of a basis of the square.

Choose a $K$-point on the reduced source and take its image. The preceding recovery at those two points is over $K$ itself, since every summand was separately defined over $K$ and the geometric permutation of summands therefore identifies the corresponding $K$-subspaces. Thus an isomorphism gives matching individual étale algebras, and Section 1 proves necessity. The converse is direct from the definition of $B$. A rational point on the common factor is significant. Taking the spectrum of a splitting field as the common factor could erase every distinction.

Finally for both constructions choose once and for all local integral isomorphisms at each prime. Every finite commutative ring is canonically the product of its primary factors and each nonzero such factor is canonically a $\mathbb Z_p$-algebra for its prime $p$. Applying the chosen isomorphisms on those factors gives natural isomorphisms for all ring homomorphisms. Equivalently one may base change the finite free orders to $\prod_p\mathbb Z_p$ and combine the local linear identifications there before carrying out the algebra constructions.

## 3. An exact smooth model after inverting a common integer

We give the details because a surjection with nonempty fibers would not suffice for the asserted isomorphisms. For any finite list of finite free orders $O$ in finite étale rational algebras one can realize
$$
 \operatorname{Spec}(O[1/M_0])\times\mathbb G_m^s\times\mathbb A^h
$$
by synchronized patterns for suitable common $M_0,s,h$.

Take a finite presentation of each order using sums, products, equality, zero and one, naming intermediate values uniquely. Write $x$ for a presented value and $\bar x$ for its value in the order. Choose an integer $a_x$ such that $a_x$ and $\bar x-a_x$ are nonzero at **every** geometric generic point. There are only finitely many excluded integers, and we can take $a_x>0$. Use a unit variable $u_x$ to represent $x=a_x+u_x$. Expand each presented equality into equality of sums of units, using repeated ones for positive constants and unit multiplication for products. An empty sum represents zero.

For each such equality choose a positive integer $b$ and start both sums at $b$. Avoid values of $b$ that would make any partial sum zero at any geometric generic point. This excludes only finitely many values. Now all required units, including the partial sums, have nonzero integral norms in $O$. Take an integer $R\ge2$ at least as large as every chosen constant and every prime divisor of every such nonzero norm and discriminant, for the entire finite list. Set $M_0=R!$. All the required elements are units after localization, by invertibility of their multiplication matrices.

Require the integers from one through $R$ to be units by starting with the reference one and performing successive unit additions of one. Thus a solution forces $M_0$ invertible. Unit equations use the two cycles of [Sparse rank-two completions](SparseJets.md), Section 1. Specifically $a+b=c$ uses the difference $a-0=c-b$, while $ab=c$ uses the eight-cycle. Require the unit charts by tests against zero as well as infinity. Equalities of final units can use the difference test $a-0=b-0$. Every solution recovers a homomorphism from the order with $M_0$ inverted. Conversely every such homomorphism supplies the variables and all intermediate values uniquely. This proves exactness over arbitrary coefficient rings. Pad by variables set to one and by vacuous cycles, then use identical trees with private witnesses as in Section 2 of that proof. This proves the smooth assertion and completes the theorem.

## 4. An explicit family requiring large extension degree

For every $r\ge2$ there is an elementary abelian extension with $G=(\mathbb Z/2)^r$ and all decomposition groups cyclic. Choose distinct primes successively, each congruent to one modulo eight and all preceding primes, by Dirichlet's theorem. Adjoin their square roots. Independence follows from the valuations at the chosen primes. At each such prime all other radicands are squares by quadratic reciprocity and lifting, at two they are squares, and at infinity they are positive. The remaining places are unramified.

Take any number of labels and declare them all equivalent at subgroups of dimension at most one and pairwise distinct elsewhere. For two different labels the least degree of a number field making their schemes isomorphic is exactly $2^{r-1}$. Indeed for a number field $K$ the image fixes $L\cap K$ after choosing the embeddings. The intersection must have degree at least $2^{r-1}$, and the fixed field of any line realizes equality. The same minimum holds for every two different equal-length multisets. All finite ring functors already agree at equal lengths.

More generally, on this fixed extension every downward closed collection of subspaces containing all lines and zero is the precise locus of isomorphism for some pair. The full diagram theorem gives the compatible version for any number of labels.

## Context

The comparison by subgroups is related to [companion diagrams on prescribed towers](../PrescribedCompanionTowers/Towers.md). Here the objects are sparse matrix completions, and the statement prescribes all products of a chosen family. For the finite-action and decomposition-group perspective compare the anonymous project *gln*, [finite sets and fixed fields](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AnabelianGeometry/AbsoluteGrothendieckConjecture/NonsplitLocalTheorem/ProfiniteSections/ArtinFiniteSets.lean) and [decomposition fields](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AnabelianGeometry/AbsoluteGrothendieckConjecture/GenusZeroGluing/DecompositionGroups/DecompositionFieldKey.lean). No anabelian conjecture is used. This is an informal proof.
