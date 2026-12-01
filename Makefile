
deps:
	sudo apt install python3-poetry needrestart git
	poetry install
	poetry run ansible-galaxy install -r requirements.yml
run:
	poetry run ansible-playbook --ask-become-pass main.yml -i hosts.yml
run_local:
	poetry run ansible-playbook --connection=local --ask-become-pass --inventory 127.0.0.1, --limit 127.0.0.1 main.yml
lint:
	poetry run ansible-lint --fix main.yml roles
