# Aprèn comandos Linux

**[Català](#català) · [Castellano](#castellano)**

👉 **Fes-la servir ara / Úsala ahora: https://martinako.github.io/Apren_comandos_Linux/**

---

## Català

Biblioteca d'ordres de Linux en **castellà i català**, amb un **terminal de pràctica simulat** dins del navegador. No cal instal·lar Linux per practicar.

- Gairebé 400 ordres, de les més bàsiques a les més avançades, amb exemples i un desplegable que explica cada part (`-l`, `-a`, `|`, `>`…).
- **Bàsics**: receptes pas a pas (instal·lar programes, discos, SSH, Docker, còpies de seguretat, xarxa…).
- **Consells** i **Aprèn**: rutes amb exercicis i solucions, amb el teu progrés desat.
- **Terminal de pràctica**: ets l'usuari `pingu` a l'equip `iglu`, i hi ha un servidor `pinguserver` per practicar SSH. La contrasenya de `sudo` és `1234`. Si t'equivoques, t'explica què ha fallat. Inclou un editor (`nano`/`vim`) que revisa scripts, `docker-compose.yml`, crontab i fstab.
- **Funciona sense connexió** i es pot instal·lar com una aplicació.
- **Privadesa**: no recull cap dada. Tot el que fas es desa només al teu navegador.

### 1. Fer-la servir des del navegador (el més fàcil)

Obre **https://martinako.github.io/Apren_comandos_Linux/** al mòbil o a l'ordinador.

Per tenir-la com una aplicació:
- **Android (Chrome)**: menú ⋮ → *Instal·la l'aplicació* (o *Afegeix a la pantalla d'inici*).
- **iPhone/iPad (Safari)**: botó Comparteix → *Afegeix a la pantalla d'inici*.
- **Ordinador (Chrome, Edge…)**: icona d'instal·lar a la barra d'adreces, o menú ⋮ de l'app → *Instal·lar com a aplicació*.

Un cop instal·lada, funciona també sense internet.

### 2. Fer-la servir al teu ordinador, sense internet

1. Baixa el codi: botó verd **Code → Download ZIP** (o `git clone https://github.com/martinako/Apren_comandos_Linux.git`).
2. Descomprimeix-lo.
3. Obre el fitxer `web/index.html` amb el navegador (doble clic).

Ja funciona. Si la vols poder instal·lar com a aplicació, serveix-la amb un servidor web petit (cal Python):

```bash
cd Apren_comandos_Linux/web
python3 -m http.server 8000
```

I obre http://localhost:8000.

### 3. Posar-la en un servidor teu

És una web estàtica (només fitxers), així que qualsevol servidor web la pot servir: copia el contingut de `web/` on vulguis (nginx, Apache, Caddy, un hosting…).

Amb **Docker** hi ha un script que ho fa tot:

```bash
git clone https://github.com/martinako/Apren_comandos_Linux.git
cd Apren_comandos_Linux
sudo bash installa.sh                    # només des del mateix servidor (http://127.0.0.1:8110)
sudo ESCOLTA=0.0.0.0 bash installa.sh    # des de qualsevol equip de la teva xarxa local
sudo ESCOLTA=0.0.0.0 PORT=8080 bash installa.sh   # i triant el port
```

- Copia la web a `/srv/contenidors/comandos` i arrenca un contenidor `nginx`.
- Si el servidor té **Tailscale**, també la publica amb HTTPS només per als teus dispositius (`tailscale serve`). Per evitar-ho: `sudo TAILSCALE=no bash installa.sh`.
- Per actualitzar-la: `git pull && sudo bash installa.sh`.
- Si la vols obrir a internet, posa-la darrere d'un proxy amb HTTPS (nginx, Caddy, Traefik…).

### Estructura

| Fitxer | Què és |
|---|---|
| `web/` | L'app: `index.html` (tot en un fitxer), fonts, icones, `manifest.webmanifest`, `sw.js` (sense connexió) i `jszip.min.js` |
| `compose.yaml`, `nginx.conf` | Contenidor nginx per servir-la |
| `installa.sh` | Instal·la o actualitza l'app en un servidor amb Docker |
| `.github/workflows/pages.yml` | Publica `web/` a GitHub Pages automàticament |

