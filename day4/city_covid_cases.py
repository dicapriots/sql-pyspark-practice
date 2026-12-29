from pyspark.sql import functions as F
from pyspark.sql.window import Window as w

W1 = w.partitionBy('city').orderBy("days")
W2 = w.partitionBy('city').orderBy("cases")

df = spark.table("interview_prep.practice.covid")
df1 = df.withColumn("day_rank",F.rank().over(W1)).withColumn("case_rank",F.rank().over(W2)).withColumn("diff",(F.col("day_rank") - (F.col("case_rank"))))


df2 = df1.groupBy("city").agg(F.countDistinct(F.col("diff")).alias("cn"),F.min(F.col("diff")).alias("mn"))

result = df2.select("city").where(F.col("cn") == 1).where(F.col("mn") == 0)

display(result)
