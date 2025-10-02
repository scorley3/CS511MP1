import org.apache.spark.sql.SparkSession
import org.apache.spark.sql.functions._

object SortCaps {
  def main(args: Array[String]): Unit = {
    val spark = SparkSession.builder
       .appName("SortCaps")
       .getOrCreate()

    // read dataframe from CSV and label columns 
    val df = spark.read
       .option("header", "false")
      .option("inferSchema", "true")
      .csv("hdfs://main:9000/tera/caps.csv")
      .toDF("year", "serial")

    // filter out entries newer than 2025
    val filteredCaps = df.filter(col("year") <= 2025)

    // sort by year and serial 
    val sortedCaps = filteredCaps.orderBy(col("year").desc, col("serial").asc)

    // print results
    sortedCaps.collect().foreach(row => println(row.mkString(",")))
  }
}

