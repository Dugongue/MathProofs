# Replay the dimension-eight certificate

Files with a proof-file marker contain one source or certificate. To extract them all, save the following code as unpack.py in the directory containing these Markdown files and run it with Python. The extractor checks each marked file against its SHA-256 and refuses to overwrite a different file.

~~~~python
import hashlib
from pathlib import Path, PurePosixPath
import re

root = Path(__file__).resolve().parent
for doc in root.glob("*.md"):
    raw = doc.read_bytes()
    markers = re.search(
        rb"<!-- proof-file: ([\w./-]+) -->\n<!-- proof-sha256: ([a-f0-9]{64}) -->\n"
        rb"\n~~~~[a-z]+\n", raw)
    if markers is None:
        continue
    name = PurePosixPath(markers[1].decode("ascii"))
    assert not name.is_absolute() and ".." not in name.parts
    assert raw.endswith(b"~~~~\n")
    data = raw[markers.end():-5]
    assert hashlib.sha256(data).hexdigest().encode() == markers[2]
    target = root.joinpath(*name.parts)
    if target.exists():
        assert target.read_bytes() == data
    else:
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(data)
~~~~

## Eight opposite-edge types

~~~~text
python CoreEdgeCheckQW.py
~~~~

This standard-library checker reconstructs all necessary clauses and checks the six compact proofs by reverse unit propagation. It also checks the two geometric disconnections by breadth-first search.

## Independent opposite phase

Build the red-center path enumerator with a C++20 compiler. The formula generator uses python-sat. The proof is checked separately by DRAT-trim.

~~~~text
g++ -std=c++20 -O3 OddGeodesic.cpp -o OddGeodesic
./OddGeodesic 6 0 10000 20 > skeletons.txt
python OddGeodesicReplay.py skeletons.txt
python OddGeodesicCheck.py skeletons.txt odd-final
drat-trim odd-final.cnf odd-final.drup
~~~~

In Windows PowerShell, use the executable suffix and pipe the enumerator output to Set-Content with ASCII encoding. The Python replay compares every emitted path and its forced literals. The normalized scan emits 932 assignments. The recorded proper-face refinements are supplied with the sources.

The projection to one parity uses the obstruction classification through dimension seven. Replay the four-cube census, the exclusions in dimensions five and six, and the seven-cube classification with the following sources.

~~~~text
python Census.py
g++ -std=c++20 -O3 FourFaceLocalization.cpp -o FourFaceLocalization
./FourFaceLocalization
python SevenClassification.py --certificate seven
drat-trim seven.cnf seven.drup
~~~~

## Verify the upper bound

~~~~text
python NineWitness.py
~~~~

The verifier checks both ordinary exchange hypotheses, the exhibited cut path, and every proper face. It reports exactly twelve bad pairs on the full cube.
