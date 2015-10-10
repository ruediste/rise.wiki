.PHONY: all clean plantuml umlet cleanHistory

UMLET_JAR=~/Umlet/umlet.jar

all: plantuml umlet

clean: 
	find -type f -path './plantuml/*' -name '*.png' -delete

cleanHistory:
	git filter-branch --force --index-filter \
	'git rm --cached --ignore-unmatch -r plantuml/*.png' \
	--prune-empty --tag-name-filter cat -- --all

plantuml: $(patsubst %.uml,%.png, $(shell find -type f -path './plantuml/*' -name '*.uml'))
umlet: $(patsubst %.uxf,%.png, $(shell find -type f -name '*.uxf'))


%.png: %.uml
	java -jar plantuml.jar $<
	
%.png: %.uxf
	mkdir -p $(dir $@)
	java -jar $(UMLET_JAR) -action=convert -format=png -filename='$<' -output='$(basename $@)'
	