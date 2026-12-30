from pyspark.sql import functions as F
from pyspark.sql.window import Window as w

W1 = w.partitionBy("company").orderBy("salary")
W2 = w.partitionBy("company")

df = spark.table("interview_prep.practice.employee")

df1 = df.withColumn("rn",F.row_number().over(W1))\
    .withColumn("s1",((F.count("*").over(W2) *1.0)/2))\
        .withColumn("s2",(F.col("s1"))+1).where(F.col("rn").between(F.col("s1"),F.col("s2")))

result = df1.groupBy("company").agg(F.avg(F.col("salary")).alias("median")).select("company","median")

display(result)



