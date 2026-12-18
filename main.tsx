import React from 'react';
import { createRoot } from 'react-dom/client';
import './style.css';

function App() {
  return <main className="shell">
    <header><div className="mark">GEA</div><span>VOICE STUDIO</span><button>Mi biblioteca</button></header>
    <section className="hero">
      <p className="eyebrow">ESTUDIO DE VOZ CON IA</p>
      <h1>Tu voz, tu creatividad.<br/><em>Un estudio sin límites.</em></h1>
      <p className="intro">Generá audio, transcribí grabaciones y administrá perfiles de voz autorizados desde un solo lugar.</p>
      <div className="actions"><button className="primary">Crear audio</button><button className="secondary">Transcribir audio</button></div>
    </section>
    <section className="grid">
      {[
        ['01','Texto a voz','Convertí texto en audio.'],
        ['02','Clonar mi voz','Creá un perfil con consentimiento.'],
        ['03','Convertir voz','Transformá audio autorizado.'],
        ['04','Transcribir','Obtené texto desde una grabación.']
      ].map(([n,t,d]) => <article key={n}><small>{n}</small><h2>{t}</h2><p>{d}</p><span className="arrow">↗</span></article>)}
    </section>
    <footer>GEA VOICE STUDIO · PROTOTIPO INICIAL</footer>
  </main>;
}

createRoot(document.getElementById('root')!).render(<React.StrictMode><App /></React.StrictMode>);
