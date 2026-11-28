set dotenv-load
set dotenv-filename := dotenv_file
set dotenv-override

environment := ""
dotenv_file := if environment == "" { ".env" } else { ".env." + environment }

setup: install

install:
    ./gradlew :app:dependencies

start:
    ./gradlew installDebug
    adb shell am start -n com.it2161.s231292a.movieviewer/.MainActivity

build:
    ./gradlew assembleDebug

check:
    ./gradlew lint assembleDebug
