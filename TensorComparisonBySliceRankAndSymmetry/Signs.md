# Detecting simultaneous signs by bounded projections

## 1. The lemma

Work over a finite field of odd characteristic. Let $X$ be a geometric transporter, empty or a torsor under a linear algebraic group $G$ acting on the right, all defined over the ground field. Use reduced groups. There is a homomorphism from $G$ to an algebraic group $H$ of dimension at most a constant $b$, with kernel $K$ and $L_*=K^\circ$. Write $F$ for Frobenius.

Suppose a subgroup of $K/L_*$ on geometric points is identified Frobenius-equivariantly with
$$
                      N=W_0^\perp\subseteq V=\mathbb F_2^I
$$
for a permutation action of $F$ on $I$ and a specified bounded-dimensional space $W_0\subseteq V^*$ of fixed functionals. For $W\supseteq W_0$ write $L_W$ for the inverse image of $W^\perp\subseteq N$ in $K$. Suppose for the bounded-dimensional Frobenius-stable spaces $W$ used below we have fixed-variable affine models $Y_W$ over the ground field with polynomial-size dense equations. Require the following properties.

1. The geometric connected components of $Y_W$ correspond Frobenius-equivariantly to the $W^\perp$-orbits on the geometric components of $X$, using the action through $K/L_*$.
2. There is a map $Y_W\to Y_{W_0}$ given by forgetting coordinates, inducing the natural quotient on components.

[The odd-characteristic comparison proof](Odd.md) constructs these models. They need not have rational points above all rational components.

**Lemma.** One can decide whether $X$ has a Frobenius-fixed geometric component using only polynomially many models with
$$
                       \dim W\le\dim W_0+b+1.
$$
All the added rows can be chosen fixed modulo $W_0$ and of period dividing two. The procedure takes deterministic polynomial time with finite-field factorization, given these models and permutation data. In fact it also gives the number of fixed geometric components of $X$.

## 2. Small stabilizers on the component set

Write $\mathcal C$ for the geometric components of $X$. The action of $N$ on each orbit has a stabilizer of dimension at most $b$ over $\mathbb F_2$. Indeed, given a point of $X$, its component is its translate by $G^\circ$, so the stabilizer is
$$
                      S=N\cap (G/L_*)^\circ.
$$
Here we have used that $L_*$ is connected normal in $G$, hence quotienting by it preserves components. The quotient $G/L_*$ has dimension at most $b$ since the remaining kernel is finite. Conjugation by its identity component acts trivially on the finite normal group $K/L_*$. Hence $S$ is central in that connected group. Its elements are semisimple because two is prime to the characteristic. All central semisimple elements of a connected linear algebraic group lie in any chosen maximal torus. Indeed each lies in some maximal torus, and conjugacy and centrality give the assertion. A torus of dimension at most $b$ has at most $2^b$ elements of order dividing two. These standard structural facts and existence of the linear algebraic group quotient may be found in [Milne, Algebraic Groups](https://www.jmilne.org/math/Books/iAG2022.pdf).

This is where the bound on the **exterior** group matters. The number of signs and the dimensions of the classical factors of the strict group may grow without bound.

## 3. A fixed component downstairs

Take a Frobenius-fixed component of $Y_{W_0}$. Above it the set of components of $X$ is a single $N$-orbit. Choose any origin in this orbit for the argument alone. The orbit is $N/S$, and Frobenius acts by
$$
                          x+S\longmapsto a+Fx+S
$$
for some $a\in N$. The subgroup $S$ is Frobenius stable. There is a fixed component above the chosen one exactly when
$$
                           a\in S+(F-1)N .                         \tag{1}
$$
Neither the origin nor $a$ nor $S$ will be supplied to the algorithm.

Compute a basis $w_1,\ldots,w_d$ for the dual of $N/(F-1)N$, lifting its elements arbitrarily to $V^*$. This is binary linear algebra on the specified permutation and subspace. The lift satisfies $Fw_i-w_i\in W_0$ under the dual action. Since $W_0$ is pointwise fixed in characteristic two **as a sign vector space**, $F^2w_i=w_i$. For a subset $J$ of indices put $W_J=W_0+\langle w_j:j\in J\rangle$. This space is Frobenius-stable, and $W_J^\perp$ inside $N$ contains $(F-1)N$.

Identify $N/(F-1)N$ with $\mathbb F_2^d$ by these coordinates. Denote the images of $S,a$ by $S',a'$. In the fiber of the component set of $Y_{W_J}$ over the chosen base component, Frobenius acts by translation on the quotient
$$
                           \mathbb F_2^J/\operatorname{pr}_J S'
$$
by $\operatorname{pr}_J a'$. Thus a fixed component exists in this fiber exactly when the projection of $a'$ agrees with the projection of a vector of $S'$. On success the number of fixed components is $2^{|J|-\dim \operatorname{pr}_J S'}$.

Check every $J$ of size at most $b+1$. These tests are jointly sufficient. Indeed if $t=\dim S'\le b$, some $t$ coordinates determine a vector in $S'$ uniquely, by choosing pivot columns in a basis matrix. Agreement on those $t$ coordinates forces one candidate. Failure to agree anywhere else is detected by adjoining that one coordinate. This argument includes $t=0$ and $d=0$ with the empty projection. Thus the tests decide (1). They also recover $t$ on success as the maximum projected dimension from the fiber counts. The number of fixed components of $X$ in this orbit is then
$$
                     |\ker(F-1:N/S\to N/S)|=2^{d-t}.
$$
Indeed kernel and cokernel of a linear endomorphism of a finite space have equal cardinality, and the cokernel here is $N/(S+(F-1)N)$.

## 4. Executing the tests

Use the [component algebra theorem](../DeterministicSliceComparisonAndGeometricComponents/Components.md) on $Y_{W_0}$. It provides the finite étale algebra of geometric component functions with bounded polynomial representatives in the coordinate ring. Split that algebra over the base field by successive factorizations of minimal polynomials of its generators. Each field factor of degree one gives one fixed geometric component. Isolate that component by imposing on its idempotent the value one.

For each such idempotent pull this single equation back under coordinate forgetting to every required $Y_{W_J}$. The result is open and closed in the geometric set, so its fixed component count from the same theorem is exactly the fiber count required in Section 3. All these operations take place in bounded dimension, with polynomial degrees and polynomially many systems for fixed $b$ and fixed bound on $\dim W_0$. Add the counts from passing base components, giving zero for a failed orbit or if there are no fixed base components. A fixed component upstairs always maps to a fixed one downstairs.

The number of components upstairs can be exponential. The algorithm only constructs the binary exponent and the resulting binary integer, whose length is polynomial. Factoring can use uniquely checked sorted lists. This proves the lemma.

