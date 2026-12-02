// Exact finite tests of the scalar pairing constructions. Run with Node.js.
function check(value, description) {
  if (!value) throw Error(description);
}

function* tuples(items, n, head = []) {
  if (head.length === n) {
    yield head;
    return;
  }
  for (const x of items) yield* tuples(items, n, [...head, x]);
}

function coefficient(x, y, q) {
  return x[0] * y[0] + q * x[1] * y[1];
}

function modularClass(x, m) {
  return ((x % m) + m) % m;
}

function signatures(rows, columns, q, modulus = 0) {
  const out = new Set();
  for (const [a,b] of tuples(rows,2)) {
    for (const [c,d] of tuples(columns,2)) {
      const values = [coefficient(a,c,q),coefficient(a,d,q),coefficient(b,c,q),coefficient(b,d,q)];
      const digits = values.map(v => {
        if (!modulus) return [-1,0,1].includes(v) ? v : 9;
        for (const label of [-1,0,1]) {
          if (modularClass(v-label,modulus) === 0) return label;
        }
        return 9;
      });
      out.add(digits.join(","));
    }
  }
  return [...out].map(s => s.split(",").map(Number));
}

function agrees(labels, matrix) {
  return labels.every((x,i) => x === null || x === matrix[i]);
}

function checkSmallAlphabets() {
  let count = 0;
  for (const q of [2,3,4,5,6,8,9]) {
    const mod = q === 2 ? 4 : q;
    const digits = Array.from({length:mod},(_,i) => i);
    const domain = q === 2 ? [...tuples(digits,2)] : digits.map(x => [x,0]);
    const modular = signatures(domain,domain,q,mod);
    let rows = [[0,0]], columns = [[0,0]];
    for (const sign of [-1,1]) for (const bit of (q === 2 ? [0,1] : [0])) {
      rows.push([sign,sign*bit]);
      columns.push([sign,-sign*bit]);
    }
    const exact = signatures(rows,columns,q);
    for (const labels of tuples([null,-1,0,1],4)) {
      check(modular.some(m => agrees(labels,m)) === exact.some(m => agrees(labels,m)), "signed observations");
      count++;
    }
  }
  return count;
}

function checkColors() {
  let count = 0;
  const colors = [-2,-1,1,2];
  for (let d=1;d<=7;d++) for (let q=1;q<=11;q++) {
    const e=d*q, h=12*e;
    for (const [x,y] of tuples(colors,2)) if (x !== y) {
      const a=h/(d*(x-y)), b=-y*h/(e*(x-y));
      check(Number.isInteger(a) && Number.isInteger(b),"integral color lift");
      check(d*x*a+e*b===h && d*y*a+e*b===0,"edge labels");
      count++;
    }
  }
  for (const [a,b,c,d] of tuples([0,1],4)) {
    const rows = [[(-1)**a,(-1)**a*b],[(-1)**c,(-1)**c*d]];
    const cols = [...tuples([0,1],2)].map(([j,k]) => [(-1)**j,-((-1)**j)*k]);
    const accepted=cols.some(col => coefficient(rows[0],col,2)===1 && coefficient(rows[1],col,2)===-1);
    check(accepted === (a!==c || b!==d),"four signed colors");
    count++;
  }
  return count;
}

function checkDeterminants() {
  let count=0;
  for (const q of [1,2,3,4,6,9]) {
    for(const [u,v,s,t] of tuples([-3,-2,-1,0,1,2,3],4)) {
      const left=[u,q*v], right=[-t,s];
      check(left[0]*right[1]-left[1]*right[0]===coefficient([u,v],[s,t],q),"determinant");
      count++;
    }
  }
  return count;
}

console.log("Signed 2 by 2 partial instances:",checkSmallAlphabets());
console.log("Explicit four-color lift cases:",checkColors());
console.log("Integral determinant conversions:",checkDeterminants());