### Llicència i avisos

Codi obert amb **llicència MIT** ([LICENSE](LICENSE)). Components de tercers, marques i privadesa: [AVISOS-LEGALS.md](AVISOS-LEGALS.md). Inspirada en *Linux Command Library* de Simon Schubert, però és un projecte independent.

---

## Castellano

Biblioteca de órdenes de Linux en **castellano y catalán**, con una **terminal de práctica simulada** dentro del navegador. No hace falta instalar Linux para practicar.

- Casi 400 órdenes, de las más básicas a las más avanzadas, con ejemplos y un desplegable que explica cada parte (`-l`, `-a`, `|`, `>`…).
- **Básicos**: recetas paso a paso (instalar programas, discos, SSH, Docker, copias de seguridad, red…).
- **Consejos** y **Aprende**: rutas con ejercicios y soluciones, con tu progreso guardado.
- **Terminal de práctica**: eres el usuario `pingu` en el equipo `iglu`, y hay un servidor `pinguserver` para practicar SSH. La contraseña de `sudo` es `1234`. Si te equivocas, te explica qué ha fallado. Incluye un editor (`nano`/`vim`) que revisa scripts, `docker-compose.yml`, crontab y fstab.
- **Funciona sin conexión** y se puede instalar como una aplicación.
- **Privacidad**: no recoge ningún dato. Todo lo que haces se guarda solo en tu navegador.

### 1. Usarla desde el navegador (lo más fácil)

Abre **https://martinako.github.io/Apren_comandos_Linux/** en el móvil o en el ordenador.

Para tenerla como una aplicación:
- **Android (Chrome)**: menú ⋮ → *Instalar aplicación* (o *Añadir a pantalla de inicio*).
- **iPhone/iPad (Safari)**: botón Compartir → *Añadir a pantalla de inicio*.
- **Ordenador (Chrome, Edge…)**: icono de instalar en la barra de direcciones, o menú ⋮ de la app → *Instalar como app*.

Una vez instalada, también funciona sin internet.

### 2. Usarla en tu ordenador, sin internet

1. Descarga el código: botón verde **Code → Download ZIP** (o `git clone https://github.com/martinako/Apren_comandos_Linux.git`).
2. Descomprímelo.
3. Abre el archivo `web/index.html` con el navegador (doble clic).

Ya funciona. Si quieres poder instalarla como aplicación, sírvela con un servidor web pequeño (hace falta Python):

```bash
cd Apren_comandos_Linux/web
python3 -m http.server 8000
```

Y abre http://localhost:8000.

### 3. Ponerla en un servidor tuyo

Es una web estática (solo archivos), así que cualquier servidor web la puede servir: copia el contenido de `web/` donde quieras (nginx, Apache, Caddy, un hosting…).

Con **Docker** hay un script que lo hace todo:

```bash
git clone https://github.com/martinako/Apren_comandos_Linux.git
cd Apren_comandos_Linux
sudo bash installa.sh                    # solo desde el propio servidor (http://127.0.0.1:8110)
sudo ESCOLTA=0.0.0.0 bash installa.sh    # desde cualquier equipo de tu red local
sudo ESCOLTA=0.0.0.0 PORT=8080 bash installa.sh   # y eligiendo el puerto
```

- Copia la web a `/srv/contenidors/comandos` y arranca un contenedor `nginx`.
- Si el servidor tiene **Tailscale**, también la publica con HTTPS solo para tus dispositivos (`tailscale serve`). Para evitarlo: `sudo TAILSCALE=no bash installa.sh`.
- Para actualizarla: `git pull && sudo bash installa.sh`.
- Si quieres abrirla a internet, ponla detrás de un proxy con HTTPS (nginx, Caddy, Traefik…).

### Licencia y avisos

Código abierto con **licencia MIT** ([LICENSE](LICENSE)). Componentes de terceros, marcas y privacidad: [AVISOS-LEGALS.md](AVISOS-LEGALS.md). Inspirada en *Linux Command Library* de Simon Schubert, pero es un proyecto independiente.
