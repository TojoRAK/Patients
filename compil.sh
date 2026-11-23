cd /home/tojo/S4/WebDynamique/TestFramework
mkdir -p build/WEB-INF/lib
cp lib/Framework.jar build/WEB-INF/lib/
cp -r src/main/webapp/* build/
cd build
jar -cvf TestFramework.war *