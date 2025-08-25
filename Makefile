# Makefile to generate README.md

.PHONY: all clean

all: README.md

README.md: guessinggame.sh
	@echo "# Guessing Game Project" > README.md
	@echo "" >> README.md
	@echo "This project is a Bash program that asks the user to guess the number of files in the current directory until the correct number is guessed." >> README.md
	@echo "" >> README.md
	@echo "## Run date and time" >> README.md
	@date >> README.md
	@echo "" >> README.md
	@echo "## Number of lines in guessinggame.sh" >> README.md
	@wc -l < guessinggame.sh >> README.md

clean:
	@rm -f README.md
