# ptothandras.com

P. Tóth András személyes oldala: a közösségi profiljai és a projektjei egy statikus `index.html`-ben
(inline CSS, nincs build).

## Helyben

Nyisd meg az `index.html`-t a böngészőben, vagy:

```bash
docker build -t ptothandras-com . && docker run --rm -p 8080:80 ptothandras-com
```

## Élesben

- Hosting: a „birds” Coolify (Hetzner, 157.180.21.144), `ptothandras-com` projekt, Dockerfile-alapú alkalmazás
  (`nginx:alpine`, 80-as port, uuid `tkwlu0mn8xy2jatnwjzmvxc6`). A Coolify csak olvasható deploy kulccsal éri el
  a privát repót; webhook nincs, ezért push után kézzel kell deployolni:

  ```bash
  ~/.config/strt/coolify-birds.sh "/api/v1/deploy?uuid=tkwlu0mn8xy2jatnwjzmvxc6" -X POST
  ```
- DNS: Cloudflare, `A ptothandras.com → 157.180.21.144`, proxied.
- TLS: Cloudflare Full (strict) + Cloudflare Origin CA tanúsítvány (2041-12-17-ig), a szerveren
  `/data/coolify/proxy/certs/ptothandras.{pem,key}`, betöltve a `/data/coolify/proxy/dynamic/tls.yml`-ből
  (a meetapedia mintájára; így a Traefik nem kér Let's Encrypt-tanúsítványt).

## Szerkesztés

A tartalom az `index.html`-ben van: profil = egy `<li>` a „Közösségi profilok” listában, projekt = egy `<li>`
a „Projektek” listában.
