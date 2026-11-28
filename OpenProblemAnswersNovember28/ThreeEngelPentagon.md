# The five signed bracketings do not characterize 3-Engel groups

Let \(H=(\mathbb Z/2\mathbb Z)^3\) and \(V=\{f:H\to\mathbb F_2\}\), viewed as an additive group. Write \(T_h f(t)=f(t+h)\). These translations give a group action because \(T_{h+k}=T_hT_k\). Form \(G=V\rtimes H\) with
\[
(f,h)(g,k)=(f+T_hg,h+k).
\]
Write \(B(f)=(f,0)\) for the base subgroup and \(J(h)=(0,h)\) for the translating subgroup. Use the convention \([a,b]=a^{-1}b^{-1}ab\), as in the registered statement of Denis T's question. That question cites a related regular-action construction of N. Gupta and F. Levin, *On soluble Engel groups and Lie algebras*, Arch. Math. 34 (1980). [MathOverflow 266492](https://mathoverflow.net/questions/266492)

The quotient \(G/B(V)\cong H\) is abelian. Thus every commutator in \(G\) belongs to \(B(V)\). Conjugation of a base element by \((g,h)\) is translation by \(h\). Direct multiplication gives \((g,h)^{-1}B(f)(g,h)=B(T_hf)\), since \(h=-h\). Consequently
\[
[B(f),(g,h)]=B(D_hf),\qquad D_h=T_h-1.
\]
Over \(\mathbb F_2\) we have \(D_h^2=T_h^2-2T_h+1=0\), because \(2h=0\). Starting from the first commutator in the base and applying \(D_h\) twice proves \([[[a,b],b],b]=1\) for every \(a,b\in G\). So \(G\) is 3-Engel.

Choose \(x=B(\delta_0)\), where \(\delta_0\) is the function with value \(1\) at \(0\) and \(0\) elsewhere. Choose \(y=J(e_1),z=J(e_2),w=J(e_3)\) from the three standard basis vectors of \(H\). These last three elements commute. The second and third bracketings in the stated pentagon contain \([y,z]\), while the fourth and fifth contain \([z,w]\). Each of those four terms is therefore \(1\).

The first bracketing is \(B(D_{e_3}D_{e_2}D_{e_1}\delta_0)\). Expanding the three differences in characteristic \(2\) sums the eight translates \(T_h\delta_0\), one for every \(h\in H\). Their sum is the constant function \(1\), since for each \(t\in H\) exactly one \(h\) satisfies \(t+h=0\). It is nonzero. The only surviving factor of the pentagon is therefore nonidentity, and replacing it by its inverse leaves it nonidentity. This single 3-Engel group refutes the equivalence for every choice of the five signs.
