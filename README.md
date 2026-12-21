# ptothandras.com

P. Tóth András személyes oldala: a közösségi profiljai és a projektjei egy statikus `index.html`-ben
(inline CSS, nincs build).

## Helyben

Nyisd meg az `index.html`-t a böngészőben, vagy:

```bash
docker build -t ptothandras-com . && docker run --rm -p 8080:80 ptothandras-com
```

## Élesben

- Hosting: a „birds” Coolify (Hetzner, 157.180.21.144), Dockerfile-alapú alkalmazás (`nginx:alpine`, 80-as port).
  A `main`-re pusholás újradeployol.
- DNS: Cloudflare, `A ptothandras.com → 157.180.21.144`, proxied.
- TLS: Cloudflare Full (strict) + Cloudflare Origin CA tanúsítvány a Coolify-proxyban, a meetapedia mintájára.

## Szerkesztés

A tartalom az `index.html`-ben van: profil = egy `<li>` a „Közösségi profilok” listában, projekt = egy `<li>`
a „Projektek” listában.
