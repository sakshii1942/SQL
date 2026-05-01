 SELECT s.name, AVG(m.marks) AS avg_marks
    -> FROM students s
    -> JOIN marks m ON s.id = m.student_id
    -> GROUP BY s.name;
+---------+-----------+
| name    | avg_marks |
+---------+-----------+
| sakshi  |   81.5000 |
| akhil   |   89.0000 |
| mangesh |   65.0000 |
| riya    |   93.5000 |
+---------+-----------+

SELECT s.name, SUM(m.marks) AS total_marks
    -> FROM students s
    -> JOIN marks m ON s.id = m.student_id
    -> GROUP BY s.name
    -> ORDER BY total_marks DESC
    -> LIMIT 1;
+------+-------------+
| name | total_marks |
+------+-------------+
| riya |         187 |
+------+-------------+

SELECT subject, AVG(marks) AS avg_marks
    -> FROM marks
    -> GROUP BY subject;
+---------+-----------+
| subject | avg_marks |
+---------+-----------+
| Math    |   82.5000 |
| Science |   82.0000 |
+---------+-----------+

 SELECT s.name, m.subject, m.marks
    -> FROM students s
    -> JOIN marks m ON s.id = m.student_id
    -> WHERE m.marks < 70;
+---------+---------+-------+
| name    | subject | marks |
+---------+---------+-------+
| mangesh | Math    |    60 |
+---------+---------+-------+

 SELECT name, total_marks,
    ->        RANK() OVER (ORDER BY total_marks DESC) AS student_rank
    -> FROM (
    ->     SELECT s.name, SUM(m.marks) AS total_marks
    ->     FROM students s
    ->     JOIN marks m ON s.id = m.student_id
    ->     GROUP BY s.name
    -> ) t;
+---------+-------------+--------------+
| name    | total_marks | student_rank |
+---------+-------------+--------------+
| riya    |         187 |            1 |
| akhil   |         178 |            2 |
| sakshi  |         163 |            3 |
| mangesh |         130 |            4 |
+---------+-------------+--------------+