.PHONY: install test build run clean

clean:
	rm -rf	./build/app/outputs/flutter-apk/app-release.apk \
		./build/app/outputs/flutter-apk/app-debug.apk

install:
	waydroid app install build/app/outputs/flutter-apk/app-release.apk

test:
	waydroid app launch com.juega.juega

build:
	flutter build apk --no-pub

run:
	flutter run --no-pub
