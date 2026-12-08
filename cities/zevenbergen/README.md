# Living Zevenbergen

A living miniature of Zevenbergen (Noord-Brabant) and the polders around it, on the
[Living Boston](https://github.com/RealMithrandir/living-boston) engine. The engine's own guides apply unchanged:
[docs/NEW_CITY.md](../../docs/NEW_CITY.md) and [docs/DEPLOY.md](../../docs/DEPLOY.md).

## Run it locally

```sh
npm install
echo "CITY=zevenbergen" > .env
npm run bake     # a few minutes; builds web/public/city (11 MB, not kept in git)
npm run dev      # http://localhost:5173
```

The bake downloads with `curl -fSL`. If your `~/.curlrc` sets `fail-with-body`, curl refuses that combination; fetch the
extract yourself first:

```sh
mkdir -p .geo/zevenbergen/osm
curl -q -fSL -o .geo/zevenbergen/osm/region.osm.pbf https://download.geofabrik.de/europe/netherlands/noord-brabant-latest.osm.pbf
```

## One image, tiles included

For a host that runs a single container with nothing mounted:

```sh
sh cities/zevenbergen/image.sh                       # builds living-zevenbergen:bundled
PLATFORM=linux/amd64 sh cities/zevenbergen/image.sh  # for an x86 server, built on an ARM Mac
docker run -p 8787:8787 living-zevenbergen:bundled
```

It listens on port 8787 (`PORT` changes it) and answers `/api/health`. History is kept in `/app/data`; mount a volume
there to keep it across restarts. Set `PUBLIC_URL` to the public address and `TRUST_PROXY` to `cloudflare` or `proxy`
when something sits in front; see `.env.example`.

The engine's `compose.yaml` is the other way to run it: the application image with the tiles mounted from the host.
