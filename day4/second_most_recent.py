from pyspark.sql import functions as F
from pyspark.sql.window import Window as w

W1 = w.partitionBy(F.col("username")).orderBy(F.col("endDate").desc())
W2 = w.partitionBy(F.col("username"))

df = spark.table("interview_prep.practice.useractivity")

df1 = df.withColumn("c_rnk", F.count("*").over(W2)).withColumn("rnk", F.rank().over(W1))

display(df1.where((F.col("c_rnk") == 1) | (F.col("rnk") == 2)))