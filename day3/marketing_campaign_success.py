from pyspark.sql import functions as F
from pyspark.sql.window import Window as w

W = w.partitionBy(F.col("user_id")).orderBy(F.col("created_at").asc())

df = spark.table("interview_prep.practice.marketing_campaign")

df1  = df.withColumn("rn", F.dense_rank().over(W)).where(F.col("rn")==1)

result = df.alias("a").join(df1.alias("b") ,(F.col("a.user_id") == F.col("b.user_id")) & (F.col("a.product_id") == F.col("b.product_id")), how = "left_anti")\
    .groupBy(F.col("user_id")).agg(F.countDistinct("user_id")).select("user_id")

display(result)

