"use strict";

const { readModel, analyze, decide, examples, exact, approximate } = window.TargetWindow;
const field = (id) => document.getElementById(id);
const controls = [field("first"), field("second")];
const allowance = field("allowance");
const responseChart = field("responses"), settingsChart = field("settings");
const steps = 16;
let model, activeModel, importedModel, result, verdict, previousTargets;

const short = (number) => new Intl.NumberFormat("en-US", {
  maximumSignificantDigits: 5,
  notation: Math.abs(number) && (Math.abs(number) < 0.0001 || Math.abs(number) >= 1e6) ? "scientific" : "standard"
}).format(number);
const value = (rational) => short(approximate(rational));

function updateModel(raw) {
  model = readModel(raw);
  activeModel = raw;
  controls[0].value = raw.targets?.[0] ?? "";
  controls[1].value = raw.targets?.[1] ?? "";
  allowance.value = raw.error ?? "0";
  field("first-label").textContent = model.outputs[0].label + " target";
  field("second-label").textContent = model.outputs[1].label + " target";
  const scales = model.outputs.map((output) => value(output.scale));
  field("error-help").textContent = "Allowed change in each output equals this number times its scale (" +
    scales.join(" and ") + ") at every setting.";
  const historical = raw === examples.handbook;
  field("quick-actions").hidden = !historical;
  const note = field("model-note");
  note.replaceChildren();
  if (historical) {
    note.append("Historical illustration using NIST’s fitted equations. One measured center run differs from the fitted nonuniformity by 0.9273 percentage points. The test allowances are scenarios. The model omits wafer peeling. ");
    const source = document.createElement("a");
    source.textContent = "Read the NIST case";
    source.href = "https://itl.nist.gov/div898/handbook/pri/section4/pri473.htm";
    note.append(source);
  } else {
    note.textContent = raw === examples.folded
      ? "This synthetic response folds over itself. Searching smaller windows can find a guarantee when opposite crossings cancel at the full boundary."
      : "The guarantee depends on the declared error bound across the entire setting range. Use ranges and error bounds supported by calibration.";
  }
  result = null;
  if (controls.every((control) => control.value)) run();
  else clearDecision("Enter two response targets to evaluate this model.");
}

function run() {
  try {
    const targets = controls.map((control) => control.value.trim());
    const key = JSON.stringify(targets);
    if (!result || key !== previousTargets) {
      const fresh = analyze(model, targets, steps);
      result = fresh;
      previousTargets = key;
    }
    verdict = decide(result, allowance.value.trim());
    showDecision();
  } catch (error) {
    clearDecision("Waiting for valid inputs", error.message);
  }
}

function clearDecision(heading, message = "") {
  verdict = null;
  field("verdict").dataset.state = "open";
  field("decision").textContent = heading;
  field("meaning").textContent = "";
  field("message").hidden = !message;
  field("message").textContent = message;
  field("report").disabled = true;
  for (const id of ["margin", "selected", "mesh-error"]) {
    field(id).textContent = "—";
    field(id).removeAttribute("title");
  }
  field("window-summary").replaceChildren();
  drawBoth();
}

function showDecision() {
  const { state, error } = verdict;
  field("message").hidden = true;
  field("verdict").dataset.state = state;
  const explanations = {
    hit: ["Target guaranteed somewhere", "Every continuous response within the stated error bound hits both targets at some setting in the window. Retune within the window to locate that setting."],
    miss: ["Target ruled out", "No continuous response within the stated error bound reaches both targets in the supplied setting range. Change the target or test a wider calibrated range."],
    open: ["Inconclusive at this allowance", "The supplied allowance is too large for the available certificate, or no search window gives one. Check the error bound or use a better-calibrated setting range."]
  };
  [field("decision").textContent, field("meaning").textContent] = explanations[state];
  const margin = state === "miss" || (!result.hitMargin.n && result.missMargin.n) ? result.missMargin : result.hitMargin;
  field("margin").textContent = margin.n ? "≈ " + value(margin) : "—";
  field("margin").title = margin.n ? "Strict upper limit: " + exact(margin) : "No positive allowance certified";
  field("selected").textContent = value(error);
  field("selected").title = exact(error);
  const excludes = state === "miss" || (!result.hitMargin.n && result.missMargin.n);
  const gridError = excludes ? result.bounds.interior : result.bounds.boundary;
  field("mesh-label").textContent = excludes ? "Grid error over setting range" : "Grid error on window boundary";
  field("mesh-error").textContent = value(gridError);
  field("mesh-error").title = exact(gridError);
  field("report").disabled = false;
  const summary = field("window-summary");
  summary.replaceChildren();
  if (result.best) {
    const { x0, x1, y0, y1 } = result.best;
    const title = document.createElement("strong");
    title.textContent = state === "hit" ? "Certified window. " : "Candidate window. ";
    summary.append(title, model.controls[0].label + " " + value(result.xs[x0]) + " to " + value(result.xs[x1]) +
      " · " + model.controls[1].label + " " + value(result.ys[y0]) + " to " + value(result.ys[y1]) + ".");
    summary.title = [result.xs[x0], result.xs[x1], result.ys[y0], result.ys[y1]].map(exact).join(", ");
  } else {
    summary.removeAttribute("title");
  }
  drawBoth();
}

