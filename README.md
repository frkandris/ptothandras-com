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
  (`nginx:alpine`, 80-as port, uuid `tkwlu0mn8xy2jatnwjzmvxc6`). A `main`-re pusholás GitHub-webhookon át
  automatikusan deployol (Coolify manuális webhook, titkos kulccsal).
- DNS: Cloudflare, `A ptothandras.com → 157.180.21.144`, proxied; a `www` 301-gyel a fő címre irányít
  (Cloudflare Redirect Rule).
- TLS: Cloudflare Full (strict) + Cloudflare Origin CA tanúsítvány (2041-12-17-ig), a szerveren
  `/data/coolify/proxy/certs/ptothandras.{pem,key}`, betöltve a `/data/coolify/proxy/dynamic/tls.yml`-ből
  (a meetapedia mintájára; így a Traefik nem kér Let's Encrypt-tanúsítványt).

## Szerkesztés

A tartalom az `index.html`-ben van: profil = egy `<li>` a „Közösségi profilok” listában, projekt = egy `<li>`
a „Projektek” listában.

## Képek

Az `assets/` bélyegképeit a `tools/kepek.sh` tölti le a forrásoldalakról (og:image, ikon), és méretezi át
(macOS, `sips`). Új kép: egy sor a szkript listájába, majd `tools/kepek.sh`.
Ha egy meglévő kép tartalma változik, emeld a `?v=` számot az `index.html` képhivatkozásaiban, különben a Cloudflare
gyorsítótára a régit adja.

## Nyelvek és stílus

Magyar: `index.html`, angol: `en/index.html`, a fejlécben lenyíló nyelvválasztóval. A két oldal tartalma kézzel
szinkronban tartandó: ha az egyik szövege változik, a másikat is frissítsd. A közös stílus az `assets/site.css`
(betűtípus: Bricolage Grotesque, Google Fonts); módosítás után emeld a `site.css?v=` számot mindkét oldalon.
