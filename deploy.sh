#!/bin/bash
set -e

APP_NAME="Sante"
SRC_DIR="src/main/java"
WEB_DIR="src/main/webapp"
BUILD_DIR="build"
LIB_DIR="lib"
TOMCAT_WEBAPPS="/opt/apache-tomcat-9.0.104/webapps"

FRAMEWORK_JAR="$LIB_DIR/Framework.jar"
RABBITMQ_JAR="$LIB_DIR/amqp-client-5.38.0.jar"

echo "=== Nettoyage ==="
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR/WEB-INF/classes"
mkdir -p "$BUILD_DIR/WEB-INF/lib"

echo "=== Compilation des sources Java ==="

find "$SRC_DIR" -name "*.java" > sources.txt

javac \
    -parameters \
    -cp "$FRAMEWORK_JAR:$RABBITMQ_JAR"  \
    -d "$BUILD_DIR/WEB-INF/classes" \
    @sources.txt

rm sources.txt

echo "=== Copie des librairies ==="
cp "$FRAMEWORK_JAR" "$BUILD_DIR/WEB-INF/lib/"
cp "$RABBITMQ_JAR" "$BUILD_DIR/WEB-INF/lib/"

echo "=== Copie des ressources web ==="
cp -r "$WEB_DIR"/* "$BUILD_DIR/"

echo "=== Vérification des classes compilées ==="
find "$BUILD_DIR/WEB-INF/classes" -name "*.class"

echo "=== Copie de application.properties ==="
cp -r src/main/resources/* build/WEB-INF/classes/

echo "=== Création WAR ==="
cd "$BUILD_DIR"
jar -cvf "$APP_NAME.war" .

cd ..

echo "=== Déploiement Tomcat ==="
rm -rf "$TOMCAT_WEBAPPS/$APP_NAME"
rm -f "$TOMCAT_WEBAPPS/$APP_NAME.war"

cp "$BUILD_DIR/$APP_NAME.war" "$TOMCAT_WEBAPPS/"

echo "=== Déploiement terminé ==="
echo "URL : http://localhost:8080/$APP_NAME/"