# Rank two over every imaginary quadratic order

Fix any order $R$ in an imaginary quadratic number field $K$, with labels encoded in an integral basis of the order. Each of the following problems for a partially specified rectangular matrix is NP-complete.

* Does it admit a factorization of inner dimension two over $R$ on the prescribed entries?
* Does it have a completion with entries in $R$ and rank at most two over $K$?

These are separate decision problems. In particular a nonprincipal ideal prevents a naive choice of an integral basis of a column module. The proof needs no Euclidean division algorithm in the order. Hardness for binary labels with a prescribed identity block follows for both from the [Boolean construction](../TensorMethodsR13/Boolean.md). It works over every characteristic-zero domain.

Write $\mathcal O$ for the full ring of integers in $K\subset\mathbb C$. Choose a fixed positive integer $f$ with $f\mathcal O\subseteq R$. Every nonzero element of $\mathcal O$ has modulus at least one by the norm. The proof exploits this discreteness in two real directions.

## A determinant bound keeping residues fixed

Consider vectors in $\mathcal O^2$ with prescribed edge determinants of modulus at most $H\ge1$. Assume every vertex has a nonzero incident label. We may also insist each vector stays in its own initial residue class modulo a fixed positive integer $m$ in $\mathcal O$. Given any solution we prove there is another, with the same residues and prescribed determinants, having polynomial bit length in the number of vertices and $\log H$. Write $[a,b]$ for the determinant. Work componentwise on the graph of all prescriptions.

Minimize the sum of all squared absolute pair determinants in a component. It is a nonnegative integer. For a vertex $p$, use complex basis $(p,q)$ with $[p,q]=1$. Write each vector $z=x p+y q$ so $y=[p,z]$. The vectors with $y\ne0$ have complex slopes $s=x/y$.

Choose a fixed positive integer $h$ with $\sqrt{-h}=i\sqrt h\in\mathcal O$. Set $J=\max(H,m,m\sqrt h)$. Sort slopes by their real parts. A gap greater than $J$ permits applying

$$z\longmapsto z-m[p,z]p$$

on the higher side. This subtracts $m$ from those slopes. Every crossing determinant has modulus $|y_a y_b|\cdot|s_a-s_b|>H$ and is therefore unprescribed. Its modulus strictly decreases. Determinants with vectors parallel to $p$ and within each side are unchanged. The map preserves integrality and residues in the **original coordinates**. This contradicts minimality. For a gap in imaginary parts use $m\sqrt{-h}$ instead of $m$. Thus the slope diameter is at most $2nJ$ with $n$ vertices in total, and

$$|[a,b]|\le 2nJ |[p,a][p,b]|$$

whenever both slopes are defined.

Two parallel nonzero vertices have proportionality factor of modulus between $1/H$ and $H$. Indeed, compare their determinants against a neighbor giving a prescribed nonzero determinant for one vertex. The other determinant has modulus at least one. Exchange the vertices for the opposite inequality. Along a path, if $p$ precedes $b$, the preceding estimates give

$$|[a,b]|\le 2nJ^2\max(1,|[a,p]|).$$

This includes either parallel case by the ratio bound. Therefore all pair determinants in the minimizing component have modulus at most $(2nJ^2)^n$.

## Small coordinates without principal ideals

Choose one edge with endpoints $r=(x,y)^\top,s$ and nonzero determinant $\delta$. The ideal $I=(x,y)$ contains $\delta\mathcal O$. It has a two-element generating pair $(x',y')$ of size $O_K(H^2)$, by taking a lattice basis in Hermite normal form. Indeed $[\mathcal O:I]\le|\delta|^2$.

A common matrix in $\mathrm{SL}_2(\mathcal O)$ takes $r$ to $r'=(x',y')^\top$. Here is the argument, related to [generating pairs of ideals](https://arxiv.org/abs/2012.03056). By invertibility of nonzero ideals choose $a,b\in I^{-1}$ with $ax+by=1$. Form

$$P_r=\begin{pmatrix}a&b\\-y&x\end{pmatrix}.$$

Define $P_{r'}$ in the same way. Then $P_{r'}^{-1}P_r$ has integral entries because all products belong to $I^{-1}I$, has determinant one, and gives the desired map.

After this change, apply the common transformation $z\mapsto z+u[r',z]r'$ with $u\in\mathcal O$. It fixes $r'$. In a coordinate where $r'$ has maximal modulus, the ratio of the transformed $s$ coordinate to that of $r'$ changes by $u\delta$. Reduce this ratio into a fundamental parallelogram of $\delta\mathcal O$, of diameter $O_K(H)$ and based at zero. The other coordinate is bounded by the determinant equation with $r'$. Thus both edge vectors have sizes polynomial in $H$. Every other vector is their linear combination with coefficients given by pair determinants divided by $\delta$. This gives polynomial bit length.

For the total common change $T$, apply a bounded representative of $T^{-1}$ modulo $m$ in $\mathrm{SL}_2(\mathcal O)$. Such a fixed finite list exists by choosing one for each attained matrix residue class. This restores all residues while changing the bound by at most a constant factor.

## Applying the bound to both problems

For the first problem rotate right vectors by a quarter turn to get determinants. Set vertices with no nonzero incident label to zero, then apply the bound with $m=f$. Preserved residues keep the new vectors in $R^2$. The small vectors are the NP certificate.

For the second problem start from any successful completion $A$. Its column module over $\mathcal O$ is finitely generated torsion-free of rank at most two. By the [structure theorem over Dedekind domains](https://math.okstate.edu/people/pyan/AlgebraicNumberTheory.pdf) and finiteness of the ideal class group, it is isomorphic to a direct sum of at most two integral ideals from a fixed finite list. A column thus has coordinates in these ideals. Each row evaluation on the column module is given by multipliers in the corresponding inverse ideals, since a linear map on a nonzero ideal extends over $K$ to scalar multiplication.

Choose a fixed positive integer $k$ clearing the denominators of all those inverse ideals. Hence $kA$ has an inner-dimension-two factorization over $\mathcal O$, padding with zeros as needed. Convert to determinants. Set inactive vertices to zero as before, changing only unprescribed entries or prescribed zeros in the affected rows and columns. Apply the bound with $m=kf$ and with labels multiplied by $k$. All new pairings are congruent to their post-deletion values modulo $kf\mathcal O$, including those on unspecified positions across different components. Consequently every entry after division by $k$ belongs to $R$. This gives a small completion, verified by checking its entries and all three-rowed minors directly. Unused rows and columns in a sparse encoding can be filled with zeros.

This transfer from the [integer slope argument](../TensorMethodsR11/Branches.md) uses a discrete complex embedding, an integral shear tied to the pivot itself and a bounded change of ideal generators. It makes no assertion for real quadratic orders or for general number fields. Priority is unverified.
