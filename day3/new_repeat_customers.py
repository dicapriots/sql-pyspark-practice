from pyspark.sql import functions as F

df1 = spark.table("interview_prep.practice.customer_orders")

df2 = df1.groupBy(F.col("customer_id")).agg(F.min(F.col("order_date")).alias("min_order_date"))

result = df1.join(df2,on = "customer_id",how = "inner")\
            .groupBy(F.col("order_date")).\
                agg(F.sum(F.when(F.col("order_date") == F.col("min_order_date"),F.lit(1))\
                    .otherwise(F.lit(0))).alias("new_customers")\
                ,F.sum(F.when(F.col("order_date") > F.col("min_order_date"),F.lit(1))\
                    .otherwise(F.lit(0))).alias("repeated_customers"))
            

display(result)