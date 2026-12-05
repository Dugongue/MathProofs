# Failure of every fixed flat limit near the Boolean scheme

Let $P_n^{\otimes k}$ denote the external power with all its row slots kept separate. Let the torus independently scale the columns in each copy, with the same scaling acting on all rows in that copy. Put $D=k(n-1)$ and assume $D\ge2$.

**Theorem.** Over every algebraically closed field there is a punctual standard-graded Gorenstein apolar scheme of length

$$
2^D+q(D-1),\qquad
q=\begin{cases}1&n\ge3,\\2&n=2,\end{cases}
$$

for $P_n^{\otimes k}$ such that every torus-fixed point in its flat orbit closure loses apolarity. Its support is already the common anchor point. For fixed $n\ge2$, the ratio of this length to the Boolean length $2^D$ tends to one as $k$ grows.

**Construction.** Index the $D$ non-anchor labels, one for each pair of a copy and a label $j\ge2$, by $h$. Take the Boolean algebra

$$
A_0=K[z_1,\ldots,z_D]/(z_1^2,\ldots,z_D^2),
\qquad y=z_1\cdots z_D.
$$

Glue $q$ chains $K[w_s]/(w_s^{D+1})$ to $A_0$ by taking their fiber product over the common residue field, and identify the top power $w_s^D$ of each chain with $y$. In the fiber product, elements of positive degree from different factors multiply to zero. The relations $w_s^D-y$ are independent socle elements, so their span is the ideal they generate. Thus the quotient $A$ is local, contains $A_0$, and has length $2^D+q(D-1)$. It is standard graded because all variables have degree one and the identified powers have degree $D$. Its socle is the common line $Ky$. Indeed any element in the maximal ideal with a non-top term in a given factor admits a multiplication in that factor detecting the term in the nondegenerate top-coefficient pairing. Products from the other factors vanish under this multiplication. Thus the only terms annihilated by the whole maximal ideal are the identified top powers, and $A$ is Gorenstein.

Use the common anchor coordinate $1$ in all rows. For label $h$ use $z_h$ in every row of its copy except the last row, where the coordinate is $z_h+w_{s(h)}$. If $n\ge3$ use the one chain for every label. If $n=2$ split the $D=k$ labels into two nonempty groups and assign the two chains to the two groups. These coordinates generate $A$. Let the functional be the coefficient of $y$ in the basis of Boolean monomials together with the chain powers of degrees $1,\ldots,D-1$. In any product of actual row coordinates a chain variable can occur at most once per copy. For $n\ge3$ this gives at most $k<D$ factors from the chain. For $n=2$ each chain occurs in fewer than $D$ copies. Products involving two different chains or involving a chain and a Boolean variable vanish. A product solely from one chain has degree less than $D$ and coefficient zero. Thus actual row-word evaluations are those of the Boolean algebra. They give coefficient one exactly on the permutation tuples. This proves apolarity.

**The orbit closure.** Write $t_h$ for the affine coordinate for label $h$ in its last row. Choose a permutation tuple whose anchors are all in the last rows and denote its coordinate monomial by $M$. For each $h$ also take the repeated-row monomial $R_h=t_h^D$. In $A$ all these monomials evaluate to $y$, since the mixed products of $z_h,w_{s(h)}$ vanish and $z_h^D=0$.

Let $\chi_h$ denote the independent affine torus characters of the non-anchor labels. The weight of $M$ is $\sum_h\chi_h$ and that of $R_h$ is $D\chi_h$. Hence

$$
D\,\operatorname{wt}(M)=\sum_h \operatorname{wt}(R_h).
$$

Consider the fixed polynomial subspace $W=\langle M,R_1,\ldots,R_D\rangle$ inside the anchor chart. Its evaluation has rank one throughout the torus orbit, with projective quotient coordinates $[X_M:X_1:\cdots:X_D]$ satisfying

$$
X_M^{D}=\prod_h X_h .
$$

The rank is at most one in the closure. More explicitly, the whole orbit lies in the closed punctual Hilbert locus of ideals containing the $(D+1)$-st power of the anchor maximal ideal. On this locus the evaluation map from the fixed finite polynomial quotient varies into the tautological quotient bundle. The condition that its restriction to $W$ has rank at most one is closed. On the locus of rank one, the quotient line induces a morphism to $\mathbb P(W^*)$, so its coordinates still satisfy the displayed equation on the orbit closure.

At a torus-fixed scheme, an evaluation of rank one on $W$ must select one of its distinct weight coordinates. The equation excludes the coordinate $X_M$, because the right side is then zero while the left side is nonzero. If evaluation has rank zero, $M$ vanishes as well. Hence $M$ vanishes at every torus-fixed flat limit. For the target tensor its coefficient is one, so none of these limits is apolar.

The same argument applies to a flat orbit closure over a valuation ring, since both the rank condition and the equation for the quotient line are closed. The construction rules out preservation by an unmodified torus-fixed flat limit even on schemes whose lengths are arbitrarily close to the Boolean length.
