"use strict";

const assert = require("node:assert/strict");
const test = require("node:test");
const { readModel, analyze, decide, exact, approximate, examples } = require("./certifier");

function affine(outputs, scales = ["1", "1"]) {
  return readModel({
    label: "Affine example",
    controls: [
      { label: "Horizontal", min: "-1", max: "1" },
      { label: "Vertical", min: "-1", max: "1" }
    ],
    outputs: outputs.map((coefficients, i) => ({
      label: "Output " + (i + 1), scale: scales[i], coefficients: [...coefficients, "0", "0", "0"]
    }))
  });
}

const identity = affine([["0", "1", "0"], ["0", "0", "1"]]);

test("identity gives exact strict certificate limits", () => {
  const report = analyze(identity, ["0.25", "-0.25"], 4);
  assert.equal(exact(report.hitMargin), "3/4");
  assert.equal(decide(report, "0.74999999").state, "hit");
  assert.equal(decide(report, "0.75").state, "open");
  assert.deepEqual(report.nominal.position.map(exact), ["1/4", "-1/4"]);
});

test("target beyond the image is excluded below its exact distance", () => {
  const report = analyze(identity, ["1.50", "0.3"], 4);
  assert.equal(exact(report.missMargin), "1/2");
  assert.equal(decide(report, "0.49").state, "miss");
  assert.equal(decide(report, "0.50").state, "open");
});

test("output scales apply to different physical units", () => {
  const scaled = affine([["0", "1", "0"], ["0", "0", "1"]], ["4", "2"]);
  const report = analyze(scaled, ["0", "0"], 4);
  assert.equal(exact(report.hitMargin), "1/4");
  assert.equal(decide(report, "0.24").state, "hit");
});

test("a localized folded image certifies where the whole boundary cancels", () => {
  const report = analyze(readModel(examples.folded), examples.folded.targets);
  assert.equal(report.whole, null);
  assert.equal(Math.abs(report.best.turns), 1);
  assert.equal(exact(report.hitMargin), "2279/6400");
  assert.equal(decide(report, "0.20").state, "hit");
});

test("the NIST center query changes verdict with stated model error", () => {
  const report = analyze(readModel(examples.handbook), examples.handbook.targets);
  assert.equal(exact(report.hitMargin), "60277115079727/674684160000000");
  assert.equal(decide(report, "0.05").state, "hit");
  assert.equal(decide(report, "0.10").state, "open");
  assert.ok(approximate(report.hitMargin) > 0.089);
  assert.ok(approximate(report.hitMargin) < 0.090);
});

test("a degenerate response image can rule out targets but has no degree", () => {
  const line = affine([["0", "1", "0"], ["0", "0", "0"]]);
  const report = analyze(line, ["0", "1.25"], 4);
  assert.equal(report.best, null);
  assert.equal(exact(report.missMargin), "5/4");
  assert.equal(decide(report, "1.24").state, "miss");
  assert.equal(decide(analyze(line, ["0", "0"], 4), "0").state, "open");
});

test("reversing orientation reverses winding and preserves the guarantee", () => {
  const report = analyze(affine([["0", "-1", "0"], ["0", "0", "1"]]), ["0", "0"], 4);
  assert.equal(report.best.turns, -1);
  assert.equal(decide(report, "0.20").state, "hit");
});

test("oblique affine images have an exact segment minimum", () => {
  const shear = affine([["0", "1", "1"], ["0", "0", "1"]]);
  const center = analyze(shear, ["0", "0"], 5);
  assert.equal(exact(center.hitMargin), "1/2");
  assert.equal(decide(center, "0.49").state, "hit");
  const outside = analyze(shear, ["0", "1.25"], 5);
  assert.equal(exact(outside.missMargin), "1/4");
});

test("quadratic interior and coordinate-edge costs are kept distinct", () => {
  const report = analyze(readModel(examples.handbook), examples.handbook.targets);
  assert.ok(approximate(report.bounds.boundary) < approximate(report.bounds.interior));
  const finer = analyze(readModel(examples.handbook), examples.handbook.targets, 8);
  assert.equal(approximate(finer.bounds.boundary), 4 * approximate(report.bounds.boundary));
  assert.equal(approximate(finer.bounds.interior), 4 * approximate(report.bounds.interior));
});

test("rejects invalid scales, decimal forms, grids, ranges, and allowances", () => {
  const invalid = structuredClone(examples.folded);
  invalid.outputs[1].scale = "0";
  assert.throws(() => readModel(invalid), /scale must be positive/);
  invalid.outputs[1].scale = "1";
  invalid.controls[1].min = "2";
  assert.throws(() => readModel(invalid), /minimum must be below/);
  assert.throws(() => analyze(identity, ["1e-3", "0"], 4), /decimal/);
  assert.throws(() => analyze(identity, ["0", "0"], 25), /Grid size/);
  assert.throws(() => decide(analyze(identity, ["0", "0"], 4), "-0.1"), /nonnegative/);
});
