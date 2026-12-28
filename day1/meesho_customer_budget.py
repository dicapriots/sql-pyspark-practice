from pyspark.sql import functions as F
from pyspark.sql import Window 

W = Window.orderBy("cost")\
    .rowsBetween(Window.unboundedPreceding , Window.currentRow)


p = spark.table("interview_prep.practice.products")
cb = spark.table("interview_prep.practice.customer_budget")
p = p.withColumn("r_cost" , F.sum("cost").over(W))

df = p.join(cb, cb.budget >= p.r_cost ,how = "right")
display(df.groupBy(F.col("customer_id"),F.col("budget"))\
    .agg(F.count(F.col("product_id")).alias("no_of_products")\
        ,F.string_agg(F.col("product_id"),",").alias("list_of_products")))


