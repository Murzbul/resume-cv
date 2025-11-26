# Resume CV

Personal CV created with resume-cli.

## Basic Commands

### View in web browser
```bash
npx resume serve
```

Opens the CV in the browser at http://localhost:4000

### Generate PDF
```bash
npx resume export cv.pdf
```

### Use specific theme
```bash
npx resume serve --theme macchiato
npx resume export cv.pdf --theme macchiato
```

## Multi-language Support

### Using Makefile (Recommended)
```bash
# Serve in browser
make serve_en    # English version
make serve_es    # Spanish version

# Export to PDF
make export_en   # English PDF
make export_es   # Spanish PDF
make export_both # Both languages

# Clean generated files
make clean
```

## Files

- `resume-en.json` - CV in English
- `resume-es.json` - CV in Spanish
- `Makefile` - Build automation
- `resume.json` - Temporary file (auto-generated)
