.PHONY: all clean plantuml

all: plantuml

clean: 
	find -type f -path './plantuml/*' -name '*.png' -delete

plantuml: $(patsubst %.uml,%.png, $(shell find -type f -path './plantuml/*' -name '*.uml'))


%.png: %.uml
	java -jar plantuml.jar $<