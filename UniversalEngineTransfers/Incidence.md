# Simultaneous solution spaces as orthogonality among largest planes on one smooth cubic

Work over an infinite field $k$. A relational system consists of finitely many projective $k$-schemes $X_i$ and finitely many closed subschemes

$$
 R_j\subseteq X_{i_1}\times\cdots\times X_{i_a},\qquad a\ge1.
$$

The arities and the schemes can differ, and types may repeat. A problem uses variables of the indicated types, requires instances of these relations, and may name the same variable several times in a relation. The solution scheme is the intersection of the inverse images of the relations in the product of the variable schemes, with the scheme structure given by the sum of the defining ideals.

**Theorem.** For any such finite system there is one smooth cubic hypersurface in an even-dimensional vector space with its standard symplectic pairing, and finitely many fixed largest planes on it, with the following property. Every problem over this system has an equivalent problem in which all variables are largest planes of that one cubic and the only requirements are

$$
                         U\perp V
$$

between two planes, each totally isotropic and either of which may be fixed. Orthogonality means all pairings vanish. The solution schemes are naturally isomorphic. There is one primary plane per variable, and one additional plane per argument position in each relation occurrence, uniquely determined on solutions. The number of tests is linear in the written list of variables and argument positions. The isomorphisms respect forgetting constraints and variables whenever the resulting problem is a subproblem.

This includes systems of commuting diagrams and simultaneous equalizers of morphisms between projective schemes, by using their closed graphs. It permits empty solution schemes, nonreduced fibers and arbitrary base change. A fixed cubic for all finite problems of a given language differs from selecting a new cubic for each solution scheme.

## Reducing to pairs of distinct types

Keep the primary types $X_i$. For each argument slot of each relation $R_j$ create a private type isomorphic to $R_j$. For a constraint introduce one variable of each of its slot types. Require consecutive slot copies to agree as points of $R_j$. Require each slot variable and its corresponding primary argument to lie on the graph of the projection to that argument. All these graphs are closed because projective schemes are separated.

Each unordered pair of distinct types now needs at most one specified binary relation, with order understood from the types. This works even for a repeated argument, because the slot types are distinct. The new variables constitute a single point of $R_j$ mapping to the tuple of arguments. Such a lift exists exactly on the inverse image defining the constraint, and is unique since a closed immersion is a monomorphism. The argument works on test schemes. Thus no multiplicity or compatibility is lost by the conversion.

## Preparing the pairings

Add two distinct point types $P_i,Q_i$, copies of $\operatorname{Spec} k$, for every non-marker type $i$. Require each of them to pair orthogonally with all of type $i$, and with no other distinct type, including the other marker. Each type will pair orthogonally with itself. Hence two tests against its own markers force exactly membership in type $i$. For unspecified pairs of distinct ordinary types, prescribe the empty relation. With no ordinary types one can simply use one auxiliary point type and ignore it.

Choose projective embeddings of all types in vector spaces $M_i$. Each specified closed relation between different types has finitely many bihomogeneous defining equations on the product. Indeed use the Segre embedding and restrict homogeneous equations from the ambient projective space. We may take a common bidegree $(D,D)$ with $D\ge1$ by multiplying by all monomials necessary to raise both degrees. On each coordinate chart some such multiplier is a unit in the trivialization, so the scheme structure is unchanged. Empty relations use all coordinate products and full ones use no equations.

After replacing all embeddings by their degree-$D$ Veronese embeddings, each relation is therefore cut out by bilinear forms $\beta_{ij,h}$ between the new vector spaces, again called $M_i,M_j$. Take the disjoint union $Z$ of all types in the separate coordinate subspaces of $\mathbb P(M)$ with $M=\bigoplus M_i$. We may enlarge $D$ beforehand so each type has a quadratic presentation by [the Veronese argument](SmoothCubicUniversality.md). Together with the products of coordinates in different summands these equations cut out $Z$ scheme-theoretically, as seen by inverting one nonzero coordinate at a time.

## One form on one cubic

Use [the smooth cubic construction](SmoothCubicUniversality.md) with $Z$, choosing the row count $r$ larger than the number of bilinear equations on any one pair, as well as satisfying the requirements there. The ambient space is

$$
 E=(A\oplus M^r)\oplus C,\qquad \dim C=\dim(A\oplus M^r).
$$

All the largest planes are, in vector notation,

$$
                   W_x=A\oplus(kx)^r,\qquad [x]\in Z .
$$

Here the formula in families uses the tautological line. The identification with $Z$ is an isomorphism of the entire Fano scheme.

On $B=A\oplus M^r$ define an alternating form $\omega$ zero on $A$ against everything and within each $M_i^r$. Order the types. Between $M_i^r$ and $M_j^r$ for $i<j$ set

$$
 \omega(u,v)=\sum_h\beta_{ij,h}(u_h,v_h).
$$

Use its negative transpose for the opposite order. This is alternating in every characteristic. A restriction to two planes of the given types records exactly those equations, since the row slots can be varied separately. In local frames of the tautological lines the nonzero candidate matrix entries are exactly the bilinear equations themselves. In particular the orthogonality ideal on the product is the original ideal, including over nonreduced bases.

Identify $C=B^*$ and put

$$
 \Omega((u,\lambda),(v,\mu))=\omega(u,v)+\lambda(v)-\mu(u).
$$

This is alternating and nondegenerate, by testing first against $(0,\mu)$ and then against $(v,0)$. It restricts to $\omega$ on $B$. A symplectic basis puts it into the standard form, carrying the cubic and the fixed marker planes along. Every largest plane is totally isotropic. Since the type decomposition is open and closed, the two tests with the fixed markers select the intended type scheme-theoretically, even for disconnected test schemes. Now impose the binary tests above. Repetition, restriction to subproblems and arbitrary scalar extensions commute with the resulting identifications by their construction. This proves the theorem.

## One fixed cubic for all affine equations with an open condition

Over $\mathbb Q$ there is a single smooth cubic and a finite list of fixed largest planes that work for every finitely presented affine scheme over $\mathbb Q$ if one also permits the open test of **not** being orthogonal to a specified plane. In families this means the pairing entries generate the unit ideal locally, or equivalently exclusion of the closed orthogonality locus on every geometric fiber.

Take just the primary type $\mathbb P^1$ with coordinates $[X:Z]$, and the following fixed relations. Use unary zero, one and infinity, equality, and the projective closures of the graphs of addition and multiplication on the ordinary affine chart. These graphs may equivalently be imposed by the cross-multiplied homogeneous equations, since only the affine chart will be used for arithmetic. Apply the theorem once. To exclude infinity by one fixed plane, add a private point type and give it the infinity relation with the primary type. Use its plane in the open test.

Clear scalar denominators and express the affine equations by arithmetic gates with zero and one, equating positive and negative parts. Require each scalar plane to lie on the affine chart by the open test. Each gate now defines a unique output by an actual ring equation over every base, and the slot variables are unique too. Projecting away these variables yields the given affine scheme, with the inverse provided by evaluation. A common scalar extension allows coefficients from the extended field if their scalar planes are supplied as additional constants.

The distinction between the two assertions is essential. Closed orthogonality tests alone on largest planes of a fixed cubic always give a projective solution scheme. The open test permits the affine chart without extra solutions at infinity.
