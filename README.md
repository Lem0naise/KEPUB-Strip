# KEPUB-Strip

Batch-strip inline CSS formatting from EPUB and MOBI files and convert them to KePub for Kobo devices. Removes font families, sizes, colors, alignment, and other visual styles while preserving the text content and structure.

## Prerequisites

- **Bash 4+** (Linux / macOS / WSL)
- **[Calibre](https://calibre-ebook.com)** — provides `ebook-convert` for CSS stripping
- **[kepubify](https://github.com/pgaskin/kepubify)** — converts EPUB to KePub (optional, use `--epub-only` to skip)

### Quick setup

```bash
# Install Calibre (Debian/Ubuntu)
sudo apt install calibre

# Download kepubify automatically
./install-deps.sh
```

Or install `kepubify` manually from [releases](https://github.com/pgaskin/kepubify/releases).

## Usage

```bash
./epubconv [OPTIONS]
```

Process all EPUB and MOBI files in `/data/Books/raw` and output KePub files to `/data/Books/kepub`:

```bash
./epubconv
```

Specify a custom input directory and output location:

```bash
./epubconv -i ~/Downloads/Books -o ~/Kobo
```

Skip KePub conversion (output stripped EPUBs only):

```bash
./epubconv --epub-only
```

Keep intermediate stripped EPUBs for inspection:

```bash
./epubconv -k
```

### Options

| Flag | Long | Description |
|------|------|-------------|
| `-i DIR` | `--input DIR` | Input directory with `.epub`/`.mobi` files (default: `/data/Books/raw`) |
| `-o DIR` | `--output DIR` | Output directory (default: `/data/Books/kepub`) |
| `-c PROPS` | `--css PROPS` | CSS properties to strip (default: `font-family,font-size,font-weight,font-style,line-height,text-align,color`) |
| `-k` | `--keep-temp` | Keep intermediate stripped EPUBs |
| `-e` | `--epub-only` | Only strip CSS, skip KePub conversion |
| `-q` | `--quiet` | Suppress non-error output |
| `-h` | `--help` | Show help |

## How it works

1. **CSS stripping** — `ebook-convert` removes inline font, spacing, and color styles from each EPUB
2. **KePub conversion** — `kepubify` converts the cleaned EPUB to Kobo's KePub format (`.kepub.epub`)
3. **Cleanup** — intermediate files are removed unless `--keep-temp` is set

## License

MIT — see [LICENSE](LICENSE).
