---
paths:
  - "src/frontend/**"
  - "src/web/**"
---

# Web Frontend Rules

## Rules

1. **Semantic HTML**: Use proper elements (`<nav>`, `<main>`, `<article>`, `<button>`, `<a>`)
2. **Accessibility**: All interactive elements keyboard accessible, ARIA labels where needed
3. **Performance**: Lazy load below-the-fold images and components
4. **Bundles**: Code split by route, max initial bundle < 200KB gzipped
5. **State**: React Query / SWR for server state, minimal global client state
6. **Forms**: Use React Hook Form / equivalent with proper validation
7. **CSS**: No inline styles without justification; use Tailwind or styled-components
8. **Images**: Use modern formats (WebP/AVIF), provide alt text, lazy loading
9. **SEO**: SSR/SSG for SEO-critical pages, proper meta tags on every page
10. **Error Handling**: Error boundaries on React, fallback UI for all error states