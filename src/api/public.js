async function request(path) {
  const response = await fetch(path);
  const body = await response.json();
  if (!response.ok || body.code !== 200) {
    throw new Error(body.message || 'request failed');
  }
  return body.data;
}

export const publicApi = {
  tools: () => request('/api/public/tools'),
  articles: () => request('/api/public/articles')
};
