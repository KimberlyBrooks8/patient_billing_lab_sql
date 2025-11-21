



SELECT bill.PatientKey
FROM phys.Billing bill
WHERE bill.BillingCharge > 1000
UNION
SELECT bill.PatientKey
FROM phys.Billing bill
WHERE bill.BillingCharge < 10

-- Example 1: using union to select patients with high or low billing charges

SELECT bill.PatientKey, pat.LastName
FROM phys.Billing bill
JOIN phys.patient pat ON pat.PatientKey = bill.PatientKey
WHERE bill.BillingCharge > 1000
UNION
SELECT bill.PatientKey, pat.LastName
FROM phys.Billing bill
JOIN phys.patient pat ON pat.PatientKey = bill.PatientKey
WHERE bill.BillingCharge < 10


-- Example 2: Using Intersect to find patients who fit into both groups

SELECT bill.patientKey
FROM phys.Billing bill
WHERE bill.BillingCharge > 1000
INTERSECT
SELECT bill.patientKey
FROM phys.Billing bill
WHERE bill.BillingCharge < 10
ORDER BY bill.PatientKey




SELECT bill.PatientKey, pat.LastName
FROM phys.Billing bill
JOIN phys.patient pat ON pat.PatientKey = bill.PatientKey
WHERE bill.BillingCharge > 1000
INTERSECT
SELECT bill.PatientKey, pat.LastName
FROM phys.Billing bill
JOIN phys.patient pat ON pat.PatientKey = bill.PatientKey
WHERE bill.BillingCharge < 10


-- Example 3: Using EXCEPT to find patients unique to the high-charge group
SELECT bill.patientKey
FROM phys.Billing bill
WHERE bill.BillingCharge > 1000
EXCEPT
SELECT bill.patientKey
FROM phys.Billing bill
WHERE bill.BillingCharge < 10




SELECT bill.PatientKey, pat.LastName
FROM phys.Billing bill
JOIN phys.patient pat ON pat.PatientKey = bill.PatientKey
WHERE bill.BillingCharge > 1000
EXCEPT
SELECT bill.PatientKey, pat.LastName
FROM phys.Billing bill
JOIN phys.patient pat ON pat.PatientKey = bill.PatientKey
WHERE bill.BillingCharge < 10


 SELECT DISTINCT
    pat.PatientKey, 
    pat.LastName
 FROM phys.Patient pat
 JOIN phys.LaboratoryTests lab ON lab.PatientKey = pat.PatientKey
 JOIN temp.PhysicianAverageA1c pac1 ON pac1.PCPPhysicianKey = pat.PCPPhysicianKey
 WHERE lab.Description LIKE 'Hemoglobin A1c' AND lab.Value > pac1.AverageA1cByPCP



  SELECT DISTINCT
    pat.PatientKey, 
    pat.LastName 
 FROM phys.Patient pat
 JOIN phys.LaboratoryTests lab ON lab.PatientKey = pat.PatientKey
 JOIN temp.PhysicianAverageA1c pac1 ON pac1.PCPPhysicianKey = pat.PCPPhysicianKey
 WHERE lab.Description LIKE 'Hemoglobin A1c' AND lab.Value > pac1.AverageA1cByPCP
 GROUP BY pat.PatientKey, pat.LastName, lab.Value,lab.Description,pac1.AverageA1cByPCP
 HAVING COUNT(*) >=1

 


SELECT AVG(lab.Value) AS AVG_A1c, pat.PCPPhysicianKey
FROM phys.LaboratoryTests lab 
JOIN phys.Patient pat ON pat.PatientKey = lab.PatientKey
WHERE lab.Description LIKE 'Hemoglobin A1c' 
GROUP BY pat.PCPPhysicianKey




-- Example 4: Joining lab results to physician A1c averages
SELECT DISTINCT
    pat.PatientKey, 
    pat.LastName
 FROM phys.Patient pat
 JOIN phys.LaboratoryTests lab ON lab.PatientKey = pat.PatientKey
 JOIN 
    (SELECT AVG(lab.Value) AS AVGA1c, pat.PCPPhysicianKey
    FROM phys.LaboratoryTests lab 
    JOIN phys.Patient pat ON pat.PatientKey = lab.PatientKey
    WHERE lab.Description LIKE 'Hemoglobin A1c' 
    GROUP BY pat.PCPPhysicianKey) t1
ON t1.PCPPhysicianKey = pat.PCPPhysicianKey
WHERE lab.Value > t1.AVGA1c AND lab.Description LIKE 'Hemoglobin A1c'
ORDER BY pat.PatientKey, pat.LastName




