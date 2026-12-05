# A direct proof of boundary exchange at distance four

**Lemma.** Suppose both fibers of a Boolean coloring satisfy delta exchange. Suppose \(x,y\) have the same color, differ in four coordinates, and each has a neighbor of the other color. For any coordinate \(i\) where they differ, there is another differing coordinate \(j\) such that \(x^{\{i,j\}}\) has their color and has a neighbor of the other color.

Translate \(x,y\) to \(\varnothing,abcd\), call their color red, and take \(i=a\). We write vertices as sets of flipped coordinates. Write \(u\to v\ [h]\) for applying delta exchange of the common color of \(u,v\) from \(u\) towards \(v\) in coordinate \(h\). Its candidates are \(u\mathbin{\triangle}\{h\}\) and \(u\mathbin{\triangle}\{h,k\}\) for every other \(k\in u\mathbin{\triangle}v\). Each list below contains exactly \(d_H(u,v)\) candidates.

If \(a\) is blue, red exchange \(\varnothing\to abcd\ [a]\) gives a red vertex among \(ab,ac,ad\), and that vertex is adjacent to blue \(a\). Thus assume \(a\) red. Suppose the conclusion fails, so each of \(ab,ac,ad\) is either blue or red with all its neighbors red. Call a red vertex with all its neighbors red *isolated*. The cases distinguish the number of isolated candidates. Permuting \(b,c,d\) is allowed. An external coordinate always means one outside \(\{a,b,c,d\}\).

## No isolated candidate

All of \(ab,ac,ad\) are blue. Exchange \(abcd\to a\ [b]\) has candidates \(acd,ad,ac\), so \(acd\) is red. Permuting \(b,c,d\) shows that \(abc,abd,acd\) are all red. Thus a blue neighbor of \(abcd\) is either \(bcd\) or \(abcdf\) for some external \(f\). If \(abcdf\) is blue, blue exchange \(abcdf\to ab\ [f]\) has only red candidates \(abcd,abd,abc\). Therefore \(bcd\) must be blue.

There is a blue singleton among \(b,c,d\). If a blue neighbor of \(\varnothing\) uses one of those coordinates, this is immediate. Otherwise choose its external coordinate \(e\). Blue exchange \(e\to ab\ [e]\) has candidates \(\varnothing,a,b\), so \(b\) is blue. Relabel so that \(b\) is blue in either case. Red exchange \(\varnothing\to abc\ [b]\) has candidates \(b,ab,bc\), so \(bc\) is red. Blue exchange \(ab\to bcd\ [c]\) then has only red candidates \(abc,bc,abcd\), a contradiction.

## One isolated candidate

Take \(ab\) red isolated and \(ac,ad\) blue. In particular \(b,abc,abd\) are red, and \(abf\) is red for any external \(f\). A blue neighbor of \(abcd\) can be \(bcd\), \(acd\), or \(abcdf\) for an external \(f\). We rule out all three.

- Suppose \(bcd\) is blue. Blue exchange \(ac\to bcd\ [b]\) has candidates \(abc,bc,abcd\), so \(bc\) is blue. Blue exchange \(ad\to bcd\ [b]\) has candidates \(abd,bd,abcd\), so \(bd\) is blue. The vertex \(cd\) cannot be red, because red exchange \(cd\to b\ [b]\) would have only blue candidates \(bcd,bd,bc\). Thus \(cd\) is blue. Red exchange \(abcd\to\varnothing\ [a]\) then has only blue candidates \(bcd,cd,bd,bc\).
- Suppose \(acd\) is blue. Red exchange \(abcd\to\varnothing\ [b]\) has candidates \(acd,cd,ad,ac\), so \(cd\) is red. Red exchange \(a\to cd\ [c]\) has candidates \(ac,c,acd\), so \(c\) is red. Red exchange \(a\to cd\ [d]\) has candidates \(ad,d,acd\), so \(d\) is red. All of \(a,b,c,d\) are now red, so any blue neighbor of \(\varnothing\) uses an external coordinate \(e\). Blue exchange \(e\to ac\ [e]\) has only red candidates \(\varnothing,a,c\).
- Suppose \(abcdf\) is blue. Blue exchange \(ac\to abcdf\ [b]\) has candidates \(abc,abcd,abcf\), so \(abcf\) is blue. Blue exchange \(ad\to abcf\ [b]\) has candidates \(abd,abcd,ab,abdf\), so \(abdf\) is blue. Red exchange \(abcd\to abf\ [f]\) has only blue candidates \(abcdf,abdf,abcf\).

