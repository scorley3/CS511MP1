import org.apache.spark.sql.SparkSession
import org.apache.spark.sql.functions._

object SortCaps {
  def main(args: Array[String]): Unit = {
    val spark = SparkSession.builder
       .appName("SortCaps")
       .getOrCreate()

    val df = spark.read
       .option("header", "false")
      .option("inferSchema", "true")
      .csv("hdfs://main:9000/tera/caps.csv")
      .toDF("year", "serial")

  //println("starting: ")
    val filteredCaps = df.filter(col("year") <= 2025)
  //filteredCaps.show()
    val sortedCaps = filteredCaps.orderBy(col("year").desc, col("serial").asc)

//  println("WOOF WOOF WOOF ")
//  sortedCaps.show()

    sortedCaps.collect().foreach(row => println(row.mkString(",")))
  }
}

