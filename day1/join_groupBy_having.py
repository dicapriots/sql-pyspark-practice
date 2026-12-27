from pyspark.sql import functions as F

p = spark.table("interview_prep.practice.person")
f = spark.table("interview_prep.practice.friend")

df = f.join(p,f.fid == p.PersonID,how="left").groupBy(f.pid)\
    .agg(F.count(p.PersonID).alias("num_of_friends")\
    ,F.sum(p.Score).alias("total_score"))\
    .where(F.col("total_score") > 100)


display(df.join(p,df.pid == p.PersonID,how="inner").select(df.pid,p.Name,F.col("num_of_friends"),F.col("total_score")))