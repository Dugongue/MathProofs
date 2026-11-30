(function (root, factory) {
  const api = factory();
  if (typeof module === "object" && module.exports) module.exports = api;
  else root.TargetWindow = api;
})(globalThis, function () {
  "use strict";

  function rat(n, d = 1n) {
    if (d === 0n) throw new Error("Division by zero.");
    if (d < 0n) { n = -n; d = -d; }
    if (n === 0n) return { n: 0n, d: 1n };
    let a = n < 0n ? -n : n, b = d;
    while (b) { const remainder = a % b; a = b; b = remainder; }
    return { n: n / a, d: d / a };
  }

  const ZERO = rat(0n), ONE = rat(1n), FOUR = rat(4n);
  const add = (a, b) => rat(a.n * b.d + b.n * a.d, a.d * b.d);
  const sub = (a, b) => rat(a.n * b.d - b.n * a.d, a.d * b.d);
  const mul = (a, b) => rat(a.n * b.n, a.d * b.d);
  const div = (a, b) => rat(a.n * b.d, a.d * b.n);
  const abs = (a) => a.n < 0n ? { n: -a.n, d: a.d } : a;
  const cmp = (a, b) => {
    const v = a.n * b.d - b.n * a.d;
    return v === 0n ? 0 : v < 0n ? -1 : 1;
  };
  const max = (a, b) => cmp(a, b) < 0 ? b : a;
  const min = (a, b) => cmp(a, b) > 0 ? b : a;
  const exact = (a) => a.d === 1n ? String(a.n) : a.n + "/" + a.d;
  const approximate = (a) => Number(a.n) / Number(a.d);

  function parse(value, label = "Value") {
    if (typeof value !== "string") throw new Error(label + " must be a decimal string.");
    const match = /^(-?)(\d{1,8})(?:\.(\d{1,8}))?$/.exec(value.trim());
    if (!match) throw new Error(label + " needs a decimal with up to eight digits on each side.");
    const fraction = match[3] || "";
    const integer = BigInt(match[2] + fraction);
    return rat(match[1] ? -integer : integer, 10n ** BigInt(fraction.length));
  }

  function name(value, label) {
    if (typeof value !== "string" || !value.trim() || value.length > 65) {
      throw new Error(label + " must contain 1 to 65 characters.");
    }
    return value.trim();
  }

  function readModel(model) {
    if (!model || !Array.isArray(model.controls) || !Array.isArray(model.outputs) ||
        model.controls.length !== 2 || model.outputs.length !== 2) {
      throw new Error("Provide two controls and two outputs.");
    }
    const controls = model.controls.map((control, i) => {
      if (!control) throw new Error("Missing control " + (i + 1) + ".");
      const low = parse(control.min, "Control minimum");
      const high = parse(control.max, "Control maximum");
      if (cmp(low, high) >= 0) throw new Error("Each control minimum must be below its maximum.");
      return { label: name(control.label, "Control label"), low, high };
    });
    const outputs = model.outputs.map((output, i) => {
      if (!output || !Array.isArray(output.coefficients) || output.coefficients.length !== 6) {
        throw new Error("Output " + (i + 1) + " needs six coefficients.");
      }
      const scale = parse(output.scale, "Output scale");
      if (scale.n <= 0n) throw new Error("Each output scale must be positive.");
      return {
        label: name(output.label, "Output label"),
        scale,
        coefficients: output.coefficients.map((coefficient) => parse(coefficient, "Coefficient"))
      };
    });
    return { label: name(model.label, "Model label"), controls, outputs };
  }

  function evaluate(output, x, y) {
    const [a, b, c, d, e, f] = output.coefficients;
    return add(a, add(mul(x, add(b, add(mul(d, x), mul(e, y)))), mul(y, add(c, mul(f, y)))));
  }

  const cross = (a, b) => sub(mul(a[0], b[1]), mul(a[1], b[0]));
  const norm = (a) => max(abs(a[0]), abs(a[1]));

  function segment(a, b) {
    const dx = sub(b[0], a[0]), dy = sub(b[1], a[1]);
    let gap = min(norm(a), norm(b));
    for (const [atZero, slope] of [
      [a[0], dx], [a[1], dy],
      [sub(a[0], a[1]), sub(dx, dy)], [add(a[0], a[1]), add(dx, dy)]
    ]) {
      if (!slope.n) continue;
      const t = div(sub(ZERO, atZero), slope);
      if (t.n <= 0n || cmp(t, ONE) >= 0) continue;
      gap = min(gap, norm([add(a[0], mul(t, dx)), add(a[1], mul(t, dy))]));
    }
    let turns = 0;
    if (a[1].n <= 0n && b[1].n > 0n && cross(a, b).n > 0n) turns = 1;
    if (b[1].n <= 0n && a[1].n > 0n && cross(a, b).n < 0n) turns = -1;
    return { gap, turns };
  }

  function triangleHit(a, b, c) {
    const weights = [cross(b, c), cross(c, a), cross(a, b)];
    const total = weights.reduce(add, ZERO);
    if (!total.n || weights.some((w) => w.n * total.n < 0n)) return null;
    return weights.map((w) => div(w, total));
  }

  function interpolationBounds(model, hx, hy) {
    let boundary = ZERO, interior = ZERO;
    for (const output of model.outputs) {
      const [, , , xx, xy, yy] = output.coefficients;
      const xError = mul(abs(xx), mul(hx, hx));
      const yError = mul(abs(yy), mul(hy, hy));
      const mixed = mul(abs(xy), mul(hx, hy));
      const denominator = mul(FOUR, output.scale);
      boundary = max(boundary, div(max(xError, yError), denominator));
      interior = max(interior, div(add(add(xError, yError), mixed), denominator));
    }
    return { boundary, interior };
  }

  function intervals(edges) {
    return edges.map((edge, start) => {
      const spans = [];
      let gap = edge.gap, turns = 0;
      for (let end = start; end < edges.length; end++) {
        gap = min(gap, edges[end].gap);
        turns += edges[end].turns;
        spans[end + 1] = { gap, turns };
      }
      return spans;
    });
  }

  function analyze(model, targets, size = 16) {
    if (!Number.isInteger(size) || size < 2 || size > 24) throw new Error("Grid size must be an integer from 2 to 24.");
    if (!Array.isArray(targets) || targets.length !== 2) throw new Error("Provide two targets.");
    const target = targets.map((value) => parse(value, "Target"));
    const steps = model.controls.map((c) => div(sub(c.high, c.low), rat(BigInt(size))));
    const [xs, ys] = model.controls.map((c, k) => Array.from(
      { length: size + 1 }, (_, i) => add(c.low, mul(steps[k], rat(BigInt(i))))
    ));
    const bounds = interpolationBounds(model, ...steps);
    const points = ys.map((y) => xs.map((x) => model.outputs.map((output, i) =>
      div(sub(evaluate(output, x, y), target[i]), output.scale)
    )));
    const across = points.map((row) => row.slice(0, -1).map((p, i) => segment(p, row[i + 1])));
    const up = xs.map((_, i) => points.slice(0, -1).map((row, j) => segment(row[i], points[j + 1][i])));
    const horizontal = across.map(intervals), vertical = up.map(intervals);

    let best = null, whole = null;
    for (let y0 = 0; y0 < size; y0++) {
      for (let y1 = y0 + 1; y1 <= size; y1++) {
        for (let x0 = 0; x0 < size; x0++) {
          for (let x1 = x0 + 1; x1 <= size; x1++) {
            const bottom = horizontal[y0][x0][x1], top = horizontal[y1][x0][x1];
            const left = vertical[x0][y0][y1], right = vertical[x1][y0][y1];
            const turns = bottom.turns + right.turns - top.turns - left.turns;
            if (!turns) continue;
            const gap = min(min(bottom.gap, top.gap), min(left.gap, right.gap));
            if (!gap.n) continue;
            const rectangle = { x0, x1, y0, y1, turns, gap, area: (x1 - x0) * (y1 - y0) };
            if (rectangle.area === size * size) whole = rectangle;
            const order = best ? cmp(gap, best.gap) : 1;
            if (order > 0 || (order === 0 && rectangle.area < best.area)) best = rectangle;
          }
        }
      }
    }

    let imageGap = null, nominal = null;
    for (let j = 0; j < size; j++) {
      for (let i = 0; i < size; i++) {
        const a = points[j][i], b = points[j][i + 1], c = points[j + 1][i + 1], d = points[j + 1][i];
        const hit = triangleHit(a, b, c);
        const otherHit = triangleHit(a, c, d);
        if (hit || otherHit) {
          imageGap = ZERO;
          const local = best && i >= best.x0 && i < best.x1 && j >= best.y0 && j < best.y1;
          if (!nominal || (local && !nominal.local)) {
            const weights = hit || otherHit;
            const coordinates = hit
              ? [[xs[i], ys[j]], [xs[i + 1], ys[j]], [xs[i + 1], ys[j + 1]]]
              : [[xs[i], ys[j]], [xs[i + 1], ys[j + 1]], [xs[i], ys[j + 1]]];
            nominal = {
              local,
              position: [0, 1].map((k) => coordinates.reduce(
                (sum, p, index) => add(sum, mul(p[k], weights[index])), ZERO
              ))
            };
          }
        } else if (!imageGap || imageGap.n) {
          const gap = min(
            min(across[j][i].gap, across[j + 1][i].gap),
            min(min(up[i][j].gap, up[i + 1][j].gap), segment(a, c).gap)
          );
          imageGap = imageGap ? min(gap, imageGap) : gap;
        }
      }
    }
    return {
      size, target, xs, ys, points, best, whole, nominal, imageGap, bounds,
      hitMargin: best ? max(ZERO, sub(best.gap, bounds.boundary)) : ZERO,
      missMargin: max(ZERO, sub(imageGap, bounds.interior))
    };
  }

  function decide(result, errorText) {
    const error = parse(errorText, "Error allowance");
    if (error.n < 0n) throw new Error("Error allowance must be nonnegative.");
    if (cmp(result.hitMargin, error) > 0) return { state: "hit", error };
    if (cmp(result.missMargin, error) > 0) return { state: "miss", error };
    return { state: "open", error };
  }

  const examples = {
    handbook: {
      label: "NIST wafer deposition model",
      controls: [
        { label: "Coded pressure", min: "-0.70", max: "0.70" },
        { label: "Coded gas ratio", min: "-0.70", max: "0.70" }
      ],
      outputs: [
        { label: "Nonuniformity (%)", scale: "1", coefficients: ["5.9273", "-1.9097", "-0.2241", "0", "1.6862", "0"] },
        { label: "Stress (reported units)", scale: "1", coefficients: ["7.73410", "0.73593", "0.49686", "-0.49426", "0", "0"] }
      ],
      targets: ["5.9273", "7.7341"], error: "0.10"
    },
    folded: {
      label: "Folded two-control example",
      controls: [
        { label: "Horizontal control", min: "-1", max: "1" },
        { label: "Vertical control", min: "-1", max: "1" }
      ],
      outputs: [
        { label: "First reading", scale: "1", coefficients: ["0", "0", "0", "1", "0", "0"] },
        { label: "Second reading", scale: "1", coefficients: ["0", "0", "1", "0", "0", "0"] }
      ],
      targets: ["0.36", "0"], error: "0.20"
    }
  };

  return { readModel, analyze, decide, examples, parse, exact, approximate };
});
