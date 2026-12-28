# A split Cartan obstruction over number fields

## Result

[Grochow's thesis, Questions 4.9.2 and 4.9.3](https://home.cs.colorado.edu/~jgrochow/grochow-thesis.pdf#page=150) distinguishes finding a split Cartan subalgebra from separating eigenvalues. The computational convention in [Section 4.1.2](https://home.cs.colorado.edu/~jgrochow/grochow-thesis.pdf#page=104) uses field operations with univariate factoring. Even on promised split input, factoring does not in general suffice for a bounded field algorithm over a number field.

**Theorem.** Fix a number field $K$. Use field arithmetic, equality, finitely many fixed ground-field constants and an oracle returning all monic irreducible factors over $K$ of a polynomial in one variable, with multiplicities. Factor order is arbitrary. There is no deterministic algorithm with a step bound depending only on the matrix dimensions and number of input matrices for any of the following tasks.

1. Return a basis over $K$ of a split Cartan subalgebra of a split simple Lie algebra of type $A_1$ given by three $4\times4$ matrices over $K$.
2. Decide if a specified matrix form of $\mathfrak{sl}_2$ is conjugate over $K$ to the split left-regular copy.
3. Decide linear or affine equivalence over $K$ to the determinant of size two.

The first assertion is a promised search result. In the last two tasks both split and nonsplit inputs are used. The same obstruction applies to producing an actual conjugator or determinant equivalence on split instances. One may also permit arithmetic in explicitly constructed finite extensions with the analogous factoring calls. Uniform bounded-time algorithms using only finitely many random bits with bounded two-sided error cannot distinguish the two decision cases either, under the same arbitrary-order convention.

These are fixed-format lower bounds in the field model, already over $\mathbb Q$. They say nothing against bit algorithms whose work grows with coefficient height or which inspect the representation of a rational number. The Cartan problem uses a general matrix representation of an abstractly split classical algebra. If the matrices are promised to span the standard $\mathfrak{sl}_2$ in its natural two-dimensional representation, the diagonal subalgebra is available immediately.

## 1. Two families with the same finite factoring behavior

Choose a finite place of $K$ of odd residue characteristic. Choose $a\in K^\times$ a unit there with nonsquare residue and $b\in K^\times$ of valuation one. Such elements follow by lifting a residue class and taking an element of the prime ideal outside its square. Write
$$
 D_t=K\langle i,j\rangle/(i^2=a,\ j^2=t,\ ji=-ij),\qquad
 N_t=x_0^2-a x_1^2-t(x_2^2-a x_3^2)
$$
for $t\ne0$. Quaternion conjugation gives this norm. A nonzero $u^2-av^2$ has even valuation, as follows by removing a common power of a uniformizer and reducing. In particular $a$ is nonsquare and $b$ is not a norm from $K(\sqrt a)$.

For $c=1$ and $c=b$ consider the substitutions
$$
                 t=c(X^2-aY^2).
$$
At ground-field values with $t\ne0$, the first family consists of split algebras. When $t=z\bar z$, represent $i$ by multiplication by $\sqrt a$ and $j$ by $w\mapsto z\bar w$ on the two-dimensional space $K(\sqrt a)$. Multiplications and multiplications followed by conjugation give four independent dimensions, yielding $M_2(K)$. Its determinant is $N_t$, by the two conjugate coordinates after scalar extension. In the second family $t$ has odd valuation, so $N_t$ is anisotropic by parity. Every nonzero element has inverse given by its conjugate divided by its norm. The algebra is division.

**Specialization lemma.** Given finitely many irreducible univariate polynomials over $K(T)$ and finitely many nonzero rational functions there, each family contains a specialization preserving irreducibility, degrees and nonvanishing, avoiding all specified poles.

Indeed the inclusion $K(T)\subseteq K(X,Y)$ given by either substitution is regular. Its generic fibre $X^2-aY^2=T/c$ is geometrically integral, since over an algebraic closure of $K(T)$ it has equation $UV=T/c\ne0$. Thus finite algebraic extensions of $K(T)$ remain fields of the same degree after this base change. In particular the univariate polynomials remain irreducible.

Apply simultaneous Hilbert irreducibility over the number field to the variables $X,Y$, avoiding the finite list of closed exceptional sets. For the specialization theorem see [Bodin, Dèbes, König and Najib, Section 1](https://arxiv.org/pdf/2009.07254#page=3). This proves the lemma. In particular it does not require a claim that all rational points split the same algebra.

## 2. What a bounded transcript can observe

Run a proposed algorithm formally on $T$ over $K(T)$ to its fixed time cap. Supply exact factorizations in this field in any one order. All registers are rational functions of $T$. Retain the nonzero denominators and the nonzero quantities whose vanishing was tested, and all the irreducible factors returned. Retain leading coefficients, discriminants of distinct irreducible factors and resultants between different factors as necessary to preserve the factorization pattern. Identities already hold under every specialization avoiding poles. By the lemma there is a split specialization and a division specialization on which every test has the same answer and every oracle output specializes correctly. Repeated requests may use a consistent order, retaining a nonzero coefficient difference whenever necessary to keep different requests distinct.

For the finite-extension version put the finitely many algebraic elements used along the run, including all roots of the queried nonzero polynomials, in a single finite Galois extension $L/K(T)$. Choose a primitive element. Retain its irreducible minimal polynomial and the nonvanishing conditions for all coordinate descriptions and all distinct conjugates. The specialized algebra remains a field of full degree. The automorphisms, expressed on the primitive element, still act distinctly and satisfy the same multiplication table, hence form its full Galois group. For each intermediate field retain a basis with a nonzero coordinate minor and the multiplication and generator identities. The degrees and the subgroups fixing the named elements then persist. In particular the orbits on the roots over each intermediate field are unchanged, which preserves factorization there too. A value required to lie in the ground field can specialize into it only if it was generically fixed by the whole group, after excluding zeros of nonzero conjugate differences by their norms.

A bound guaranteed only on the promised ground-field inputs suffices. If the formal transcript fails to finish, its capped prefix specializes to a promised split execution with the same failure. Undefined operations are handled at their first occurrence. For a bounded number of random bits take the finite union of the data for all tapes before applying the lemma. The two decision distributions then agree.

## 3. Applying the lemma

Use the matrices of left multiplication by $i,j,ij$ in the basis $1,i,j,ij$. They span the trace-zero Lie algebra under the commutator. After splitting, this is $\mathfrak{sl}_2$ acting on the two columns of $M_2$. Its associative envelope with the identity is precisely the regular algebra $D_t$. Conjugacy to the split model would identify those envelopes. This proves the claim about decision for matrix Lie algebras by the two specializations. For the norm forms, an invertible affine or linear change of variables preserves the number of rational zeros up to bijection. The split determinant has nonzero singular matrices as well as zero, whereas the anisotropic norm has a single zero. The same two specializations prove the third assertion.

For the promised search problem, a nonzero element $u$ of a split Cartan line has $u^2=\lambda^2 1$ with $\lambda\in K^\times$. Indeed in the split two-by-two model it is traceless with eigenvalues $\lambda,-\lambda$ and its adjoint eigenvalues are $0,\pm2\lambda$. Thus even if split is defined using the adjoint action, the element gives nonzero zero divisors $u-\lambda$ and $u+\lambda$. A division algebra has no such line. A candidate output can be checked on either specialization by testing that it is one nonzero traceless element with nonzero scalar square which is a square in $K$. This is a field calculation with one univariate factorization. Append this verification to the capped algorithm and reject any invalid output. It distinguishes the two specializations, a contradiction. Verification of a returned conjugator or determinant transformation is even direct by multiplying the fixed-size matrices or comparing coefficients.

The obstruction persists for every fixed even degree $2m$. Replace $D_t$ by $M_m(D_t)$ and take its trace-zero Lie algebra in the regular representation, using the sum of the scalar parts of the diagonal entries as trace up to a factor two. The envelope is again the full algebra. In the split case the common eigenspaces of a split Cartan under left multiplication give minimal right ideals of dimension $2m$ over $K$. To see this, the split Cartan in the natural representation is simultaneously diagonalizable with distinct joint weights, and left multiplication acts independently on the $2m$ columns.
If split is defined by the adjoint action, diagonalize first over the algebraic closure. All weight differences are in $K$ and the sum is zero, so each weight is in $K$ as well. Conversely in the division case a nonzero matrix generates a right ideal of dimension at least $4m$, by taking any nonzero column and independently putting its right multiples into each column. One can test the alleged simultaneous eigenspaces by successive univariate factorizations and intersections of kernels, and verify the right ideal and dimension directly. Thus the obstruction occurs at arbitrarily large ranks.

This gives a negative answer to the number-field split-Cartan question in the stated field model. It also distinguishes finding the split Cartan over the ground field from diagonalizing matrices already known to have all their eigenvalues there. Nothing here excludes a method specific to finite fields, a real-closed-field algorithm, or a procedure using a stronger oracle for rational points.
