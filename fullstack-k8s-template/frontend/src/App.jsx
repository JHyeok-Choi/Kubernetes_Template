import { useEffect, useState } from 'react'
import './App.css'

import { fetchBackendHello, fetchUsers, getApiBaseUrl } from './lib/api'

function App() {
  const [helloData, setHelloData] = useState(null)
  const [users, setUsers] = useState([])
  const [status, setStatus] = useState('loading')
  const [errorMessage, setErrorMessage] = useState('')

  useEffect(() => {
    async function loadData() {
      try {
        setStatus('loading')
        setErrorMessage('')

        const [helloResult, usersResult] = await Promise.all([
          fetchBackendHello(),
          fetchUsers(),
        ])

        setHelloData(helloResult)
        setUsers(usersResult)
        setStatus('success')
      } catch (error) {
        setHelloData(null)
        setUsers([])
        setStatus('error')
        setErrorMessage(error.message)
      }
    }

    loadData()
  }, [])

  return (
    <main className="page">
      <section className="card">
        <p className="eyebrow">Fullstack Kubernetes Template</p>

        <h1>React + FastAPI + PostgreSQL</h1>

        <p className="description">
          This React frontend is calling FastAPI, and FastAPI is reading user
          data from PostgreSQL running inside Kubernetes.
        </p>

        <div className="info-grid">
          <div>
            <strong>Frontend</strong>
            <span>React JavaScript</span>
          </div>

          <div>
            <strong>Backend</strong>
            <span>FastAPI + SQLAlchemy</span>
          </div>

          <div>
            <strong>Database</strong>
            <span>PostgreSQL StatefulSet</span>
          </div>

          <div>
            <strong>API Base URL</strong>
            <span>{getApiBaseUrl()}</span>
          </div>

          <div>
            <strong>Hello API</strong>
            <span>/api/hello</span>
          </div>

          <div>
            <strong>Users API</strong>
            <span>/api/users</span>
          </div>
        </div>

        <section className="api-panel">
          <div className="api-panel-header">
            <h2>Backend Status</h2>
            <span className={`status-badge ${status}`}>{status}</span>
          </div>

          {status === 'loading' && (
            <p className="muted">Calling FastAPI backend...</p>
          )}

          {status === 'error' && (
            <div className="error-box">
              <strong>Request failed</strong>
              <p>{errorMessage}</p>
            </div>
          )}

          {status === 'success' && helloData && (
            <pre>{JSON.stringify(helloData, null, 2)}</pre>
          )}
        </section>

        <section className="users-panel">
          <div className="users-panel-header">
            <div>
              <p className="eyebrow small">PostgreSQL Data</p>
              <h2>Users</h2>
            </div>

            <span className="count-badge">{users.length} users</span>
          </div>

          {status === 'success' && users.length === 0 && (
            <p className="muted">No users found.</p>
          )}

          {status === 'success' && users.length > 0 && (
            <div className="user-list">
              {users.map((user) => (
                <article className="user-card" key={user.id}>
                  <div className="avatar">{user.name.slice(0, 1)}</div>

                  <div>
                    <h3>{user.name}</h3>
                    <p>{user.email}</p>
                    <span>ID: {user.id}</span>
                  </div>
                </article>
              ))}
            </div>
          )}
        </section>
      </section>
    </main>
  )
}

export default App
