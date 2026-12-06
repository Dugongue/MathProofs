# Extension after every prime inversion at the undecidability cutoff

Let \(Y\) be a simply connected finite simplicial complex and let \(d<\infty\) be the least degree in which the differential of its minimal Sullivan model is nonzero on a generator. There is a fixed finite simply connected pair \((X,A)\) with \(\dim X=\operatorname{cd}(X,A)=d+1\) and a computable family of boundary maps \(f_{e,t}:A\to Y\) such that \(f_{e,t}\) extends over \(X\) exactly when \(t\in W_e\). Here \((W_e)\) is a standard enumeration of the computably enumerable sets.

Every map in the family extends into \(Y_R\) for every localization \(R=\mathbb Z[S^{-1}]\supsetneq\mathbb Z\). For each prime \(p\) there is a fixed \(\mathbb Z[1/p]\)-homology equivalence of finite CW pairs \((X_p,A)\to(X,A)\) fixing \(A\), with every \(f_{e,t}\) extending integrally over \(X_p\). For any nonempty family of localizations with \(\bigcap_i R_i=\mathbb Z\) inside \(\mathbb Q\), integral extension is equivalent to existence of extensions into all \(Y_{R_i}\) whose rationalizations give one homotopy class on \(X\). In particular, each negative instance has a common rational extension class on every finite subfamily of the prime-localizations \(Y_{\mathbb Z_{(p)}}\), and has none on the full family.

