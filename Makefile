.PHONY: serve_en serve_es export_en export_es clean

# English targets
serve_en:
	@if [ -f resume.json ]; then rm resume.json; fi
	@cp resume-en.json resume.json
	npx resume serve --theme macchiato

export_en:
	@if [ -f resume.json ]; then rm resume.json; fi
	@cp resume-en.json resume.json
	npx resume export cv-en.pdf --theme macchiato

# Spanish targets  
serve_es:
	@if [ -f resume.json ]; then rm resume.json; fi
	@cp resume-es.json resume.json
	npx resume serve --theme macchiato

export_es:
	@if [ -f resume.json ]; then rm resume.json; fi
	@cp resume-es.json resume.json
	npx resume export cv-es.pdf --theme macchiato

# Export both languages
export_both: export_en export_es

# Clean temporary files
clean:
	@if [ -f resume.json ]; then rm resume.json; fi
	@if [ -f cv-en.pdf ]; then rm cv-en.pdf; fi
	@if [ -f cv-es.pdf ]; then rm cv-es.pdf; fi

# Help
help:
	@echo "Available targets:"
	@echo "  serve_en    - Serve English CV in browser"
	@echo "  serve_es    - Serve Spanish CV in browser" 
	@echo "  export_en   - Export English CV to PDF"
	@echo "  export_es   - Export Spanish CV to PDF"
	@echo "  export_both - Export both language versions"
	@echo "  clean       - Remove generated files"
	@echo "  help        - Show this help message"