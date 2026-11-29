# Effective classification for finite-spectrum scalar bilinear constraints

Consider finite conjunctions of integer linear equalities and a fixed finite list of relations
\[
R_i(u,v)\quad\Longleftrightarrow\quad u^{\mathsf T}M_i v\in C_i,
\]
where each M_i is a fixed integral matrix and each C_i is a fixed finite set of integers. The tuple coordinates are ordinary integer variables. The output of the bilinear form is hidden. A target set with one element gives a single fixed fiber. Linear equalities can be implemented using equality, the addition relation, and optionally a named unit. The homogeneous version permits only zero right sides.

For each nonzero M_i let g_i be the positive greatest common divisor of its entries. Its attained values are precisely g_iℤ by Smith normal form. The zero matrix attains only zero. Discard empty predicates from the classification, and reject any instance that uses an empty predicate. The rank below is the rational matrix rank.

**Theorem.** With a named integer one, satisfiability is computably enumerable complete if some remaining predicate has rank at least two. Otherwise it is NP-complete if some remaining predicate has rank one, and in P if all have rank zero. Without a named nonzero constant, the same classification holds when at least one remaining predicate excludes zero from its target set. If every remaining predicate admits a zero output, the all-zero assignment solves every instance with no empty predicate. These branches are effective from the matrices and their finite target sets. Any named nonzero integer can replace the named one, since an additive equation with its fixed integer coefficient pins one.

## Multiplication from one usable rank-two form

First fix a scalar p with p²=1. A named one allows p=1. In the homogeneous language, suppose a nonempty predicate R omits zero from C. Choose an attained c∈C with maximal absolute value and a pair (u_0,v_0) with B(u_0,v_0)=c. The allowed atom R(pu_0,pv_0) is exactly the condition c p²∈C. Zero is excluded, and |p|≥2 would give an attained value with larger absolute value. Both p=1 and p=-1 satisfy the atom. The same p can be shared by the whole instance. The integer coordinates of u_0 and v_0 in this atom are coefficients of homogeneous linear forms.