Ganz's Theorem 4.19 proves fixed-pair integral undecidability with extensions after inverting \(2\) and after inverting \(3\). The result here applies to the same class of targets with a new fixed pair whose tests include independently inverting each prime, together with the source comparison and rational compatibility assertions. [David Ganz, *Manin's bilinear conjecture and the decidability of map extension*](https://hexagonmath.org/2612.00484v2).

## Expressing integers in a number-field quotient

Let \(C\) be a nonzero commutative ring free of finite rank over \(\mathbb Z\). Pick a local factor \(D\) of the Artinian \(\mathbb Q\)-algebra \(C_\mathbb Q\), let \(K=D/\mathfrak m_D\), and let \(\pi:C\to K\) be the factor projection followed by residue. The image \(O=\pi(C)\) is an order in the number field \(K\). It spans \(K\), and every element is integral by the characteristic polynomial of multiplication on \(C\) by a lift.

Choose a nonzero \(\lambda\in C\) supported on \(D\) and annihilated by \(\mathfrak m_D\). The maximal ideal is nilpotent, so its last nonzero power, or \(D\) if the ideal is zero, supplies an element in \(C_\mathbb Q\) that can be multiplied by a nonzero integer to lie in \(C\). Units of \(D\) act injectively on it, so for each \(c\in C\),
\[
\lambda c=0\quad\Longleftrightarrow\quad\pi(c)=0.
\]
The same criterion holds in any localization of \(C\) under consideration by viewing it inside \(C_\mathbb Q\). Consequently an equation over \(O\) on projected values is expressed over \(C\) by lifting coefficients to \(C\) and multiplying by \(\lambda\).

Write \(\mathcal O_K\) for the full ring of integers. Choose \(M\ge1\) with \(M\mathcal O_K\subseteq O\) and \(k>\max_{\mathfrak p}v_{\mathfrak p}(M)\), taking \(k=1\) when \(M=1\). The elements of \(\mathcal O_K\) are exactly the elements \(c/M\) with \(c,c'\in O\) satisfying \(c^k=M^{k-1}c'\). In one direction \(M(c/M)^k=c'\) is integral, so a negative integer valuation of \(c/M\) at any finite prime would contradict the bound on \(k\). In the other direction take \(c=Mw,\ c'=Mw^k\) for \(w\in\mathcal O_K\).

Use Koymans and Pagano's Diophantine definition of \(\mathbb Z\) over \(\mathcal O_K\). Replace each witness by \(c/M\) with the power equation above, and write coefficients \(\alpha\in\mathcal O_K\) as \(M\alpha/M\) with \(M\alpha\in O\). Clear denominators, and lift all equations to \(C\) using \(\lambda\). This yields a fixed existential system \(\operatorname{Int}(z)\) over \(C\) equivalent, over \(C\), to \(\pi(z)\in\mathbb Z\). For each integer \(a\), all its witnesses at \(z=a\cdot1_C\) can be chosen in \(C\). In particular those witnesses remain valid after any localization. [Peter Koymans and Carlo Pagano, *Hilbert's tenth problem via additive combinatorics*, Theorem 1.2](https://doi.org/10.1090/jams/1081).

## A fixed system over a bilinear map

Let \(B:U\times V\to W\) be a nonzero bilinear map of free abelian groups of finite rank. Pass to its radical quotients as in Ganz's compilation, and take \(C\) to be the centre of the resulting adjoint ring. It is a nonzero commutative ring free of finite rank over \(\mathbb Z\) by its inclusion in a pair of integer endomorphism rings. The respective radical quotients are free because they are isomorphic to images in free groups, so they admit integral linear sections.

Fix a DPRM polynomial \(P(E,T,\mathbf w)\) for \(t\in W_e\), with integer witnesses obtained from natural-number witnesses using four squares. Pin \(E=e\cdot1_C,\ T=t\cdot1_C\). Impose the following equations on the projected values in \(K\), using multiplication by \(\lambda\) to express them over \(C\):
\[
 b^2=b,\qquad bP(E,T,\mathbf w)=0,\qquad
 xy=1-b,\qquad x=2(1-b)+\sum_{i=1}^4 z_i^2 .
\]
Require \(\operatorname{Int}\) on \(x\), the \(z_i\) and each coordinate of \(\mathbf w\). Over \(C\) the projected selector \(b\) is \(0\) or \(1\). If it is \(0\), the projected \(x\) is an integer at least \(2\) and must be a unit in \(\mathcal O_K\), which is impossible because its absolute norm is at least \(2^{[K : \mathbb Q]}\). If it is \(1\), the projected \(\mathbf w\) gives an integer witness for \(P(e,t,\mathbf w)\). Conversely, lift any integer witness by the scalar inclusion, take \(b=1\) and \(x=y=z_1=\cdots=z_4=0\), and supply the \(\operatorname{Int}\) witnesses. [Yuri Matiyasevich, *Enumerable Sets Are Diophantine*](https://doi.org/10.1142/9789812564894_0013).

Over \(C[1/p]\), set \(b=0,\ \mathbf w=0,\ x=p,\ y=1/p\), and choose integer \(z_i\) with sum of squares \(p-2\). All auxiliary \(\operatorname{Int}\) witnesses can be chosen in \(C\). Write the equations as addition, multiplication and constant gates, with the parameter pins separate. Evaluate \(xy\) before subtracting \(1-b\) and multiplying by \(\lambda\). The only occurrence of \(y\) is in this product and every gate output on the displayed assignment is integral. Ganz's Lemma 2.23 compiles the gates, including the fixed constants of \(C\), to a fixed system
\[
 \sum_{i,j}a_{ij}^{(q)} B(u_i,v_j)=c_q(e,t),
 \qquad c_q(e,t)=c_q^0+e c_q^1+t c_q^2.
\]
It has an integral solution exactly when \(t\in W_e\). The forward construction over \(\mathbb Z[1/p]\) is the same assignment to the bilinear inputs: take the fixed standard frame and apply the central endomorphisms in the gates to its vectors. These evaluations have denominators dividing \(p\) on the integral bases of the radical-free input lattices. The integral sections lift them to \(u_i\in p^{-1}U,\ v_j\in p^{-1}V\). The argument uses the compiler's integral converse and its explicit localized forward construction. [Ganz, Lemma 2.23 and the proof of Lemma 4.18](https://hexagonmath.org/pdf/2612.00484v2#page=14).

## Topological realization and source comparison

Use the nonzero \(B_Y\) from Ganz's Lemma 4.14. Its input lattices are the torsion-free homotopy groups for the first two slots in the fat wedge, and its output lattice is \(\pi_d(Y)/\mathrm{tors}\). Use the free axes, degree cylinders and fat wedges of Proposition 4.15. In \(A\) put a \(d\)-sphere \(T_q\) for each row and the fixed axes for slots \(3,\ldots,\kappa\). Use an integral splitting to map \(T_q\) to a lift of \(c_q(e,t)\), and use the prescribed fixed maps on the other boundary axes.

Write \(\varphi_{ij}\) for the top attaching sphere of the full product corresponding to the fat wedge for \((i,j)\), and let \(\rho\) be the exponent of the torsion subgroup of \(\pi_d(Y)\). Use the top attachments
\[
 \alpha_q=\rho\left([T_q]-\sum_{i,j}a_{ij}^{(q)}[\varphi_{ij}]\right).
\]
This CW model of the fixed pair is precisely the realization of the bilinear system used in Theorem 4.19. The relative boundaries of top cells vanish because \(T_q\) lies in \(A\) and the fat wedges have dimension below \(d\). At least one row gives \(\operatorname{cd}(X,A)=d+1\). The model is simply connected. For any integral solution, the fixed degree cylinders and Lemma 4.12 extend the selected integral axis lifts over the fat wedges. By the top-cell formula, the attaching classes evaluate to torsion before multiplication by \(\rho\). Conversely any extension gives the bilinear equations upon taking the free-axis classes and applying the top-cell formula. The finite simplicial model uses the same generalized mapping cylinders and cones as Proposition 4.15, preserving dimension and the homotopy type relative to \(A\). [Ganz, Lemma 4.12, Proposition 4.15 and Theorem 4.19](https://hexagonmath.org/pdf/2612.00484v2#page=43).

For a prime \(p\), replace the top attaching classes by
\[
 \alpha_{q,p}=\rho\left(p^2[T_q]-\sum_{i,j}a_{ij}^{(q)}[\varphi_{ij}]\right)
\]
to get \(X_p\). Multiplying the two localized input tuples by \(p\) gives integral tuples with output \(p^2 c_q(e,t)\). Thus the same fat-wedge and torsion argument extends all \(f_{e,t}\) integrally over \(X_p\).

On the lower part define \(j_p:X_p\to X\) by degree \(p\) on the first and second axes and their cylinder ends, the product of these maps on the fat wedges, and the identity on the remaining axes and the \(T_q\). Degree maps on the axes and cylinder ends can be chosen as suspensions of commuting circle degree maps. By Ganz's Lemma 4.8(d), the product map takes each \([\varphi_{ij}]\) to \(p^2[\varphi_{ij}]\), so \(j_p\) sends \(\alpha_{q,p}\) to the class of \(p^2 \alpha_q\). Extend \(j_p\) over each row cell by a collar homotopy and a characteristic disk map of degree \(p^2\). On lower cellular chains the axis, cylinder and fat-wedge cells scale by powers of \(p\), and on top row cells the map multiplies by \(p^2\). This proves the claimed \(\mathbb Z[1/p]\)-homology equivalence fixing \(A\). One can transport it between simplicial models if desired by homotopy equivalences relative to \(A\).

By the universal property of simply connected localization, the composite \(X_p\to Y\to Y_{\mathbb Z[1/p]}\) induces a homotopy class of maps \(X\to Y_{\mathbb Z[1/p]}\) whose restriction to \(A\) represents the prescribed localized class. The homotopy extension property makes the boundary equality exact. Every proper localization of \(\mathbb Z\) inverts at least one prime, so further localization gives the remaining extensions. [Hilton, Mislin and Roitberg, *Localization of Nilpotent Groups and Spaces*](https://shop.elsevier.com/books/localization-of-nilpotent-groups-and-spaces/hilton/978-0-7204-2716-5).

The source comparison also works for each integer \(m\ge2\). The localized assignment uses \(x=m,\ y=1/m\) and four squares summing to \(m-2\), the first two axes scale by \(m\), and the top relative cells scale by \(m^2\).

## Rational compatibility

An extension into \(Y_{R_i}\) determines free-axis vectors in \(U\otimes R_i\) and \(V\otimes R_i\), since localization tensors the homotopy groups with \(R_i\). Composing into \(Y_\mathbb Q\) and using the top-cell formula gives the same bilinear system over \(\mathbb Q\). The rational homotopy class of the extension determines all those rational vectors. If a shared class exists and \(\bigcap_iR_i=\mathbb Z\), each coordinate of its vectors is integral, so it gives an integral solution and hence an integral extension. In the other direction localize a single integral extension.

For any finite subfamily of the rings \(\mathbb Z_{(p)}\), choose a prime \(q\) outside the subfamily. An extension after inverting \(q\) yields a common rational class over the subfamily. The full intersection \(\bigcap_p\mathbb Z_{(p)}=\mathbb Z\) implies that negative instances have no common class over every prime-local ring.