## Two isolated candidates

Take \(ab,ac\) red isolated and \(ad\) blue. The vertices \(b,c,abc,abd,acd\) are red by isolation. The vertex \(bcd\) cannot be blue, since blue exchange \(bcd\to ad\ [a]\) would have only red candidates \(abcd,acd,abd\). Thus all four in-face neighbors of \(abcd\) are red. Choose a blue neighbor \(abcdf\) with external \(f\).

The vertex \(d\) is blue. If \(d\) is not already the blue neighbor of \(\varnothing\), such a neighbor uses an external coordinate \(e\), since \(a,b,c\) are red. Blue exchange \(e\to ad\ [e]\) has candidates \(\varnothing,a,d\) and gives blue \(d\). Now blue exchange \(abcdf\to d\ [f]\) has only red candidates \(abcd,bcd,acd,abd\).

## Three isolated candidates

All of \(ab,ac,ad\) are red isolated. Then \(a,b,c,d,abc,abd,acd\) are red. Choose a blue neighbor \(e\) of \(\varnothing\), with \(e\) external. The vertex \(bcd\) cannot be blue, since blue exchange \(e\to bcd\ [e]\) would have only red candidates \(\varnothing,b,c,d\). Therefore choose a blue neighbor \(abcdf\) of \(abcd\), with \(f\) external.

If \(f=e\) then \(f\) is blue. If \(f\ne e\), blue exchange \(e\to abcdf\ [e]\) has candidates \(\varnothing,a,b,c,d,f\), so \(f\) is blue. In either case isolation gives red \(abf,acf,adf\). Blue exchange \(f\to abcdf\ [a]\) has candidates \(af,abf,acf,adf\), so \(af\) is blue. Blue exchange \(abcdf\to af\ [c]\) has candidates \(abdf,adf,abf\), so \(abdf\) is blue. Blue exchange \(abcdf\to af\ [d]\) has candidates \(abcf,acf,abf\), so \(abcf\) is blue. Red exchange \(abcd\to abf\ [f]\) has only blue candidates \(abcdf,abdf,abcf\).

The four cases exhaust the possible colors of the three candidates. No relation between the outgoing directions of the two endpoints is required. The only exchange at distance six is the step in the last case with distinct external directions \(e,f\), where \(e\) and \(abcdf\) differ in six coordinates. Each other exchange involves at most four differing coordinates.

## Exchange through distance four for two successive moves

For the disjoint rewrite, assume only exchange between same-color vertices at distance at most four. Suppose two successive short moves have disjoint changed pairs. A short move joins vertices at Hamming distance two by a cut-edge path in a face of dimension at most three. If the prescribed coordinate occurs in the first pair there is nothing to change. Otherwise normalize the three successive red vertices to \(\varnothing,bc,abcd\), with \(a\) the prescribed coordinate. The preceding proof already works at exchange distance at most four through the first three cases. For the three-isolated-candidates case, use the helper directions of the given short witnesses to replace its sole distance-six step.

The first witness must use an external helper \(e\), because \(a,b,c,d\) are all red and the first step leaves \(\varnothing\) by a cut edge. It gives blue \(e\). The preceding exchange from \(e\) towards \(bcd\), in direction \(e\), shows \(bcd\) red. The other three neighbors of \(abcd\) in the base face are red by isolation, so the second witness must also use an external helper \(f\). Both endpoints of the second short move have cut edges in the direction \(f\). Indeed the cut path in its witnessing face must enter \(abcd\) in direction \(f\), the internal square is monochromatic by the colors of its two intermediate vertices \(abc,bcd\), and the path therefore leaves \(bc\) in direction \(f\). It gives blue \(bcf\) and \(abcdf\).

If \(e=f\), the blue vertex \(f\) is already known. Otherwise blue exchange \(e\to bcf\ [e]\) has candidates \(\varnothing,b,c,f\), so \(f\) is blue. This uses exactly four differing coordinates. The rest of the three-isolated-candidates proof applies unchanged, with no exchange beyond distance four.

Thus there is a same-color nonisolated candidate at distance two from each endpoint. Each of the four differing directions is active in the cut component of the endpoints. The synchronization invariant puts the candidate in that component. The bridge theorem gives both short witnesses for the replacement, with \(a\) in the first changed pair. This proves the disjoint rewrite using exchange through distance four and no finite verification. [Structural bridge and synchronization](Bridge.md)
