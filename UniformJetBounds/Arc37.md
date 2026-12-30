# Plane test algebras and the order of a map to a hypersurface cone

Let $k$ be algebraically closed of characteristic zero. Let $f$ be homogeneous of degree $d\ge 2$ in $n$ variables and suppose the projective hypersurface is smooth. Put $p=d-1$. Let $A$ be **any** finite local $k$-algebra of embedding dimension at most two, residue field $k$ and length $L$. We study the polynomial map
$$
 F: A^n\longrightarrow A,\qquad x\longmapsto f(x).
$$

**Theorem.** On every fibre of $F$, the locus in $\mathfrak m_A^n$ has dimension at most
$$
 (n-1)L-\big(n-2p^2-1\big)-(p^2-1)
$$
if $n\ge 2p^2+2$. More precisely, for any integer $a\ge 1$ the part with $x\in (\mathfrak m_A^a)^n$ and at least one entry outside $\mathfrak m_A^{a+1}$ has dimension strictly below $(n-1)L$ whenever
$$
             n\ge 4+\frac{2a(p^2-1)}{a+1}.                 \tag{1}
$$


Thus at $n\ge 2(d-1)^2+2$ all these generalized jet schemes of the cone are integral complete intersections of the expected dimension and are normal for $d\ge3$. For **every smooth projective cubic in nine variables** the integral complete intersection assertion holds for every such algebra of length below $189$. More generally it holds at any $n\ge4$ if (1) holds for each positive $a$ satisfying $n\binom{a+1}{2}\le L$.