function plot(canvas, bounds, labels, draw) {
  const pixels = canvas.getBoundingClientRect();
  if (!pixels.width || !pixels.height) return;
  const w = pixels.width, h = pixels.height;
  const scale = window.devicePixelRatio || 1;
  canvas.width = Math.round(w * scale);
  canvas.height = Math.round(h * scale);
  const context = canvas.getContext("2d");
  context.scale(scale, scale);
  if (!bounds) return;

  const [minX, maxX, minY, maxY] = bounds;
  const left = 68, right = w - 11, top = 9, bottom = h - 40;
  const x = (n) => left + (right - left) * (maxX === minX ? .5 : (n - minX) / (maxX - minX));
  const y = (n) => bottom - (bottom - top) * (maxY === minY ? .5 : (n - minY) / (maxY - minY));
  const box = (a, b, c, d, fill, stroke) => {
    const width = x(b) - x(a), height = y(c) - y(d);
    if (fill) { context.fillStyle = fill; context.fillRect(x(a), y(d), width, height); }
    if (stroke) { context.strokeStyle = stroke; context.strokeRect(x(a), y(d), width, height); }
  };
  const line = (points, color, weight = 1) => {
    if (points.length < 2) return;
    context.beginPath();
    context.moveTo(x(points[0][0]), y(points[0][1]));
    for (const [a, b] of points.slice(1)) context.lineTo(x(a), y(b));
    context.strokeStyle = color;
    context.lineWidth = weight;
    context.stroke();
  };
  const dot = (a, b, color) => {
    context.beginPath();
    context.arc(x(a), y(b), 3.8, 0, Math.PI * 2);
    context.fillStyle = color;
    context.fill();
  };
  context.font = "10px Segoe UI, sans-serif";
  for (let i = 0; i <= 2; i++) {
    const a = minX + i * (maxX - minX) / 2, b = minY + i * (maxY - minY) / 2;
    line([[a, minY], [a, maxY]], "#e6efeb");
    line([[minX, b], [maxX, b]], "#e6efeb");
    context.fillStyle = "#405d64";
    context.textAlign = i === 0 ? "left" : i === 2 ? "right" : "center";
    context.fillText(short(a), x(a), bottom + 14, 57);
    context.textAlign = "right";
    context.fillText(short(b), left - 5, y(b) + 3, 45);
  }
  context.save();
  context.beginPath();
  context.rect(left - 1, top - 1, right - left + 2, bottom - top + 2);
  context.clip();
  draw({ line, box, dot });
  context.restore();
  context.fillStyle = "#28474d";
  context.font = "11px Segoe UI, sans-serif";
  context.textAlign = "center";
  context.fillText(labels[0], (left + right) / 2, h - 7, right - left + 9);
  context.translate(10, (top + bottom) / 2);
  context.rotate(-Math.PI / 2);
  context.fillText(labels[1], 0, 0, bottom - top + 10);
}

