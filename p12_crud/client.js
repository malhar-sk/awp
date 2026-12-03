// HOW TO RUN (second cmd / terminal window, inside this folder, while server.js is running):
// node client.js
// You should see 4 numbered steps: CREATE (201), READ (200), UPDATE (200), DELETE (200).
//
// P12 - Test client: calls every CRUD route of server.js with fetch (Node 18 or newer).
const URL = 'http://localhost:' + (process.env.PORT || 3000) + '/api/assignments';

async function call(method, url, body) {
  const res = await fetch(url, {
    method,
    headers: { 'Content-Type': 'application/json' },
    body: body && JSON.stringify(body)
  });
  return { status: res.status, data: await res.json() };
}

(async () => {
  let r = await call('POST', URL, { title: 'AWP Lab 12', subject: 'AWP' });
  console.log('1. CREATE', r.status, r.data);
  const id = r.data._id;

  r = await call('GET', URL);
  console.log('2. READ  ', r.status, r.data.length + ' assignment(s)');

  r = await call('PUT', URL + '/' + id, { status: 'submitted' });
  console.log('3. UPDATE', r.status, 'status is now', r.data.status);

  r = await call('DELETE', URL + '/' + id);
  console.log('4. DELETE', r.status, r.data);
})().catch(e => console.error('Could not reach the server - is server.js running?', e.message));
