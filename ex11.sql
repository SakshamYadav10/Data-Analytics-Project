
SELECT
    s.student_id,
    s.student_name,
    AVG(a.mark) AS avg_exam_mark
FROM STUDENT s
JOIN ASSESSMENT_RESULT a
    ON s.student_id = a.student_id
WHERE s.year = 1
  AND TRIM(s.programme) = 'Computer Science'
  AND a.assessment_name = 'exam'
GROUP BY s.student_id, s.student_name
ORDER BY avg_exam_mark DESC;
