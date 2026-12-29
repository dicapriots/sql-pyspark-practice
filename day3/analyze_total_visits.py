# scenario-based  problem focused on tracking employee campus visits, floor usage, and resource allocation. 

from pyspark.sql import functions as F
from pyspark.sql.window import Window as w
W = w.partitionBy("name").orderBy(F.count("floor").desc())

df = spark.table("interview_prep.practice.entries")

totals = df.groupBy(F.col("name"))\
    .agg(F.count(F.col("email")).alias("total_visits")\
        ,F.concat_ws(",",F.sort_array(F.collect_set(F.col("resources"))))\
            .alias("resources"))
    
ranks = df.groupBy(F.col("name"),F.col("floor"))\
    .agg(F.row_number().over(W).alias("rn"))\
        .where(F.col("rn") == 1)\
            .drop(F.col("rn"))

display(totals.alias("t").join(ranks.alias("r"), "name").select(F.col("t.name"),F.col("t.total_visits"),F.col("r.floor").alias("most_visited_floor"),F.col("t.resources")))