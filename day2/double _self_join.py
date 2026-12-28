from pyspark.sql import functions as F

df = spark.table("interview_prep.practice.emp")

result = df.alias("a").join(df.alias("b") , F.col("a.manager_id") == F.col("b.emp_id") , "left")\
        .join(df.alias("c"),  F.col("b.manager_id") == F.col("c.emp_id") , "left")\
            .select(F.col("a.emp_id"),F.col("a.emp_name"),F.col("a.salary"),F.col("b.emp_name").alias("manager_name"),F.col("b.salary").alias("manager_salary")\
                ,F.col("c.emp_name").alias("senior_manager"),F.col("c.salary").alias("senior_manager_salary"))

display(result)