#!/bin/sh
# Build one self-contained image of Living Zevenbergen, tiles included:  sh cities/zevenbergen/image.sh [tag]
# Needs the baked city in web/public/city (npm run bake). Set PLATFORM=linux/amd64 to build for a server
# with a different processor than this machine.
set -e
cd "$(dirname "$0")/../.."
CITY=zevenbergen; TAG=${1:-living-$CITY:bundled}
grep -q "\"city\":\"$CITY\"" web/public/city/meta.json 2>/dev/null || { echo "web/public/city does not hold $CITY's tiles; run: CITY=$CITY npm run bake"; exit 1; }
P=${PLATFORM:+--platform $PLATFORM}
docker build $P --build-arg CITY=$CITY -t living-$CITY:app .
docker build $P --build-arg BASE=living-$CITY:app -f Dockerfile.bundled -t "$TAG" .
echo "built $TAG. Run it with: docker run -p 8787:8787 $TAG"
