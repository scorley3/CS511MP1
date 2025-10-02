function test_terasorting() {
    # call your program here
    # make sure your program outputs only the result on screen
    CLASS_DIR="/app/classes"
    JAR_FILE="/app/SortCaps.jar"
    SCALA_SRC="/app/src/main/scala/SortCaps.scala"
    SPARK_MASTER="spark://main:7077"

    docker compose -f cs511p1-compose.yaml exec main bash -c "mkdir -p $CLASS_DIR"
    docker compose -f cs511p1-compose.yaml cp src/main/scala/SortCaps.scala main:$SCALA_SRC
    docker compose -f cs511p1-compose.yaml exec main bash -c "scalac -classpath \$SPARK_HOME/jars/* -d $CLASS_DIR $SCALA_SRC"
    docker compose exec main bash -c "cd $CLASS_DIR && jar cvf $JAR_FILE *"

     docker compose -f cs511p1-compose.yaml cp resources/caps.csv main:/caps.csv
    docker compose -f cs511p1-compose.yaml exec main bash -x -c '\
        hdfs dfs -mkdir -p /tera; \
        hdfs dfs -put -f /caps.csv /tera/caps.csv;'
    docker compose -f cs511p1-compose.yaml cp resources/sort.scala \
        main:/sort.scala

    docker compose -f cs511p1-compose.yaml exec main bash -c "spark-submit --master $SPARK_MASTER --class SortCaps $JAR_FILE 2>/dev/null"
}


echo -n "Testing Tera Sorting ..."
test_terasorting > out/test_terasorting.out 2>/dev/null
if diff --strip-trailing-cr resources/example-terasorting.truth out/test_terasorting.out; then
    echo -e " ${GREEN}PASS${NC}"
    (( total_score+=20 ));
else
    echo -e " ${RED}FAIL${NC}"
fi
