NVIM ?= nvim

REPO_DIR := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
CONFIG_DIR := $(HOME)/.config/nvim
SYSTEMD_DIR := $(HOME)/.config/systemd/user
SERVICE := nvim-plugin-update.service
TIMER := nvim-plugin-update.timer

.PHONY: install uninstall

install:
	@command -v "$(NVIM)" >/dev/null || { echo "missing: $(NVIM)"; exit 1; }
	@mkdir -p "$(HOME)/.config" "$(SYSTEMD_DIR)"
	@if [ "$(REPO_DIR)" != "$(CONFIG_DIR)" ]; then \
		if [ -e "$(CONFIG_DIR)" ] || [ -L "$(CONFIG_DIR)" ]; then \
			mv "$(CONFIG_DIR)" "$(CONFIG_DIR).bak.$$(date +%Y%m%d%H%M%S)"; \
		fi; \
		ln -s "$(REPO_DIR)" "$(CONFIG_DIR)"; \
	fi
	@"$(NVIM)" --headless "+Lazy! restore" "+MasonInstall bash-language-server checkmake css-lsp docker-compose-language-service dockerfile-language-server fixjson gofumpt goimports-reviser gopls html-lsp intelephense json-lsp lua-language-server php-debug-adapter stylua yaml-language-server" "+qa"
	@printf '%s\n' \
		'[Unit]' \
		'Description=Update Neovim plugins' \
		'' \
		'[Service]' \
		'Type=oneshot' \
		'WorkingDirectory=$(CONFIG_DIR)' \
		'ExecStart=/usr/bin/env $(NVIM) --headless "+Lazy! sync" "+qa"' \
		> "$(SYSTEMD_DIR)/$(SERVICE)"
	@printf '%s\n' \
		'[Unit]' \
		'Description=Daily Neovim plugin update' \
		'' \
		'[Timer]' \
		'OnCalendar=daily' \
		'Persistent=true' \
		'' \
		'[Install]' \
		'WantedBy=timers.target' \
		> "$(SYSTEMD_DIR)/$(TIMER)"
	@systemctl --user daemon-reload
	@systemctl --user enable --now "$(TIMER)"

uninstall:
	@systemctl --user disable --now "$(TIMER)" 2>/dev/null || true
	@rm -f "$(SYSTEMD_DIR)/$(SERVICE)" "$(SYSTEMD_DIR)/$(TIMER)"
	@systemctl --user daemon-reload 2>/dev/null || true
	@if [ -L "$(CONFIG_DIR)" ] && [ "$$(readlink -f "$(CONFIG_DIR)")" = "$(REPO_DIR)" ]; then \
		rm "$(CONFIG_DIR)"; \
	fi
