from pyspark.sql import functions as F
from pyspark.sql.window import Window as W


df = spark.table("interview_prep.practice.stadium")

df1 = df.where(F.col("no_of_people") >= 100).withColumn("diff", (F.col("id") - F.row_number().over(W.orderBy(F.col("visit_date")))))

df2 = df1.groupBy("diff").agg(F.count("*").alias("cnt")).where(F.col("cnt") >= 3)

display(df1.join(df2,on = "diff",how = "left_semi"))


