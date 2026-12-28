from pyspark.sql import functions as F

df = spark.table("interview_prep.practice.business_city")

df = df.withColumn("business_date",F.year(F.col("business_date")))
df = df.withColumnRenamed("business_date","year")

res  = df.alias("a").join(df.alias("b"),(F.col("b.year") < F.col("a.year")) & (F.col("b.city_id") ==F.col("a.city_id")),how = "left")\
        .groupBy(F.col("a.year")).agg((F.countDistinct(F.when(F.col("b.city_id").isNull(),F.col("a.city_id"))).alias("new_cities")))\
            .orderBy(F.col("year"))

display(res)