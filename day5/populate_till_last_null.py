from pyspark.sql import functions as F
from  pyspark.sql.window import Window as w



df = spark.table("interview_prep.practice.brands").withColumn("mId", F.monotonically_increasing_id())
W = w.orderBy("mId").rowsBetween(w.unboundedPreceding, w.currentRow)

result = df.withColumn("category", F.last("category", ignorenulls=True).over(W)).select("brand_name","category")

display(result)