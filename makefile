MVNW := ./mvnw

.PHONY: all check-requirements compile package package-app clean run

all: package

check-requirements:
	@command -v java >/dev/null 2>&1 || { echo "Java 21 is required. Install a JDK and try again."; exit 1; }
	@java -version 2>&1 | grep -Eq 'version "21([.]|\")' || { echo "Java 21 is required. Select a JDK 21 runtime and try again."; exit 1; }

compile: check-requirements
	$(MVNW) clean compile

package: check-requirements
	$(MVNW) package

package-app: check-requirements
	$(MVNW) package javafx:jlink

clean:
	$(MVNW) clean

run: check-requirements
	$(MVNW) javafx:run
