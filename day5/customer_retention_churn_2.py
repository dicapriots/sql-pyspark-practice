from pyspark.sql import functions as F

df = spark.table("interview_prep.practice.transactions")

df1 = df.alias("a").join(df.alias("b"),(\
    F.col("a.cust_id") == F.col("b.cust_id")\
    )\
        &\
      ((F.month(F.col("b.order_date")) - F.month(F.col("a.order_date")) ) == 1)\
          ,"left_anti")


result = df1.groupBy(F.month(F.col("a.order_date"))).agg(F.countDistinct(F.col("a.cust_id")))

display(result)
