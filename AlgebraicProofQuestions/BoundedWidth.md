# Bounded-width CNFs with a size–degree tradeoff in IPS

This gives a propositional case of the nontrivial separation requested in [Grochow and Pitassi, Question 7.2](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=40). Use binary arithmetic circuits over any field of characteristic different from two. The degree is the total degree in variables and placeholders before substitution. Use the product of the falsifying literal indicators for each clause. The result holds whether or not one also includes the Boolean axioms.

**Theorem.** For every fixed $k\ge2$ there are unsatisfiable CNFs on $n$ variables of width at most $\max(2k,66)$, with $\Theta_k(n^k)$ clauses, and an absolute constant $c>0$ such that

- a degree-one IPS certificate has size $O_k(n^k)$,
- every IPS certificate of degree at most $cn$ has size $\Omega_k(n^k)$, even allowing nonlinear dependence on placeholders,
- a certificate of degree $\Theta(n)$ has size $O_k(n)$.

Thus the ratio can be any fixed polynomial order from below as a function of variable count. This is a polynomial gap with an explicitly large clause list. The cutoff $cn$ is below $n$. The result does not address the special cutoff $n$ for CNFs in the question. A [different tradeoff](SizeDegree.md) uses that cutoff for general polynomial systems.

## 1. Many necessary inputs at degree one

Take $k$ separate paths of Boolean variables, each with $m$ internal positions, left endpoint fixed to one and right endpoint to zero. For a step from $u$ to $v$ take the two indicators

$$
u(1-v),\qquad (1-u)v.
$$

At the ends substitute the fixed bits and discard identically zero indicators. The sum of the first indicators minus the sum of the second indicators is one by telescoping, as a formal identity. Multiply these identities for the $k$ paths. For each choice of one indicator per path include the clause whose violation polynomial is their product. This is a clause of width at most $2k$ on distinct variables. The signed sum of its placeholders over all choices gives a degree-one certificate.

There are $(m+1)^k$ distinguished clauses using only downward steps. For each, choose the assignment on each path with a single drop at the indicated position. The specified clause is the only violated clause, even if Boolean axioms are added.

## 2. A short proof requiring high degree

We give the details of a parity argument to specify the degree bound for arbitrary IPS certificates. For all large $m$ take a connected bipartite graph with $m$ vertices per side, degrees between two and 66, such that deleting at most $m/8$ vertices leaves a component of more than $m$ vertices. One existence proof is in [the bipartite base construction, §4](../GraphAndTensorQuestions/Neighborhoods.md). Briefly, take an alternating Hamilton cycle and 64 independent uniform perfect matchings, suppressing repetitions. For a partition $U,W,Z$ with $2m/5\le|U|\le m$ and $|Z|\le m/8$, at least $m/5$ vertices of $U$ on one side face at least $3m/8$ vertices of $W$ on the other. The probability of no matching edge across is at most $(5/8)^{64m/5}$ by sampling without replacement. A union bound over $3^{2m}$ partitions suffices, since components of size below $2m/5$ could be accumulated until reaching that threshold if there were no larger component.

On each edge $e$ take a bit $x_e$ and put $s_e=1-2x_e$. Assign vertex signs $\sigma_v$ with product $-1$. At each vertex forbid each local bit pattern failing

$$
\prod_{e\ni v}s_e=\sigma_v .
$$

These are the usual Tseitin clauses. For each edge also introduce a copy $x'_e$ and the two clauses equating the copy with $x_e$.

Write $L_v=\sigma_v\prod_{e\ni v}s_e$. Each $1-L_v$ is exactly twice the sum of the local violation polynomials, since both expressions are multilinear and agree on bits. Also

$$
1-s_e^2=4x_e(1-x_e)
=4\big((1-x_e)x_e(1-x'_e)+x_e x'_e(1-x_e)\big).
$$

This gives a linear combination of the two equality violations. Now $\prod_v L_v=-\prod_e s_e^2$, so

$$
2=(1-\prod_v L_v)+(1-\prod_e s_e^2).
$$

For each product use $1-\prod_i a_i=\sum_i(1-a_i)\prod_{j<i}a_j$ and replace each local difference by its placeholder expression. Dividing by two gives a certificate. Sharing successive prefix products gives linear circuit size and at most linear degree. All constants here are independent of $m$.

### Degree lower bound

Set all copies equal to their originals and their equation placeholders to zero. Change variables to the $s_e$ and work modulo $s_e^2=1$. Boolean placeholders may be set to zero too. The squarefree characters $\chi_A=\prod_{e\in A}s_e$ form a basis of the quotient. Write $\partial U$ for the edge cut of a vertex subset $U$.

For $D=\lfloor m/8\rfloor$, define a linear functional on characters with $|A|\le D$. If $A$ is not a cut its value is zero. Otherwise deleting the edges of $A$ leaves a unique component of more than $m$ vertices. Indeed, deleting one endpoint per edge already leaves such a component. There is exactly one shore $U$ with $\partial U=A$ avoiding the large component, since the original graph is connected and the two possible shores are complements. Give $\chi_A$ the value $\prod_{v\in U}\sigma_v$. In particular the value on one is one.

For a vertex $v$ let $S_v$ be its incident edges. Whenever $|A|+\deg(v)\le D$ we have

$$
\Lambda(\chi_{A\triangle S_v})=\sigma_v\Lambda(\chi_A).
$$

Toggling a vertex cut preserves the property of being a cut. For a cut $A$, deleting $A\cup S_v$ still leaves a component of more than $m$ vertices. It avoids $v$ and lies inside both large components used by the two evaluations. Hence the new shore is exactly $U\triangle\{v\}$, proving the identity.

If $f$ is a local violation polynomial at $v$, then $\chi_{S_v} f=-\sigma_v f$ in the quotient. Indeed each assignment indicator is supported on its specified pattern, or equivalently each factor $(1\pm s_e)/2$ is an eigenvector for multiplication by $s_e$. Thus for any $R$ with $\deg R+2\deg(v)\le D$ the toggle identity applied to the characters in $R f$ gives

$$
\sigma_v\Lambda(Rf)=\Lambda(\chi_{S_v}Rf)=-\sigma_v\Lambda(Rf).
$$

So $\Lambda(R f)=0$.

If a certificate had total degree $b$ with $66b+132\le D$, every surviving monomial after substitution could be written $R f$ with $\deg R\le66b$, since every monomial contains a placeholder and the remaining nonzero equations have degree at most 66. Each such term is killed by $\Lambda$. This contradicts the certificate identity because $\Lambda(1)=1$. In particular the linear-size certificate in this section has degree $\Theta(m)$.

## 3. Combining the systems

Use the conjunction of the two CNFs on disjoint variables. They are individually inconsistent. This redundancy is intentional. The combined variable count is $n=km+2|E|$, so $n\le(k+132)m$. To get a cutoff independent of $k$, use $\lfloor m/k\rfloor$ internal positions per path in §1 instead of $m$. Then $n\le133m$ and $n\ge4m$. For instance $c=1/(16\cdot66\cdot133)$ works for all sufficiently large $m$.

Suppose a certificate of degree at most $cn$ omits one of the distinguished downward placeholders. Substitute the path assignment violating only that clause and set all path placeholders to zero. Because the omitted placeholder was unused, the two certificate identities now hold for the parity system alone. Its degree bound forbids this. Thus the circuit must read every distinguished placeholder, requiring at least $(\lfloor m/k\rfloor+1)^k-1$ binary gates. The two separate upper bounds persist in the conjunction. This proves the theorem.
