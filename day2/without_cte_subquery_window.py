from pyspark.sql import functions as F

df1 = spark.table("interview_prep.practice.int_orders")

df2 = spark.table("interview_prep.practice.int_orders")



display(df1.join(df2,"salesperson_id",how="inner")\
    .groupBy(df1.salesperson_id,df1.order_number,df1.order_date,df1.cust_id,df1.amount)\
    .agg(F.max(df2.amount).alias("ref_amount")).where(df1.amount >= F.col("ref_amount")).drop(F.col("ref_amount")))

