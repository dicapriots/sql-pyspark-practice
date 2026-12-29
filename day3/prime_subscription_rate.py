from pyspark.sql import functions as F

users = spark.table("interview_prep.practice.users_table")
events = spark.table("interview_prep.practice.events")
music = events.where(F.col("type") == "Music").groupBy("user_id").agg(F.count("user_id").alias("music_count"))

prime = events.where(F.col("type").isin(["P","Music"])).groupBy(F.col("user_id"))\
     .agg(F.countDistinct(F.col("type")).alias("type_count")).where(F.col("type_count") == 2)\
         .select(F.col("user_id"))

#display(prime)

df = users.join(prime, "user_id", "inner").join(events, "user_id", "inner").where((F.col("type")== 'P') \
    & (F.datediff(F.col("access_date"),F.col("join_date")) <= 30))
#display(df)


display(round(df.count()/music.count(),2))
 
