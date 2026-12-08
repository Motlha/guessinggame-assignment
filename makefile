.PHONY: all README.md

all: README.md

README.md:
	@printf '%s\n' '---' 'layout: default' 'permalink: /' '---' '' '# Guessing Game' '' > README.md
	@printf 'This project is a Bash game that asks you to guess how many files are in the current directory.\n\n' >> README.md
	@printf '## Build details\n\n' >> README.md
	@printf -- '- **Date and time make was run:** %s\n' "$$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@printf -- '- **Lines of code in guessinggame.sh:** %s\n' "$$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md
	@printf '\nRun the game with `bash guessinggame.sh`.\n' >> README.md
