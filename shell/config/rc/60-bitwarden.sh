bitwarden_flatpak_data="${HOME}/.var/app/com.bitwarden.desktop/data"
bitwarden_ssh_agent_sock=''

if [[ -d "$bitwarden_flatpak_data" ]]; then
	bitwarden_ssh_agent_sock="${bitwarden_flatpak_data}/.bitwarden-ssh-agent.sock"
fi

if [[ -n "$bitwarden_ssh_agent_sock" ]]; then
	export SSH_AUTH_SOCK=$bitwarden_ssh_agent_sock
fi
