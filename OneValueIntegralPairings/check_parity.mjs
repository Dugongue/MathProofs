// Finite exact tests for the Boolean incidence and Walsh table factorizations.
function popcount(value) {
  let count=0;
  while (value>0) { count+=value%2; value=Math.floor(value/2); }
  return count;
}

function assert(value, text) {
  if (!value) throw Error(text);
}

function factorization(k, signed) {
  const n=2**k;
  const start=signed ? 0 : 1;
  let tested=0;
  for (let a=start; a<n; a++) for (let b=start; b<n; b++) {
    const intersection=a&b;
    let sum=0;
    for (let subset=start; subset<n; subset++) if ((subset&intersection)===subset) {
      sum+=(-2)**(popcount(subset)-(signed ? 0 : 1));
    }
    const parity=popcount(intersection)%2;
    const expected=signed ? (-1)**parity : parity;
    assert(sum===expected,"zeta factorization");
    tested++;
  }
  return tested;
}

function testColors(k) {
  const n=2**k;
  let compared=0;
  for (let a=1; a<n; a++) for (let b=1; b<n; b++) {
    let distinct=false;
    for (let c=0; c<n; c++) if (popcount(a&c)%2===1 && popcount(b&c)%2===0) distinct=true;
    assert(distinct===(a!==b),"positive edge functional");
    compared++;
  }
  for (let a=0; a<2*n; a++) for (let b=0; b<2*n; b++) {
    let distinct=false;
    for (let e=0; e<n; e++) if (popcount(e)<=1) {
      const fa=(Math.floor(a/n)+popcount(a&e))%2;
      const fb=(Math.floor(b/n)+popcount(b&e))%2;
      if (fa!==fb) distinct=true;
    }
    assert(distinct===(a!==b),"signed edge functional");
    compared++;
  }
  return compared;
}

function tests() {
  let positive=0, signed=0, colors=0;
  for (let k=1;k<=6;k++) {
    positive+=factorization(k,false);
    signed+=factorization(k,true);
    if (k<=4) colors+=testColors(k);
  }
  return {positive, signed, colors};
}

console.log(tests());
