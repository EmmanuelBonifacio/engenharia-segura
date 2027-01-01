.PHONY: validate install

validate:
	@bash scripts/validate-repo.sh

install:
	@bash scripts/install.sh $(TARGET)
