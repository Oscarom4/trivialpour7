rm -rf tmp
mkdir -p tmp/WEB-INF/classes
mkdir -p tmp/WEB-INF/lib

cp -r $1/bin/* tmp/WEB-INF/classes/.

rm -rf tmp/WEB-INF/classes/webcontent

cp -r $1/lib/* tmp/WEB-INF/lib/
cp $1/src/webcontent/index.html tmp/
cp -r $1/src/webcontent/WEB-INF/* tmp/WEB-INF/

jar cf $1.war -C tmp .
rm -rf tmp
