.PHONY: all clean

all:
	java -jar plantuml.jar -o gen images/*.uml

clean: 
	rm -rf images/gen/