function drawBoth() {
  if (!result || !verdict) {
    plot(responseChart);
    plot(settingsChart);
    return;
  }
  const points = result.points.map((row) => row.map((p) => p.map(approximate)));
  const size = result.size;
  const e = approximate(verdict.error);
  const all = points.flat();
  const a = all.map((p) => p[0]), b = all.map((p) => p[1]);
  const loX = Math.min(-e, ...a), hiX = Math.max(e, ...a), loY = Math.min(-e, ...b), hiY = Math.max(e, ...b);
  const px = (hiX - loX || 1) * .09, py = (hiY - loY || 1) * .09;
  const selected = result.best;
  const color = "#286384";
  plot(responseChart, [loX - px, hiX + px, loY - py, hiY + py],
    ["First response offset (scaled)", "Second response offset (scaled)"], ({ line, box, dot }) => {
      box(-e, e, -e, e, "#fbe8e3", "#b2442e");
      for (let i = 0; i <= size; i += 2) {
        line(points[i], "#c8dad8");
        line(points.map((row) => row[i]), "#c8dad8");
      }
      if (selected) {
        const { x0, x1, y0, y1 } = selected;
        line(points[y0].slice(x0, x1 + 1), color, 2.1);
        line(points[y1].slice(x0, x1 + 1), color, 2.1);
        line(points.slice(y0, y1 + 1).map((row) => row[x0]), color, 2.1);
        line(points.slice(y0, y1 + 1).map((row) => row[x1]), color, 2.1);
      }
      dot(0, 0, "#a23726");
    });
  const xs = result.xs.map(approximate), ys = result.ys.map(approximate);
  plot(settingsChart, [xs[0], xs[size], ys[0], ys[size]], model.controls.map((control) => control.label), ({ box, dot }) => {
    if (selected) {
      box(xs[selected.x0], xs[selected.x1], ys[selected.y0], ys[selected.y1], "#e2eef3", color);
    }
    if (result.nominal) dot(...result.nominal.position.map(approximate), "#1a6450");
  });
}

field("query").addEventListener("submit", (event) => { event.preventDefault(); run(); });
for (const input of [...controls, allowance]) {
  input.addEventListener("input", () => clearDecision("Run the check with the updated inputs"));
}
field("example").addEventListener("change", (event) => {
  updateModel(event.target.value === "custom" ? importedModel : examples[event.target.value]);
});
field("quick-actions").addEventListener("click", (event) => {
  if (!event.target.dataset.error) return;
  allowance.value = event.target.dataset.error;
  run();
});
field("upload").addEventListener("change", async (event) => {
  const file = event.target.files[0];
  if (!file) return;
  try {
    if (file.size > 65536) throw new Error("Choose a model file smaller than 64 KB.");
    const raw = JSON.parse(await file.text());
    readModel(raw);
    importedModel = raw;
    const custom = field("example").querySelector('[value="custom"]');
    custom.disabled = false;
    custom.textContent = raw.label;
    field("example").value = "custom";
    updateModel(raw);
  } catch (error) {
    clearDecision("Could not import the model", error.message);
  } finally {
    event.target.value = "";
  }
});
function downloadJson(name, data) {
  const url = URL.createObjectURL(new Blob([JSON.stringify(data, null, 2) + "\n"],
    { type: "application/json" }));
  const link = document.createElement("a");
  link.href = url;
  link.download = name;
  link.click();
  setTimeout(() => URL.revokeObjectURL(url), 5000);
}
field("download").addEventListener("click", () => downloadJson("target-window-model.json", examples.folded));
field("report").addEventListener("click", () => {
  if (!verdict) return;
  const best = result.best;
  downloadJson("target-window-result.json", {
    method: "rational-grid-degree-v1",
    model: activeModel,
    targets: result.target.map(exact),
    errorAllowance: exact(verdict.error),
    state: verdict.state,
    gridPerAxis: result.size,
    hitLimitExclusive: exact(result.hitMargin),
    exclusionLimitExclusive: exact(result.missMargin),
    boundaryInterpolationError: exact(result.bounds.boundary),
    domainInterpolationError: exact(result.bounds.interior),
    window: best ? {
      x: [result.xs[best.x0], result.xs[best.x1]].map(exact),
      y: [result.ys[best.y0], result.ys[best.y1]].map(exact),
      winding: best.turns,
      boundaryGap: exact(best.gap)
    } : null
  });
});
new ResizeObserver(drawBoth).observe(responseChart);
new ResizeObserver(drawBoth).observe(settingsChart);
updateModel(examples.handbook);
