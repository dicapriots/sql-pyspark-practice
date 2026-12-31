from pyspark.sql import functions as F
from pyspark.sql.window import Window as W

df = spark.table("interview_prep.practice.bms")

df1 = df.where(F.col("is_empty") == 'Y').withColumn("rn", F.row_number().over(W.orderBy("seat_no")))

df2 = df1.withColumn("diff", F.col("seat_no") - F.col("rn"))

df3 = df2.groupBy(F.col("diff")).agg(F.count("*").alias("cnt")).where(F.col("cnt") >= 3)

display(df2.select("seat_no").where(F.col("diff").isin(df3.select("diff"))))