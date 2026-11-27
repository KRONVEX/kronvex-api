// Zero-dependency Node.js >= 18 example for KRONVEX Public REST API v1
const res = await fetch('https://api.kronvex.org/v1/batch', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    calls: [
      { id: 'search', path: '/v1/search?q=webgpu&limit=3&fields=type,id,title' },
      { id: 'paper1', path: '/v1/research/1/bibtex' },
    ],
  }),
});
const payload = await res.json();
console.log(JSON.stringify(payload, null, 2));
