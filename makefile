.PHONY: all clean plantuml cleanHistory

all: plantuml

clean: 
	find -type f -path './plantuml/*' -name '*.png' -delete

cleanHistory:
	git filter-branch --force --index-filter \
	'git rm --cached --ignore-unmatch -r plantuml/*.png' \
	--prune-empty --tag-name-filter cat -- --all

plantuml: $(patsubst %.uml,%.png, $(shell find -type f -path './plantuml/*' -name '*.uml'))

%.png: %.uml
	java -jar plantuml.jar $<