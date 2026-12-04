/*
Example lesson stub
*/
SELECT	ps.PatientID,
		ps.Hospital, 
		ps.Ward,
		ps.AdmittedDate,
		ps.DischargeDate,
		DATEDIFF(day, ps.AdmittedDate, ps.DischargeDate) AS [Length of Stay]
FROM	PatientStay AS ps
WHERE ps.Hospital IN ('Kingston', 'PRUH')
AND ps.AdmittedDate BETWEEN '2024-02-27' AND '2024-03-01'
--AND ps.Ward in ('Day Surgery', 'General Surgery')
--AND ps.Ward LIKE '%s%'
ORDER BY ps.AdmittedDate ASC , ps.PatientId DESC;

SELECT  ps.Hospital,
        COUNT(DISTINCT ps.PatientID) AS [Number of Patients]
FROM    PatientStay AS ps
GROUP BY ps.Hospital
ORDER BY ps.Hospital;

