# Lyrebird Client Docker Builder

This Dockerized Lyrebird Client Builder allows you to build **static** binaries of the Lyrebird Pluggable Transport for Tor.

### 🔧 Features:

* Optional **UPX compression** for smaller binary size.
* Uses **static Go build** (`CGO_ENABLED=0`) to ensure binaries have no external dependencies.
* Allows fetching a specific **tag** of the Snowflake repository.

---

## 🚀 Image Location

You can pull the prebuilt builder image from:

```bash
docker pull ghcr.io/lanjelin/lyrebird-builder
```

Use it like any other Docker image:

```bash
docker run --rm ghcr.io/lanjelin/lyrebird-builder
```

---

## 🌱 Environment Variables:

* `COMPRESS`: Set to `1` to compress binaries with **UPX**. Set to `0` to skip. Defaults to `0`.

* `LYREBIRD_TAG`: Git tag to checkout (e.g., `lyrebird-0.6.1`). Defaults to `latest` commit from the default branch.

* `PUID`, `PGID`: Set export file ownership (optional).

---

## 🧰 Usage Examples

### 1. Quick Build (Default)

```bash
docker run --rm \
  -v "$PWD/export:/export" \
  ghcr.io/lanjelin/lyrebird-builder
```

### 2. Enable UPX Compression

```bash
docker run --rm \
  -e COMPRESS=1 \
  -v "$PWD/export:/export" \
  ghcr.io/lanjelin/lyrebird-builder
```

### 3. Build for a Specific Git Tag

```bash
docker run --rm \
  -e LYREBIRD_TAG="lyrebird-0.6.1" \
  -v "$PWD/export:/export" \
  ghcr.io/lanjelin/lyrebird-builder
```

---

## ⚙️ Build Process Overview

1. **Clone** Lyrebird repo and checkout desired tag.
2. **Build** with:

   * `CGO_ENABLED=0`
   * `go build -ldflags="-s -w"`
3. **Optional Compression** with **UPX**.
4. **Export** built binaries to `/export` and apply ownership (`PUID`, `PGID`) if provided.

