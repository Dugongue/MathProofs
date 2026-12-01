# Undecidability with six fixed nonunit triangle measurements

In the prescribed unsigned doubled-area problem, integer points realize positive magnitudes on selected unordered triples. The [sharp alphabet theorem](PositiveAreaRealization.md) classifies the alphabet \(\{1\}\) by rainbow four-coloring and establishes computably enumerable completeness for \(\{1,2\}\). The latter conclusion holds with **exactly six observations of area \(2\)**, all among five designated points of a fixed calibration frame. Every observation involving the growing arithmetic construction has doubled area \(1\).

The total frame has thirty-four point labels and 105 observations. The observations outside that frame have bounded incidence. At most sixteen measured triangles involve any one nonreference point. The construction preserves the earlier rational and compatible modular existence promises, and the simultaneous promise that the normalized rational realization scheme is smooth and geometrically integral. This is a stronger restriction on the arbitrary-triple problem. It does not impose a planar-face embedding. [Related area realization models](https://doi.org/10.1007/s00454-022-00381-0)

## Exact frame

Normalize the frame triangle \(O,E,F\) to \((0,0),(1,0),(0,1)\) using its unit measurement. The eight measurements fixing \(J=(1,2)\) and \(L=(2,2)\) are those in the earlier proof. Six of the nine observations on \(O,E,F,J,L\) have doubled area \(2\); the other three have doubled area \(1\). The [extended frame certificate](unit-frame.json) starts with these five points and adds twenty-nine more using only area \(1\). Each new point is prescribed by affine area forms from earlier points, with a unique solution found by solving two independent forms for their four sign choices and testing the remaining forms. The [replay](check-unit-area.py) carries out this exact rational verification. The certificate has ninety-six unit observations in total, including the seed's three.

In particular the frame contains all horizontal edges from \((0,h)\) to \((1,h)\), and all vertical edges from \((h,0)\) to \((h,1)\), for \(-1\le h\le6\). It also contains the points
\[
(\pm1,c),\ (c,\pm1)\quad(c=-1,0,6),\qquad
(t,0),\ (0,t)\quad(t=-3,-1,1,3).
\]
A point can be pinned to any horizontal rail \(y=h\) with \(0\le h\le3\) by measuring area \(1\) from the reference edges at heights \(h-1,h+1\). The equations \(|y-h\pm1|=1\) force \(y=h\). The transposed operation pins a vertical rail. All fixed vertices above are available in the finite certificate before any scalar points are introduced.

## Unit measurements for scalar rails

Use one rail chain at each offset \(j=-2,-1,0,1,2\), with a parameter \(v_j\) initially independent for each chain. The six point labels in a chain are pinned at heights \(h_i\) and will have first coordinate \(a_i v_j\), where
\[
 (h_i,a_i)_{i=0}^5=((0,1),(1,2),(2,4),(3,3),(2,2),(1,1)).
\]
For consecutive chain points with first coordinates \(p,q\), use the two fixed apexes \((\pm1,c_i)\), where
\[
 (c_i)_{i=0}^4=(-1,0,6,0,0).
\]
Each triangle has prescribed area \(1\). At apex \((t,c_i)\) the signed doubled area is
\[
 B+t(h_i-h_{i+1}),\qquad
 B=(h_{i+1}-c_i)p-(h_i-c_i)q .
\]
As consecutive heights differ by one, the two unit magnitudes give \(|B\pm1|=1\) and force \(B=0\). The successive linear equations, after cancelling any common nonzero factor, are
\[
 2p=q,\qquad 2p=q,\qquad 3p=4q,\qquad 2p=3q,\qquad p=2q .
\]
From the first point \((v_j,0)\) they force the displayed chain over \(\mathbb Z\) or \(\mathbb Q\). All the determined points are integral polynomials in \(v_j\). Write \(P_j,R_j,S_j\) for the points at indices \(0,5,4\). Their coordinates are \((v_j,0),(v_j,1),(2v_j,2)\).

To link the parameters, let \(k=j-\operatorname{sgn}(j)\) for nonzero \(j\). Use two unit triangles from the pair \(R_j,S_k\) to the two apexes
\[
 (t,0), \qquad t=2\operatorname{sgn}(j)-1,\; 2\operatorname{sgn}(j)+1 .
\]
Their signed values are \(2(v_j-v_k)-t\). Thus \(v_j=v_k+\operatorname{sgn}(j)\). In terms of the one scalar \(x=v_0\), the chain endpoints are now exactly
\[
 P_j=(x+j,0),\qquad R_j=(x+j,1),\qquad S_j=(2(x+j),2).
\]
All five \(v_j\) are determined by \(x\).

Construct a transposed copy with initially independent scalar \(y\) and endpoints \(Q_j=(0,y+j),T_j=(1,y+j)\). Put a new point \(D\) at the pairwise intersections of the middle supporting lines by measuring unsigned area \(1\) to both pairs \(P_j,R_j\) and both pairs \(Q_j,T_j\) for \(j=-1,1\). Their two vertical and two horizontal distance equations force \(D=(x,y)\). Use the parallel reference diagonals from \((0,-1)\) to \((1,0)\) and from \((0,1)\) to \((1,2)\). The two triangles from these edges to \(D\) have signed values \(y-x+1\) and \(y-x-1\). Two more unit observations force \(x=y\), completing the common scalar representation.

## Arithmetic entirely in unit areas

For a product \(xy=z\), use two fresh points \(U_-=(x,z-1),U_+=(x,z+1)\). Force the first coordinate of each by area \(1\) to the vertical unit supports of scalar \(x\) at \(x-1,x+1\). Force the second coordinate by area \(1\) at the horizontal supports of scalar \(z\) at \(z,z-2\) for \(U_-\) and at \(z,z+2\) for \(U_+\). Measuring the pairs with \(O,T_{y,0}\) at area \(1\) gives
\[
 |xy-z+1|=|xy-z-1|=1.
\]
Thus \(xy=z\). For doubling, use \(J=(1,2)\) instead of \(T_{y,0}\).

For addition \(x+y=z\), double \(x\) into a new scalar \(u\). Use two unit triangles on \(P_{u,j},S_{y,0},R_{z,0}\) for \(j=-1,1\). Their signed values are \(u+2y-2z+j\), so the two magnitudes force \(x+y=z\). The constant pins and equality copies from the earlier proof already use only unit measurements. They therefore carry over with the newly constructed rails.

As before, compile a polynomial system by scalar gates, using equality-copy trees to ensure that each scalar has at most two consumer ports. Each scalar point meets at most ten internal observations. The worst possible count comes from a point \(S_0\) at index \(4\), used by two shift links as well as by its geometric chain. Each of its at most three producing and consuming ports contributes at most two measurements at that point. Fresh mixed product points meet five observations. Hence every nonreference point has incidence at most sixteen. All variable-point constraints and all constant or output pins use area \(1\), regardless of the circuit size.

## Consequences and verification

The paired equations \(|B\pm1|=1\), interpreted as squared polynomial equations, generate exactly the ideal \((B)\) over \(\mathbb Q\). Thus the proof is still an exact isomorphism of the normalized rational geometry scheme with the polynomial solution scheme. The entire frame proof eliminates auxiliary coordinates exactly after normalization. The arithmetic copying and gate steps also preserve the integer solution set, with every auxiliary coordinate determined. The basis and the linear readouts are valid for all integer scalar values. The forward identities are polynomial with integral coefficients and signed values fixed on every constraint. Therefore they also give compatible unsigned congruences at all primes, including \(2\).

Apply this compiler to the masked polynomial system or to the smooth geometrically integral hypersurface in the [earlier proof](PositiveAreaRealization.md#exact-normalized-scheme-and-smooth-locally-feasible-hard-instances). Computably enumerable completeness therefore survives under both of the local feasibility promises and the smoothness promise, now with exactly six nonunit observations in one fixed frame. The independently useful one varying observation construction also transfers. In that version the sole additional varying area measures \(|x|=N\), while all other nonreference observations are unit.

The replay checks the extended frame by exact sign enumeration, reconstructs signed magnitudes on the integer and rational arithmetic controls, and validates the same signed choices at 127 compatible moduli. It confirms that every measurement outside the fixed frame, excluding the optional varying area, equals \(1\). The proof gives six as a sufficient number of fixed nonunit measurements. The unit-only classification applies when the number is zero.

## Exactly one area-two measurement remains in NP

Suppose every measured triangle has area \(1\), except for one unordered triple \(J\) of prescribed doubled area \(2\). Integer realization is equivalent to four-coloring the labels so that unit triangles are rainbow and \(J\) uses exactly two colors. Reduce any realization modulo \(2\). Three different residues have odd area, while three identical residues give determinant divisible by \(4\). These observations give the necessity for \(J\); unit triangles are rainbow by the unit-square theorem.

Conversely put the four colors at \((0,0),(1,0),(0,1),(1,1)\), with the repeated color of \(J\) at \((0,0)\). Move one of its two labels in \(J\) to \((2,0)\) if the third vertex of \(J\) has second coordinate \(1\), and to \((0,2)\) otherwise. This gives \(J\) doubled area \(2\). Either new point makes area \(1\) with any two distinct corners from \((1,0),(0,1),(1,1)\), by the determinant formula. Every unit triangle involving the moved label uses two such corners, so it remains valid. This gives witnesses in a fixed finite grid and proves NP membership. NP-hardness follows from the unit-only case by adding one independent area-two triangle on new labels.

Thus one area-two constraint still admits a finite color test. The construction above proves undecidability with six fixed such constraints. Counts two through five are left open here.
