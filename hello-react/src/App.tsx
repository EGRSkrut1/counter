import { useState } from 'react'
import './App.css'

function App() {
  const [name, setName] = useState('')
  const [count, setCount] = useState(0)

  return (
    <main className="card">
      <h1>Привет, {name || 'незнакомец'}</h1>
      <input value={name} onChange={(e) => setName(e.target.value)} placeholder="Введите имя" />
      <p>Счётчик: {count}</p>
      <button onClick={() => setCount(count + 1)}>+1</button>
      <button onClick={() => setCount(0)}>Сбросить</button>
    </main>
  )
}

export default App
