
# GET THE STUDENTS WHO HAVE APPEARED IN BOTH THE EXAM (Chemistry amd Physics) AND HAVE SCORED SAME MARKS IN BOTH THE SUBJECTS
from pyspark.sql import functions as F

df = spark.table("interview_prep.practice.exams")

df = df.where(F.col("subject").isin("Chemistry","Physics"))\
    .groupBy(F.col("student_id")).agg(F.countDistinct(F.col("subject")).alias("distinct_subjects"),\
        F.countDistinct(F.col("marks")).alias("distinct_marks"))\
            .where((F.col("distinct_subjects") == 2 ) & (F.col("distinct_marks") == 1))\
                .select(F.col("student_id"))


display(df)