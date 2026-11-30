# Geometric IPS certificates from local Boolean algebras

Let $k$ be a field. The axiom map of a CNF sends $x$ to the list of its clause falsification polynomials $p_C(x)$ and all Boolean polynomials $x_i^2-x_i$. We use clause polynomials given by products of falsification literals, removing repetitions and tautologies where appropriate. Geometric IPS asks for a polynomial in the axiom outputs alone, vanishing on the whole image of this map and taking value $1$ at the origin. [Grochow and Pitassi, Appendix B](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf#page=50)

## Geometric IPS simulates resolution of logarithmic width

**Theorem.** A width-$w$ resolution refutation of a CNF with $s$ lines gives a Geometric IPS certificate of circuit size $s\,2^{O(w)}$ over every field. In particular, a family with polynomial-size refutations of logarithmic width has polynomial-size Geometric IPS certificates. This gives a sufficient simulation in the direction of the general comparison in Grochow–Pitassi Question B.4.

Use output variables $b_i$ for the Boolean axioms and $y_j$ for input clause axioms. For the variable set $S$ of each derived clause, represent elements of
$$
A_S=k[b,y][t_i:i\in S]/(t_i^2-t_i-b_i:i\in S)
$$
by their $2^{|S|}$ coordinates in the squarefree basis, with circuits for coefficients. Maintain an element $R_C$ for each clause $C$ with two properties.

1. At $b_i=x_i^2-x_i$, $y_j=p_{C_j}(x)$, and $t_i=x_i$, the value is zero as a formal polynomial in $x$.
2. At $b=y=0$, as an element of the split Boolean algebra on $S$, its value at a Boolean vector is the falsification indicator of $C$.

For an input clause use $p_C(t)-y_C$. For a weakening from $D$ to $C$, extend the base algebra to all variables of $C$ and multiply $R_D$ by $p_C(t)$. This preserves both properties, since falsification of $C$ forces falsification of $D$. A tautology may use the zero element.

For a resolution step let the premises be $(u\lor L)$ and $(\neg u\lor M)$ and the conclusion $C=L\lor M$. Use the algebra on $S\cup\{u\}$, where $S$ is the variable set of $C$ and the pivot is absent from $S$. Remove repeated literals. A non-tautological resolvent with a tautological parent is a weakening of the other parent, since the only tautological pair that can disappear uses the pivot. Thus the genuine resolution steps can use non-tautological parents and the pivot is absent from $L,M$. A tautological resolvent is handled as above. Set $E=R_1+R_2-R_1R_2$ in the enlarged algebra. Take the relative norm of $E$ to $A_S$, using the determinant of the two-by-two matrix of its multiplication. Multiply this norm by $p_C(t)$ to obtain $R_C$.

For property 1, specialize every output and every retained $t_i$ as specified and work over $k[x]$. In the pivot algebra, evaluation at $t_u=x_u$ is a surjective map to $k[x]$. It sends $E$ to zero. In the pivot basis $1,t_u$ the row $(1,x_u)$ therefore kills the multiplication matrix. Since this row has a unit coordinate, the determinant is zero. For property 2, at $b=y=0$ with each other $t_i$ Boolean, the pivot algebra is the product of its evaluations at $0,1$. The norm is their product. At any falsifying assignment of the conclusion the premises alternate in which one they falsify between these two branches. The OR expression $E$ is therefore $1$ on both, and gives product $1$. At any satisfying assignment of the conclusion the mask $p_C(t)$ vanishes. This proves the recursion.

At the empty clause the output is an ordinary polynomial in $b,y$ with the two required Geometric IPS identities. Each local step requires additions, multiplications, and basis reductions among $2^{O(w)}$ coefficients, with the pivot workspace at most one variable larger. Reuse coefficient circuits across proof lines. The circuit size follows, and the argument uses no division. This is a written proof. The general simulation of IPS by Geometric IPS remains open.

## Logarithmic depth also suffices

A resolution DAG of depth $d$ and $s$ lines gives a Geometric IPS circuit of size $\operatorname{poly}(n,s)\,2^{O(d)}$, even when some clauses have unbounded width. Keep $R_C$ as an ordinary circuit in the raw retained variables $t_i$, with its same two evaluation properties. When eliminating the pivot, evaluate the two parent circuits over the rank-two algebra with basis $1,t_u$ and relation $t_u^2=t_u+b_u$. Each arithmetic gate costs only a constant number of base-ring gates. The norm of $a+b t_u$ is $a(a+b)-b^2b_u$. Multiply by the resolvent falsification indicator as before. The parent circuits may be rebuilt separately for this operation. Along a dependency path of length $d$, this incurs at most a constant-factor expansion per level, including the branching into two parent circuits. The same formal specialization and Boolean evaluation arguments apply. Thus logarithmic-depth resolution, as well as logarithmic-width resolution, gives polynomial-size Geometric IPS certificates.

## Polynomial simulation of tree-like Resolution on bounded-width CNFs

For a CNF with $m$ clauses of width at most $a$, a tree-like Resolution refutation of length $s$ gives a Geometric IPS circuit of size $m\,2^{O(a)}s^{O(1)}$. Use the construction of Ben-Sasson and Wigderson, Theorem 3.3. Its last pivot splits the refutation into two restricted refutations with sizes $s_0,s_1$ satisfying $s_0+s_1\le s-1$ and $\min(s_0,s_1)\le s/2$. As in their Lemmas 3.1–3.2, lift the narrow proof from the smaller branch to derive the opposite unit. With the unit, derive the restricted axioms for the larger branch and append that branch's proof. This loses one unit of width only along smaller branches, giving width at most $a+\lfloor\log_2 s\rfloor$. For size accounting, when lifting the smaller-branch proof only the restricted input axioms need new lines, at most $m$, because the same lifted axioms are shared. Deriving the other restricted axioms adds at most $m$ lines. Up to these $O(m)$ new lines, each recursive derivation is copied once. The recursion has $O(s)$ nodes, since the sum of sizes of its children is at most the parent size minus one. The result is a resolution DAG of length $O(ms)$, to which the width construction applies. [Ben-Sasson and Wigderson](https://people.inf.ethz.ch/emo/SatSem05/Papers/BensassonWidgerson01.pdf)