Now choose any nonempty predicate R of rank at least two. Write B for its scalar bilinear form and C for its accepted values. If 0∈C, choose integral directions u_0,u_1,v_0,v_1 with B(u_0,v_0)=a and B(u_1,v_1)=b both nonzero, and both cross terms zero. Such pairs follow from the first two coordinates of a Smith decomposition. The single atom
\[
 R(t b x u_0+t a z u_1,\;y v_0-pv_1)
\]
accepts exactly when xy=pz, upon choosing a fixed positive integer t with |tab|>max_{c'\in C}|c'|. Its scalar form evaluates to tab(xy-pz). Zero is accepted, and a nonzero multiple of tab is outside C.

If 0∉C, fix a pair with c=B(u_0,v_0)∈C. There are integral u_1,v_1 with
\[
 B(u_1,v_0)=B(u_0,v_1)=0,\qquad b=B(u_1,v_1)\ne0.
\]
Over the rationals, split each side into its pivot line and the corresponding kernel. The matrix in these decompositions has one pivot c and the remaining block, which has rank at least one. Clear denominators in a nonzero pair from that block. Then the single atom
\[
 R\big((p+t b z)u_0+t c x u_1,\;p v_0-y v_1\big)
\]
has scalar output c+tbc(pz-xy). Choose t with |tbc|>max_{c'\in C}|c'-c|, so again the atom accepts exactly when xy=pz.

Encode an integer witness a by its coordinate x=pa. Linear addition and zero keep their usual form. A constant a is the additive expression ap, and the multiplication relation becomes xy=pz. Every integer arithmetic circuit can therefore be translated to a conjunction of the allowed atoms using a constant-size gadget per multiplication and additive circuits for binary coefficients. Any satisfying target assignment transports to an integer arithmetic assignment by x↦px. The Davis–Putnam–Robinson–Matiyasevich theorem gives computable-enumerability hardness. Satisfaction is computably enumerable by enumeration of integer tuples and direct checking. No observable bilinear output or variable coefficient on a predicate value is needed. [Matiyasevich, *The Diophantineness of Enumerable Sets*](https://www.mathnet.ru/eng/dan35274)

## The effective decidable side

If M has rank one, Smith normal form writes B(u,v)=g\,\ell(u)m(v) for integer linear forms ℓ,m and a nonzero integer g. For zero output use the disjunction ℓ(u)=0 or m(v)=0. For an attained nonzero target c, factor the fixed integer c/g: each signed divisor d gives the linear branch ℓ(u)=d and m(v)=(c/g)/d. The union over the fixed target set is a finite union of systems of linear equations. Guess one branch per atom and test the resulting linear integer system in polynomial time. Empty or universal rank-zero predicates add only immediate rejection or no condition, so the case containing only rank zero is in P. [Kannan–Bachem, polynomial Smith and Hermite normal forms](https://doi.org/10.1137/0208040) · [Bodirsky–Martin–Mamino–Mottet, *The Complexity of Disjunctive Linear Diophantine Constraints*](https://doi.org/10.4230/LIPIcs.MFCS.2018.33)

When p is available, any nonempty rank-one predicate supplies the finite Boolean domain {0,p}. If 0∈C, choose a pair with nonzero scalar output b and a fixed t large enough that |tb|>max_{c'\in C}|c'|. Then R(t x u_0,(x-p)v_0) holds exactly when x(x-p)=0. If 0∉C choose the attained c of largest absolute value as above. Then R((2x-p)u_0,(2x-p)v_0) holds exactly when (2x-p)²=1, hence x∈{0,p}. Use these Boolean restrictions and the linear equality x+y+z=p to implement positive one-in-three satisfiability. This proves NP-hardness, and the branch algorithm proves membership in NP. Finally, without p or any predicate that omits zero, every nonempty nonlinear predicate and every homogeneous equality admits the same all-zero assignment. [Schaefer, *The Complexity of Satisfiability Problems*](https://doi.org/10.1145/800133.804350)

For example, scalar output 0 of x_1 y_1 is NP-complete with one named, while scalar output 0 of x_1 y_1+2x_2y_2 is already computably enumerable complete. The latter remains complete with either fixed nonzero output 3 or allowed outputs {3,7}. Without named constants, the zero-output examples both admit the all-zero solution. Adding the rank-one atom xy∈{1} calibrates the sign, restoring the respective NP-complete and computably enumerable complete cases.

## Additional fixed modular restrictions

With a named one, the hard arm is stable when a nonempty atom also imposes arbitrary fixed periodic conditions on its input coordinates. More precisely, suppose one relation requires B(u,v)=c and membership of (u,v) in a fixed subset of residue classes modulo a positive integer M. The periodic conditions may include polynomial congruences, since those depend only on the residues. If B has rank at least two and the relation is nonempty, one atom again defines multiplication by additive substitution.

Fix an allowed pair (u_0,v_0). Ensure β(-,v_0) is nonzero for β=B. If the pair has only its left slot nonradical, interchange the slots and transpose the matrix. If both slots are radical, change v_0 by M times a nonradical integer vector. This keeps the residue classes and the value zero. Choose an integral v_1 whose induced functional is independent of β(-,v_0). Choose u_2 in the kernel of β(-,v_1) with a=β(u_2,v_0)≠0. Choose u_1 with b=β(u_1,v_1)≠0. Such choices follow from independence over ℚ by clearing denominators. Define
\[
 z'=\beta(u_1,v_0)x+\beta(u_0,v_1)y+Mabz,\qquad
 u=u_0+M(a x u_1-z'u_2),\qquad v=v_0+Mayv_1.
\]
Their residue condition holds identically. Expanding the scalar output yields c+M²a²b(xy-z). Thus the exact scalar test accepts precisely xy=z. This claim assumes a satisfying base pair exists, and does not require the atom to reveal which residue class it accepts.

## Vector-output limits and attribution

There is also a decidable vector-output class. Suppose a change of rational output coordinates makes each observed component a rank-one or zero scalar form, and the atom requires a fixed full output vector. Each component condition then reduces to a finite disjunction of linear equations as above, after clearing denominators. Intersect their conditions to get the same NP upper bound for a fixed language. For example the full outer-product map (u,v)↦uvᵀ has decidable fixed joint fibers in this sense. Yet a scalar observation of that map, such as its trace on two-dimensional vectors, has rank two and gives a hard scalar-fiber language. Rank of one scalar contraction alone therefore cannot classify the joint vector predicate.

Manin's bilinear systems allow sums of values with arbitrary integer coefficients in an equation. Garreta, Miasnikov and Ovchinnikov interpret scalar rings from richer multi-sorted bilinear structures. The result here concerns a smaller observational interface with a finite accepted list and no access to output values as variables. Its proof uses an explicit one-atom multiplication gadget and classifies the rank-one and the homogeneous unpinned cases. The linear-disjunction algorithm, Boolean complexity result, and arithmetic undecidability are prior ingredients. A targeted search found no matching classification for this precise interface. Publication priority remains unverified. [Manin, *Rational Homotopy Type and Computability*, §7](https://arxiv.org/abs/2007.10632) · [Garreta–Miasnikov–Ovchinnikov, *Studying the Diophantine Problem in Finitely Generated Rings and Algebras via Bilinear Maps*](https://arxiv.org/abs/1805.02573)

This is a written proof. Lean verification remains open.
