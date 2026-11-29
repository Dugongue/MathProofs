"""Check row-streamed instances against pre-streaming geometry controls."""

import hashlib
import io
import json
import os
import unittest

from cubic_target import cubic_certificate, cubic_target
from generic_cells import sphere
from generic_extract import extract
from generic_facets import compile_system, write_instance
from machine import check_instance


MIXED_ROWS = [
    {"terms": [["u", "v", 1], ["u", "v", -1]], "rhs_basis": []},
    {"terms": [["u", "v", 1]], "rhs_basis": [[0, 0, 1]]},
    {"terms": [["u", "v", -1]], "rhs_basis": [[0, 0, -1]]},
]
CONSTANT_ROWS = [
    {"terms": [], "rhs_basis": [[0, 0, 1]]},
    {"terms": [], "rhs_basis": [[0, 0, -1]]},
]


def pairing_system(equations):
    return {"left_variables": ["u", "unused"], "right_variables": ["v"],
            "equations": equations}


def digest(instance):
    return hashlib.sha256(json.dumps(instance, separators=(",", ":")).encode("ascii")).hexdigest()


class GenericFacetStreamingTests(unittest.TestCase):
    def check_instance(self, target, certificate, rows, expected_digest):
        system = pairing_system(rows)
        target = [list(face) for face in target]
        compiled = compile_system(certificate, system)
        self.assertEqual(digest(compiled), expected_digest)
        labels = [f"vertex-{v}" for v in range(max(max(face) for face in target) + 1)]
        output = io.StringIO()
        write_instance(certificate, system, output, labels,
                       scratch_dir=os.environ.get("MATHPROOF_TEST_SCRATCH"))
        streamed = json.loads(output.getvalue())
        names = {label: v for v, label in enumerate(labels)}
        actual = {"X": sorted(map(tuple, streamed["X"])), "A": sorted(map(tuple, streamed["A"])),
                  "f": [(v, names[label]) for v, label in streamed["f"]]}
        self.assertEqual(digest(actual), expected_digest)
        check_instance(target, actual)

    def test_two_sphere_shared_axes_and_cancelled_row(self):
        target = sphere(2)
        self.check_instance(target, extract(target), MIXED_ROWS,
                            "4c449950ccea3c1450980848b9fb315cd254a835c8b68c938736e35abf5910f2")

    def test_four_sphere_separate_signed_boundaries(self):
        target = sphere(4)
        self.check_instance(target, extract(target), CONSTANT_ROWS,
                            "4ece7cef174b24533324c68202e800c616f8c62ead565854af655d51a2ec87cf")

    def test_cubic_target_with_torsion_multiplier(self):
        self.check_instance(cubic_target(), cubic_certificate(), MIXED_ROWS,
                            "2ddfbdb723a6d5495a7d9bcafafa42ddecc53aaecb0d14baa051891cb55f2ed1")

    def test_writes_first_private_facets_without_reading_second_row(self):
        output = io.StringIO()

        def rows():
            yield MIXED_ROWS[1]
            self.assertTrue(output.getvalue().startswith('{"X":[['))
            self.assertNotIn('"A":', output.getvalue())
            yield MIXED_ROWS[2]

        target = sphere(2)
        write_instance(extract(target), pairing_system(rows()), output, range(4),
                       scratch_dir=os.environ.get("MATHPROOF_TEST_SCRATCH"))
        streamed = json.loads(output.getvalue())
        check_instance(target, streamed)


if __name__ == "__main__":
    unittest.main()
