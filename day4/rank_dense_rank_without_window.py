from pyspark.sql import functions as F

df = spark.table("interview_prep.practice.tbl")

result = df.alias("a").join(df.alias("b"),F.col("a.salary") > F.col("b.salary"),"left")\
    .groupBy(F.col("a.salary"),F.col("a.id")).agg((F.count(F.col("b.salary")) + F.lit(1)).alias("rnk")\
        ,(F.countDistinct(F.col("b.salary")) + F.lit(1)).alias("drnk"))\
            .orderBy("a.salary")
   

display(result)