from pyspark.sql import functions as F

df = spark.table("interview_prep.practice.icc_world_cup")

df1 = df.select(F.col("Team_1"),\
    F.when(F.col("Winner") == F.col("Team_1"),F.lit(1))\
        .otherwise(F.lit(0)).alias("Wins"))

df2 = df.select(F.col("Team_2"),\
    F.when(F.col("Winner") == F.col("Team_2"),F.lit(1))\
        .otherwise(F.lit(0)).alias("Wins"))

sol  = df1.union(df2).groupBy("Team_1").agg(F.count(F.col("Team_1")).alias("matches_played")\
    ,F.sum(F.col("Wins")).alias("no_of_wins"))

display(sol.withColumn("no_of_loses",F.col("matches_played")-F.col("no_of_wins")))