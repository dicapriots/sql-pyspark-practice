from pyspark.sql import functions as F
# import pandas as pd
from pyspark.sql.window import Window as W

# file_path = "/Volumes/interview_prep/practice/practice/Superstore_orders.xls"

# pdf = pd.read_excel(file_path)
# df = spark.createDataFrame(pdf)

# df.write.mode("overwrite").saveAsTable("interview_prep.practice.orders")

df = spark.table("interview_prep.practice.orders")

df1 = df.groupBy("Product_ID").agg(F.sum("Sales").alias("sales"))

df2 = df1.withColumn("running_total",F.sum("sales").over(W.orderBy(F.col("sales").desc()).rowsBetween(W.unboundedPreceding, W.currentRow)))\
    .withColumn("total",F.sum("sales").over(W.orderBy(F.col("sales").desc()).rowsBetween(W.unboundedPreceding, W.unboundedFollowing)))


result = df2.where(F.col("running_total") <= (0.80 * F.col("total"))).select("Product_ID", "sales")

display(result)