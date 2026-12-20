# From linear rank inequalities to quotients of zeta functions

The [Rubinstein group’s account of the Alpöge–Anonymous–Claude work, Statements 2 and 3](https://math.uwaterloo.ca/~mrubinst/alpoge_41_statements/) describes Dedekind's conjecture, a compositum formula and Artin holomorphy. Here we take **Artin holomorphy as an input** for the relevant nontrivial constituents. Under this input the two field formulas are direct dimension inequalities. This implication is classical in character form. We extend the same argument to an entire class of inequalities, including a four-field formula. No proof of the Artin input is claimed here.

Let $E/k$ be finite Galois with group $G$, and $K_i$ intermediate fields. For a representation $V$ put
$$
             U(K)=V^{\operatorname{Gal}(E/K)} .
$$
One has $U(K\cap M)=U(K)\cap U(M)$ because the subgroups generate the subgroup fixing the intersection. One also has $U(K)+U(M)\subseteq U(KM)$, with equality unnecessary.

**Transfer rule.** For integers $a_i$ with $\sum a_i=0$, the product $\prod_i\zeta_{K_i}^{a_i}$ is entire under the stated input whenever $\sum_i a_i\dim U(K_i)\ge0$ for every irreducible $V$. Indeed Frobenius reciprocity identifies those dimensions with the multiplicities in the respective permutation representations. By Artin induction formalism for induced trivial characters the zeta product is the product of irreducible Artin functions to those summed multiplicities. The trivial factor cancels. Only constituents with strictly positive exponents need holomorphy. If they are all induced from one-dimensional characters, ordinary Hecke theory already suffices.

For $K\subseteq M$ this gives $\zeta_M/\zeta_K$. For arbitrary $K,M$ the dimension formula gives
$$
               \frac{\zeta_{KM}\zeta_{K\cap M}}{\zeta_K\zeta_M}.
$$
Take Galois closures to remove any normality restriction on the displayed fields. More generally let $c_S$ be integral coefficients on nonempty subsets of $[n]$ summing to zero. If $\sum_S c_S\dim(\sum_{i\in S}L_i)\ge0$ for all complex subspace arrangements, then
$$
              \prod_{S\ne\varnothing}
                    \zeta_{\bigcap_{i\in S}K_i}^{-c_S}
$$
is entire under the same input. Apply the inequality to $L_i=U(K_i)^\perp$ and cancel the ambient dimension.

**Four fields.** Write $\zeta_{AB}$ in this paragraph for the zeta function of $A\cap B$, and likewise with more indices. The Ingleton inequality gives the quotient
$$
       \frac{\zeta_A\zeta_B\zeta_{CD}\zeta_{ABC}\zeta_{ABD}}
            {\zeta_{AB}\zeta_{AC}\zeta_{AD}\zeta_{BC}\zeta_{BD}} .
$$
For completeness, for subspaces denoted by the same letters let $I(A,B\mid C)$ be the dimension of the intersection of the images of $A,B$ modulo $C$. Put $J=A\cap B$. The map from $J$ to the pair of intersections modulo $C$ and modulo $D$ has kernel contained in $C\cap D$. Hence
$$
      I(A,B\mid C)+I(A,B\mid D)+\dim(C\cap D)\ge\dim J .
$$
Expanding by the dimension formula gives the five positive and five negative sum ranks needed for the displayed quotient. This also explains why replacing intersections throughout by composita would require a separate proof.

The same calculation works at each point of the complex plane. Under Artin holomorphy the order of each zeta function there, after removing the common trivial factor, is a nonnegative integral combination of the fixed-space dimensions. Thus every balanced inequality above constrains zero multiplicities, even at common zeros. For an abelian ambient extension all these conclusions are unconditional by the one-dimensional case.

