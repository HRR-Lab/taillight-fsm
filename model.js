// Each state's Moore output is the six-bit lamp pattern.
const patterns = ['000000','100000','110000','111000','000100','000110','000111'];
function next(state, left, right, reset = false) {
  if (reset) return 0;
  if (state === 0) return left ? 1 : right ? 4 : 0;
  return [0,2,3,0,5,6,0][state];
}
function sequence(left, right, edges = 8) {
  let state = 0;
  const history = [state];
  for (let i=0; i<edges; i++) {
    state = next(state, left, right);
    history.push(state);
  }
  return history;
}
if (typeof module !== 'undefined') module.exports = {patterns,next,sequence};
