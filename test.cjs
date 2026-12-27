const assert = require('node:assert/strict');
const {patterns,next,sequence} = require('./model');
const fs = require('node:fs');
const rtl = fs.readFileSync(__dirname+'/controller.v','utf8');
const names = ['IDLE','L1','L2','L3','R1','R2','R3'];
for (let state=0;state<7;state++) {
  assert(rtl.includes(names[state]+"=6'b"+patterns[state]));
  for (const request of [0,1,2,3]) {
    const args = [state,request & 2,request & 1];
    const expected = [[0,4,1,1][request],2,3,0,5,6,0][state];
    assert.equal(next(...args),expected);
    assert.equal(next(...args,true),0);
  }
}
assert.deepEqual(sequence(true,true),[0,1,2,3,0,1,2,3,0]);
assert.deepEqual(sequence(false,true,4).map(i=>patterns[i]),['000000','000100','000110','000111','000000']);
console.log('PASS: 28 input/state pairs with and without reset, two traces and RTL encodings');