This improves the sufficient bound $2(d-1)^2+4$ of [the two-projection argument](../GeneralizedJetDimensions/ConeJets.md) in the plane. It uses the variation of integral closures in place of two unconstrained controlling coordinates. The target of [Mustaţă, Question 5.10](https://arxiv.org/abs/1404.7731) for two iterations starts at $d^2$. The theorem leaves a gap in arbitrary length for $d>2$.

## 1. The cost of varying an integral closure

Use $S=k[[u,v]]$ and write $A=S/I_0$. All arguments may be performed over algebraically closed extension fields. Write $\ell$ for length. For a proper primary ideal $K$ supported at the origin and integrally closed, let $h=\ell(S/K)$ and $e=e(K)$ be its Hilbert–Samuel multiplicity.

**Lemma.** The coefficients specifying $K$ in a Grassmannian of truncated ideals have transcendence degree at most $2h-e-1$ over $k$.

First, arbitrary ideals of colength $e$ supported at zero vary in dimension at most $e-1$. A basis of the quotient gives commuting nilpotent matrices of size $e$ and a cyclic vector. Fix the Jordan type of the first matrix, with centralizer of dimension $z$. Its orbit has dimension $e^2-z$. The second matrix belongs to the centralizer with trace zero, of dimension $z-1$ since the identity has nonzero trace. The cyclic vector contributes at most $e$. Subtract $e^2$ for the choices of basis. The ideal is recovered as the kernel of evaluation on the vector, so this bounds the dimension of the ideals. There are finitely many Jordan types.

Now choose $N>\max(e,h)$ and let $M=\ell(S/\mathfrak m^N)$ for $\mathfrak m=(u,v)$. Take two elements independently generic modulo $\mathfrak m^N$ in $K$, over a field defining $K$. Their lifts generate a reduction $P$ of $K$. Indeed general pairs of linear combinations of minimal generators give a homogeneous system of parameters on the special fibre of the Rees algebra by linear Noether normalization, since its dimension is two. Nakayama then gives $K^{j+1}=PK^j$ for large $j$. The generic truncations have generic classes modulo $\mathfrak m K$ since $\mathfrak m^N\subseteq\mathfrak m K$. Thus $\overline P=K$ and $\ell(S/P)=e$ by the regular sequence formula for parameter ideals and invariance of multiplicity under reduction.

The pair determines $P$ because every ideal of colength $e$ contains $\mathfrak m^e$. Hence it determines $K$ as well. More explicitly every field automorphism of a sufficiently large algebraically closed overfield fixing the pair fixes the row-reduced matrix of $K$ modulo $\mathfrak m^N$ by invariance of integral dependence. If $t$ is the transcendence degree of that matrix, the pair therefore contributes $t+2(M-h)$ parameters. But it lies in a colength-$e$ ideal varying in dimension at most $e-1$, giving
$$
 t+2(M-h)\le e-1+2(M-e).
$$
This proves the lemma.

## 2. The differential with the ideal fixed

Take a geometric generic point $x$ of a component of the locus being bounded and use the corresponding extension field throughout. Put
$$
 I=I_0+(x_i)_i,\qquad K=\overline I,\qquad J=I_0+(\partial_i f(x))_i
$$
in $S$, using any lifts. Then $e(J)\le p^2 e$. Indeed the partials have no common projective zero by Euler's identity. Their degree-$p$ ideal in the polynomial ring contains every form of sufficiently large degree. By repeated division into homogeneous multiples of these partials, its $j$th power contains all forms of degree at least $pj+C$ for a fixed $C$. Substitution gives $I^{pj+C}\subseteq J^j$, since a product with $i<j$ factors from $I_0$ still has at least $p(j-i)+C$ remaining factors. Compare leading coefficients in the length polynomials, using $e(I)=e(K)$.

Over a field defining $K$, impose $F(x)=b$ with fixed $b\in A$ on the vector space $(K/I_0)^n$. Its differential has image $(KJ+I_0)/I_0$. Choose a two-generator reduction $Q$ of $J$. Then
$$
 \ell(S/(KJ+I_0))\le\ell(S/KQ)
 =\ell(S/Q)+\ell(Q/KQ)\le p^2 e+2h.
$$
Here $I_0$ is retained in the image formula even when the reduction does not contain it. The tangent-space bound on the fibre gives at most $n(L-h)-L+p^2e+2h$ parameters over the field defining $K$. Adding the lemma shows the saving below $(n-1)L$ is at least
$$
               1+(n-4)h-(p^2-1)e.                       \tag{2}
$$

## 3. Order and consequences

For completeness the plane ideal inequalities needed here follow from the Hoskin–Deligne formula, recalled in [D'Cruz, Integral closedness of MI and the formula of Hoskin and Deligne for finitely supported complete ideals](https://arxiv.org/abs/math/0603211). For the multiplicities $b_i$ of the successive base points, including the origin, one has
$$
 2h=\sum_i(b_i^2+b_i),\qquad e=\sum_i b_i^2.
$$
The second equality also follows by applying the length formula to powers, since products of complete ideals in the regular plane are complete and the orders multiply by the power exponent. The $b_i$ are at most the initial order $b_0$ since on blowing up a point of order $b$ the transformed system restricts on the exceptional line to forms of degree $b$, at least one nonzero. Thus $e\le 2h-1$ and $e\le 2b_0 h/(b_0+1)$. Using the first bound in (2) yields the uniform claim since $h\ge1$. For maps of exact order $a$, $b_0\le a$, so the second yields (1).

For the length criterion let $b=\min(a,\operatorname{ord}I_0)$. Integral closure preserves order by the order valuation, so $b_0=b$. All coordinates lie in $\mathfrak m_A^b$, which has codimension exactly $\binom{b+1}{2}$ since $I_0\subseteq\mathfrak m^b$. Thus if $n\binom{b+1}{2}>L$ strict dimension follows directly. Otherwise apply (2) and the numerical inequality (1) at $b$. The zero tuple separately has dimension zero. For $d=3,n=9$ the inequality holds through $b=5$, and $9\binom{7}{2}=189$.

Finally the zero fibre over the smooth punctured cone is irreducible and smooth of dimension $(n-1)L$ by étale coordinates and irreducibility of the cone. Smoothness of the projective hypersurface implies irreducibility here by projective intersection. There are $L$ scalar equations, so every component meets this open by the strict bound over the origin. Expected codimension gives a complete intersection, generically reduced and hence reduced. A saving of at least two gives normality by Serre's criterion.
