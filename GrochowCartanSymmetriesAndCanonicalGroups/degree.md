# How large a field is forced by a split Cartan?

[Grochow's thesis, Section 4.1.2](https://home.cs.colorado.edu/~jgrochow/grochow-thesis.pdf#page=104) records the possibility of degree $n!$ splitting fields for diagonalizable abelian examples, and asks in the discussion whether the same phenomenon occurs in semisimple matrix Lie algebras. Two quantifiers give two different results.

**Individual elements.** Take a monic polynomial of degree $n\ge2$ over a characteristic-zero field $K$ with Galois group $S_n$. Examples include the polynomial with independent indeterminate coefficients over $\mathbb Q$, by the symmetric rational function theorem. With $M$ its companion matrix the element
$$
              M-\frac{\operatorname{tr} M}{n}I\in\mathfrak{sl}_n(K)
$$
has distinct eigenvalues generating exactly the original splitting field. Every extension diagonalizing this element has degree at least $n!$. It is regular semisimple, and its traceless centralizer is a Cartan, since after adjoining the roots it becomes the entire traceless diagonal algebra. Thus the example occurs even inside a split simple matrix Lie algebra in natural dimension $n$. A different Cartan of this same algebra can already be split over $K$.

**Every choice of split Cartan.** Let $P$ be such a polynomial of degree $m$, let $E=K[X]/P$ and let $L$ be its splitting field. Use
$$
        \mathfrak g=\mathfrak{sl}_2(E)
$$
over $K$ on $E^2$ by restriction of scalars. It has dimension $3m$ in matrices of side $2m$. Its geometric factors are $m$ copies of $\mathfrak{sl}_2$ with Galois action on the embeddings of $E$. In particular it is semisimple and even simple as a Lie algebra over $K$, since a geometric ideal is a sum of factors and the action is transitive. It is not absolutely simple when $m>1$.

For every extension $F/K$ inside a fixed algebraic closure the following are equivalent.

1. The algebra $\mathfrak g_F$ admits a split Cartan.
2. The centroid is split over $F$.
3. $L\subseteq F$.

Indeed the centroid is $E\otimes_K F$. Multiplication by coefficients embeds this algebra in the centroid, and equality follows by extending to the closure, where there is one scalar per simple adjoint summand. The centroid is defined by linear equations, so its dimension is preserved. This proves equivalence of 2 and 3, and splitting the coefficient algebra explicitly gives a split Cartan.

For the other direction, assume a split Cartan is given. Over the closure its roots are the disjoint pairs $\{\alpha_i,-\alpha_i\}$ of the $m$ simple factors. Every root is already a linear form over $F$ by simultaneous split diagonalization of the adjoint action. Each corresponding root space, being a joint kernel, is therefore defined over $F$. Each pair together with its bracket spans exactly its own three-dimensional geometric ideal. All factors are consequently defined over $F$, and their separate projections split the centroid. This also explains the constructive implication. Given a split Cartan with adjoint eigenvalues in hand, one separates the ideals and reads the roots of $P$ as the scalars by which multiplication by $X$ acts on them.

The minimum field degree for a split Cartan in these matrices is therefore exactly $m!$. In side $N=2m$ this is $2^{\Theta(N\log N)}$. Over $\mathbb Q$ examples follow as well by Hilbert irreducibility applied to the generic splitting field, preserving the degree and the distinct roots. Concretely choose a primitive element for the generic splitting field, retain expressions for it in the roots and for the roots in it, and preserve its minimal polynomial's irreducibility and the relevant denominators. For a specialization reference see [Bodin, Dèbes, König and Najib](https://arxiv.org/pdf/2009.07254#page=3).

The second result concerns descent of the whole split Cartan structure. It does not assert that every regular semisimple element of this restriction of scalars has a characteristic polynomial of factorial splitting degree. Nor is a large splitting field by itself a time lower bound in an arithmetic model giving roots as single elements.
