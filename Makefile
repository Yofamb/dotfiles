.PHONY: install install-rcm install-manual help tools

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

install: install-rcm ## Install dotfiles using rcm (default)

install-rcm: ## Install using rcm (recommended)
	@if ! command -v rcup >/dev/null 2>&1; then \
		echo "rcm not found. Install it first:"; \
		echo "  brew install rcm        (macOS)"; \
		echo "  sudo apt install rcm    (Debian/Ubuntu)"; \
		echo "  sudo pacman -S rcm      (Arch)"; \
		exit 1; \
	fi
	env RCRC=$(CURDIR)/rcrc rcup -v

install-manual: ## Install by symlinking without rcm
	@echo "Linking dotfiles..."
	@ln -sfn $(CURDIR)/zshrc $(HOME)/.zshrc
	@ln -sfn $(CURDIR)/zshenv $(HOME)/.zshenv
	@ln -sfn $(CURDIR)/zsh $(HOME)/.zsh
	@ln -sfn $(CURDIR)/vimrc $(HOME)/.vimrc
	@ln -sfn $(CURDIR)/vimrc.bundles $(HOME)/.vimrc.bundles
	@ln -sfn $(CURDIR)/tmux.conf $(HOME)/.tmux.conf
	@ln -sfn $(CURDIR)/gitconfig $(HOME)/.gitconfig
	@ln -sfn $(CURDIR)/gitmessage $(HOME)/.gitmessage
	@ln -sfn $(CURDIR)/aliases $(HOME)/.aliases
	@ln -sfn $(CURDIR)/psqlrc $(HOME)/.psqlrc
	@ln -sfn $(CURDIR)/ctags $(HOME)/.ctags
	@ln -sfn $(CURDIR)/editorconfig $(HOME)/.editorconfig
	@ln -sfn $(CURDIR)/ripgreprc $(HOME)/.ripgreprc
	@ln -sfn $(CURDIR)/hushlogin $(HOME)/.hushlogin
	@ln -sfn $(CURDIR)/git_template $(HOME)/.git_template
	@mkdir -p $(HOME)/.config
	@ln -sfn $(CURDIR)/config/starship.toml $(HOME)/.config/starship.toml
	@mkdir -p $(HOME)/.local/bin
	@for f in $(CURDIR)/bin/*; do ln -sfn "$$f" $(HOME)/.local/bin/$$(basename "$$f"); done
	@echo "Dotfiles installed. Run 'make tools' to see recommended tools."

tools: ## Show recommended modern CLI tools
	@echo ""
	@echo "Recommended modern CLI tools:"
	@echo ""
	@echo "  fzf        Fuzzy finder (Ctrl-R, Ctrl-T)"
	@echo "  ripgrep    Fast search (rg)"
	@echo "  fd         Fast find alternative"
	@echo "  bat        Cat with syntax highlighting"
	@echo "  eza        Modern ls replacement"
	@echo "  delta      Better git diffs"
	@echo "  starship   Cross-shell prompt"
	@echo "  neovim     Modern vim"
	@echo ""
	@echo "Install all (macOS):  brew install fzf ripgrep fd bat eza git-delta starship neovim"
	@echo "Install all (Ubuntu): sudo apt install fzf ripgrep fd-find bat neovim"
	@echo ""
