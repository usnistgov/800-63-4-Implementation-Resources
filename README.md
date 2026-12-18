# 800-63-4 Implementation Resources

This project is a Sphinx documentation site. The Windows entrypoint is `make.bat`, but macOS and Linux should use the included `Makefile`.

## Quick start on macOS

1. Make sure you have `python3` and `make` installed.
2. From the project root, run:

```sh
./run-local.sh
```

That command:

- creates `.venv/` if needed
- installs `requirements.txt`
- builds the site into `public/`
- serves it locally at `http://127.0.0.1:8000/`

## Useful commands

Build once:

```sh
./run-local.sh build
```

Serve an existing build:

```sh
./run-local.sh serve
```

Live-reload during editing:

```sh
./run-local.sh live
```

## Manual equivalent

If you prefer not to use the helper script:

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip --isolated install --upgrade pip
python -m pip --isolated install -r requirements.txt
make html
python -m http.server 8000 --directory public
```

`--isolated` avoids any machine-wide pip configuration that might point at extra package indexes.
