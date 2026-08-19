# Atelier du Paysage 17 – Site web React/TypeScript

Recréation fidèle du site [atelierdupaysage17.fr](https://atelierdupaysage17.fr/) en React + TypeScript + Vite.

## Démarrage

```bash
npm install
npm run dev
```

Le site sera disponible sur http://localhost:5173

## Structure

```
src/
├── components/
│   ├── Header.tsx          # Navigation split + top bar + menu mobile
│   ├── Footer.tsx          # Footer avec carte Google Maps
│   ├── Testimonials.tsx    # Carousel d'avis clients
│   ├── CTABanner.tsx       # Bandeau appel à l'action
│   ├── ImageSlider.tsx     # Carousel d'images
│   ├── BeforeAfterPair.tsx # Comparaison avant/après
│   ├── Lightbox.tsx        # Visionneuse d'images
│   ├── Guarantees.tsx      # Section garanties
│   ├── ServicesGrid.tsx    # Grille des savoir-faire
│   └── ScrollToTop.tsx     # Scroll en haut à chaque changement de page
├── pages/
│   ├── Home.tsx            # Accueil
│   ├── SavoirFaire.tsx     # Nos savoir-faire
│   ├── Conception.tsx      # Conception d'espaces verts
│   ├── Realisations.tsx    # Réalisations (avec onglets par catégorie)
│   ├── Entretien.tsx       # Entretien de jardin
│   ├── Contact.tsx         # Contact (formulaires Devis + Contact)
│   └── MentionsLegales.tsx # Mentions légales
└── index.css               # Styles globaux (CSS variables, composants)
```

## Pages

| Route | Page |
|-------|------|
| `/` | Accueil |
| `/paysagiste-charente-maritime` | Nos savoir-faire |
| `/conception-espace-vert-oleron` | Conception |
| `/amenagement-paysager-oleron` | Réalisations |
| `/entretien-annuel-jardin-17` | Entretien |
| `/contact-paysagiste-17` | Contact |
| `/mentions-legales` | Mentions légales |

## Notes

- Les images sont chargées depuis le site original (CDN WordPress)
- Les formulaires de contact affichent un message de succès (pas d'envoi réel – à brancher sur un backend)
- Le projet est responsive mobile

## Build & déploiement sur GitHub Pages

Construire la version statique du site (dossier `dist/`) :

```bash
./scripts/build-static.sh
# ou simplement
npm run build
```

Le déploiement sur GitHub Pages est automatique : le workflow
[`.github/workflows/deploy.yml`](.github/workflows/deploy.yml) construit le
site et le publie à chaque push sur `main` (ou manuellement depuis l'onglet
**Actions** du dépôt).

**Étape unique à faire côté GitHub** : dans les paramètres du dépôt →
**Settings → Pages**, sélectionner la source **"GitHub Actions"** (au lieu
de "Deploy from a branch"). Une fois cela fait, le site sera disponible à
l'adresse :

```
https://<utilisateur>.github.io/atelier-du-paysage/
```

Détails techniques :

- `vite.config.ts` fixe `base: '/atelier-du-paysage/'` en production, pour
  que les assets se chargent correctement sous ce sous-chemin.
- `BrowserRouter` utilise `basename={import.meta.env.BASE_URL}` (voir
  `src/App.tsx`) pour que les routes (`/contact-paysagiste-17`, etc.)
  fonctionnent sous ce même sous-chemin.
- `public/404.html` + le script dans `index.html` mettent en place le
  contournement standard pour les sites GitHub Pages en mode SPA : accéder
  directement à une URL profonde (ex. lien partagé, rafraîchissement de
  page) fonctionne malgré l'absence de routage côté serveur.
- `public/.nojekyll` désactive le traitement Jekyll de GitHub Pages.
