"use strict";
const assert = require("node:assert/strict");

function field(prime) {
  const mod = value => ((value % prime) + prime) % prime;
  function power(value, exponent) {
    let result = 1;
    for (let i = 0; i < exponent; i++) result = mod(result * value);
    return result;
  }
  const inverse = value => {
    assert.notEqual(value, 0);
    return power(value, prime - 2);
  };
  const matrix = (rows, columns, entry) =>
    Array.from({ length: rows }, (_, i) =>
      Array.from({ length: columns }, (_, j) => entry(i, j)));
  const product = (left, right) => matrix(left.length, right[0].length, (i, j) =>
    mod(left[i].reduce((sum, value, k) => sum + value * right[k][j], 0)));
  const combine = (left, right, a, b) => matrix(left.length, left[0].length, (i, j) =>
    mod(a * left[i][j] + b * right[i][j]));

  function determinant(source) {
    const dimensions = source.length;
    const values = source.map(row => row.slice());
    let result = 1;
    for (let column = 0; column < dimensions; column++) {
      const pivot = values.findIndex((row, i) => i >= column && row[column] !== 0);
      if (pivot < 0) return 0;
      if (pivot !== column) {
        [values[pivot], values[column]] = [values[column], values[pivot]];
        result = mod(-result);
      }
      const leading = values[column][column];
      result = mod(result * leading);
      const reciprocal = inverse(leading);
      for (let row = column + 1; row < dimensions; row++) {
        const ratio = mod(values[row][column] * reciprocal);
        for (let i = column; i < dimensions; i++) {
          values[row][i] = mod(values[row][i] - ratio * values[column][i]);
        }
      }
    }
    return result;
  }

  function polynomialProduct(left, right, limit) {
    const result = Array(limit).fill(0);
    for (let i = 0; i < left.length; i++) {
      for (let j = 0; j < right.length && i + j < limit; j++) {
        result[i + j] = mod(result[i + j] + left[i] * right[j]);
      }
    }
    return result;
  }

  return { mod, power, inverse, matrix, product, combine, determinant, polynomialProduct };
}

let checks = 0;
for (const prime of [2, 3, 5, 7]) {
  const F = field(prime);
  for (let length = 1; length <= 4; length++) {
    const ident = F.matrix(length, length, (i, j) => Number(i === j));
    const nilpotent = F.matrix(length, length, (i, j) => Number(i === j + 1));
    const exponent = length * (length - 1) / 2;
    for (let a = 1; a < prime; a++) {
      for (let d = 1; d < prime; d++) {
        for (let b = 0; b < prime; b++) {
          const reciprocal = F.inverse(a);
          const ratio = F.mod(d * reciprocal);
          const step = F.mod(-b * reciprocal);
          const substitution = Array.from({ length }, (_, i) =>
            i === 0 ? 0 : F.mod(ratio * F.power(step, i - 1)));
          const columns = [ident[0]];
          for (let i = 1; i < length; i++) {
            columns.push(F.polynomialProduct(columns[i - 1], substitution, length));
          }
          const domain = F.matrix(length, length, (i, j) => columns[j][i]);
          const output = F.product(F.combine(ident, nilpotent, a, b), domain);
          assert.deepEqual(F.product(F.combine(ident, nilpotent, 0, d), domain),
            F.product(output, nilpotent));
          assert.equal(F.determinant(domain), F.power(ratio, exponent));
          assert.equal(F.determinant(output),
            F.mod(F.power(a, length) * F.power(ratio, exponent)));
          checks += 3;
        }
      }
    }

    const xSlice = F.matrix(length + 1, length, (i, j) => Number(i === j));
    const ySlice = F.matrix(length + 1, length, (i, j) => Number(i === j + 1));
    for (let a = 0; a < prime; a++) {
      for (let b = 0; b < prime; b++) {
        for (let c = 0; c < prime; c++) {
          for (let d = 0; d < prime; d++) {
            const delta = F.mod(a * d - b * c);
            if (delta === 0) continue;
            function symmetricPower(degree) {
              const columns = [];
              for (let column = 0; column <= degree; column++) {
                let coefficients = [1];
                for (let i = 0; i < degree - column; i++) {
                  coefficients = F.polynomialProduct(coefficients, [a, c], degree + 1);
                }
                for (let i = 0; i < column; i++) {
                  coefficients = F.polynomialProduct(coefficients, [b, d], degree + 1);
                }
                columns.push(coefficients);
              }
              return F.matrix(degree + 1, degree + 1, (i, j) => columns[j][i]);
            }
            const domain = symmetricPower(length - 1);
            const output = symmetricPower(length);
            assert.deepEqual(F.product(F.combine(xSlice, ySlice, a, c), domain),
              F.product(output, xSlice));
            assert.deepEqual(F.product(F.combine(xSlice, ySlice, b, d), domain),
              F.product(output, ySlice));
            assert.equal(F.determinant(domain), F.power(delta, exponent));
            assert.equal(F.determinant(output), F.power(delta, exponent + length));
            checks += 4;
          }
        }
      }
    }
  }
}

process.stdout.write(JSON.stringify({ checks, status: "passed" }) + "\n");
