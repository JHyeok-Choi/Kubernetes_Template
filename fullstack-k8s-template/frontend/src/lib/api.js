const API_BASE_URL = (
  import.meta.env.VITE_API_BASE_URL || 'http://api.lab'
).replace(/\/$/, '')

async function request(path) {
  const response = await fetch(`${API_BASE_URL}${path}`)

  if (!response.ok) {
    throw new Error(`Request failed: ${response.status} ${response.statusText}`)
  }

  return response.json()
}

export async function fetchBackendHello() {
  return request('/api/hello')
}

export async function fetchUsers() {
  return request('/api/users')
}

export function getApiBaseUrl() {
  return API_BASE_URL
}
