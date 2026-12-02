"use strict";

// A reproducible finite-field witness for the independence of every proper
// one-edge deletion in the nine sharp rank-three separator examples.
const assert = require("node:assert/strict");

const prime = 1_000_003;
let seed = 735_131;

function nextFactorCoordinate() {
    seed = (48_271 * seed) % 2_147_483_647;
    return seed % prime;
}

function modulo(value) {
    return ((value % prime) + prime) % prime;
}

function power(base, exponent) {
    let result = 1;
    while (exponent > 0) {
        if (exponent % 2 === 1) {
            result = (result * base) % prime;
        }
        base = (base * base) % prime;
        exponent = Math.floor(exponent / 2);
    }
    return result;
}

function rank(matrix) {
    const rows = matrix.map((row) => row.slice());
    const width = rows[0].length;
    let rankSoFar = 0;

    for (let column = 0; column < width && rankSoFar < rows.length; column++) {
        let pivot = rankSoFar;
        while (pivot < rows.length && rows[pivot][column] === 0) {
            pivot++;
        }
        if (pivot === rows.length) {
            continue;
        }

        [rows[rankSoFar], rows[pivot]] = [rows[pivot], rows[rankSoFar]];
        const pivotRow = rows[rankSoFar];
        const inverse = power(pivotRow[column], prime - 2);
        for (let entry = column; entry < width; entry++) {
            pivotRow[entry] = (pivotRow[entry] * inverse) % prime;
        }
        for (let index = rankSoFar + 1; index < rows.length; index++) {
            const row = rows[index];
            const multiplier = row[column];
            if (multiplier !== 0) {
                for (let entry = column; entry < width; entry++) {
                    row[entry] = modulo(row[entry] - multiplier * pivotRow[entry]);
                }
            }
        }
        rankSoFar++;
    }
    return rankSoFar;
}

function factors(count) {
    return Array.from({length: count}, () => [
        nextFactorCoordinate(),
        nextFactorCoordinate(),
        nextFactorCoordinate(),
    ]);
}

function jacobian(sharedRows, sharedColumns) {
    const pieces = sharedRows * sharedColumns + 1;
    const rowCount = sharedRows + pieces * (4 - sharedRows);
    const columnCount = sharedColumns + pieces * (4 - sharedColumns);
    const rowFactors = factors(rowCount);
    const columnFactors = factors(columnCount);
    const observationRows = [];

    for (let piece = 0; piece < pieces; piece++) {
        for (let row = 0; row < 4; row++) {
            for (let column = 0; column < 4; column++) {
                if (row < sharedRows && column < sharedColumns) {
                    continue;
                }

                const rowIndex = row < sharedRows ? row : piece * (4 - sharedRows) + row;
                const columnIndex = column < sharedColumns
                    ? column
                    : piece * (4 - sharedColumns) + column;
                const derivative = Array(3 * (rowCount + columnCount)).fill(0);
                for (let coordinate = 0; coordinate < 3; coordinate++) {
                    derivative[3 * rowIndex + coordinate] = columnFactors[columnIndex][coordinate];
                    derivative[3 * (rowCount + columnIndex) + coordinate] =
                        rowFactors[rowIndex][coordinate];
                }
                observationRows.push(derivative);
            }
        }
    }

    return observationRows;
}

const results = [];
for (let sharedRows = 1; sharedRows <= 3; sharedRows++) {
    for (let sharedColumns = 1; sharedColumns <= 3; sharedColumns++) {
        const matrix = jacobian(sharedRows, sharedColumns);
        const expected = matrix.length - 1;
        const fullRank = rank(matrix);
        assert.equal(fullRank, expected);

        for (let removed = 0; removed < matrix.length; removed++) {
            const deletion = matrix.filter((_, index) => index !== removed);
            assert.equal(
                rank(deletion),
                expected,
                `Dependent deletion ${removed} at separator (${sharedRows}, ${sharedColumns})`,
            );
        }

        results.push({
            sharedRows,
            sharedColumns,
            edges: matrix.length,
            fullRank,
            independentDeletions: matrix.length,
        });
    }
}

console.table(results);
console.log(`Verified ${results.reduce((total, entry) => total + entry.edges, 0)} deletions.`);
