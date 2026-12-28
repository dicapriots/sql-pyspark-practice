from pyspark.sql import functions as F

df = spark.table("interview_prep.practice.call_details")

result = df.where(F.col("call_type").isin(["OUT","INC"])).groupBy("call_number")\
            .agg(F.sum(F.when(F.col("call_type") == "OUT",F.col("call_duration"))).alias("out_sum")\
            ,F.sum(F.when(F.col("call_type") == "INC",F.col("call_duration"))).alias("in_sum")\
                ,F.countDistinct(F.col("call_type")).alias("count"))\
                .where((F.col("count") == 2) & (F.col("out_sum") > F.col("in_sum")))


display(result)