import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// Nom du dépôt GitHub : l'URL de la page de projet GitHub Pages sera
// https://<utilisateur>.github.io/atelier-du-paysage/
// On garde "/" en local (npm run dev) et on bascule sur "/atelier-du-paysage/"
// uniquement lors du build de production (npm run build / CI GitHub Actions).
const repoBase = '/atelier-du-paysage/'

export default defineConfig(({ command }) => ({
  plugins: [react()],
  base: command === 'build' ? repoBase : '/',
}))
