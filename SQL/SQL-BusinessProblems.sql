CREATE DATABASE ChurnAnalysisDB;

USE ChurnAnalysisDB;

SELECT *
FROM CustomerChurn;



--## Churn Project: SQL Business Questions

--### Data Validation

--**Q0.** How many total customers are in the dataset, and are there any duplicate customer IDs?

SELECT 
	COUNT(*) AS TotalCustomers
FROM CustomerChurn;

With CustomerIDList AS
(
SELECT 
	customerID,
	ROW_Number()OVER(PARTITION BY customerID ORDER BY customerID) AS RN

FROM CustomerChurn
)
SELECT *
FROM CustomerIDList
WHERE RN > 1;

--### Core Churn Analysis

--**Q1.** What is the overall customer churn rate?

SELECT
    AVG(CAST(Churn AS FLOAT)) * 100 AS ChurnRate
FROM CustomerChurn;



--**Q2.** Which contract type has the highest churn rate?

SELECT TOP 1
	Contract,
	AVG(CAST(Churn AS float))*100.0 AS ChurnRate
FROM CustomerChurn
GROUP BY Contract
ORDER BY ChurnRate DESC;

--**Q3.** How does customer tenure relate to churn? Identify which tenure group has the highest churn rate.

SELECT TOP 1
	tenure_group,
	AVG(CAST(Churn AS float))*100.0 AS ChurnRate
FROM CustomerChurn
GROUP BY tenure_group
ORDER BY ChurnRate DESC;


--**Q4.** Which payment method has the highest churn rate?

SELECT TOP 1
	PaymentMethod,
	AVG(CAST(Churn AS float))*100.0 AS ChurnRate
FROM CustomerChurn
GROUP BY PaymentMethod
ORDER BY ChurnRate DESC;

--**Q5.** Does internet service type appear to be associated with higher churn?

SELECT
	InternetService,
	AVG(CAST(Churn AS float))*100.0 AS ChurnRate
FROM CustomerChurn
GROUP BY InternetService
ORDER BY ChurnRate DESC; --so yes,Fiber optic has highest churn rate



--**Q6.** Do customers without Tech Support have a higher churn rate?

SELECT 
	TechSupport,
	AVG(CAST(Churn AS float))*100.0 AS ChurnRate
FROM CustomerChurn
GROUP BY TechSupport
ORDER BY ChurnRate DESC; -- 

--**Q7.** Do customers without Online Security have a higher churn rate?

SELECT 
	OnlineSecurity,
	AVG(CAST(Churn AS float))*100.0 AS ChurnRate
FROM CustomerChurn
GROUP BY OnlineSecurity
ORDER BY ChurnRate DESC;  --so yes , customer having No Online Security have a higher churn rate

--### Customer & Financial Analysis

--**Q8.** How do monthly charges differ between churned and retained customers?

SELECT
	Churn,
	AVG(MonthlyCharges) AS AverageMonthlyCharges
FROM CustomerChurn
GROUP BY Churn;


--**Q9.** How does average customer tenure differ between churned and retained customers?

SELECT
	Churn,
	AvG(tenure) AverageTenureMonths
FROM CustomerChurn
GROUP BY Churn;

--### Customer Characteristics

--**Q10.** How does churn rate vary across customer characteristics such as Senior Citizen status, Partner, Dependents, Paperless Billing, Device Protection, and Online Backup?


		SELECT
			SeniorCitizen,
			AVG(CAST(Churn AS Float))*100.0  AS ChurnRate
		FROM CustomerChurn
		GROUP BY SeniorCitizen;


		SELECT
			Partner,
			AVG(CAST(Churn AS Float))*100.0  AS ChurnRate
		FROM CustomerChurn
		GROUP BY Partner;
		

		SELECT
			Dependents,
			AVG(CAST(Churn AS Float))*100.0  AS ChurnRate
		FROM CustomerChurn
		GROUP BY Dependents;
		
		

		SELECT
			PaperlessBilling,
			AVG(CAST(Churn AS Float))*100.0  AS ChurnRate
		FROM CustomerChurn
		GROUP BY PaperlessBilling;
		


		SELECT
			DeviceProtection,
			AVG(CAST(Churn AS Float))*100.0  AS ChurnRate
		FROM CustomerChurn
		GROUP BY DeviceProtection;


		SELECT
			OnlineBackup,
			AVG(CAST(Churn AS Float))*100.0 AS ChurnRate
		FROM CustomerChurn
		GROUP BY OnlineBackup;





--### Segmentation

--**Q11.** Which combination of Contract, Internet Service, and Payment Method represents the highest-churn customer segment, considering only segments with a meaningful number of customers?

SELECT
	Contract,
	InternetService,
	PaymentMethod,
	COUNT(customerID) AS TotalCustomers,
	AVG(CAST(Churn AS Float))*100.0 AS  ChurnRate

FROM CustomerChurn
GROUP BY Contract,
	InternetService,
	PaymentMethod
HAVING COUNT(customerID) >= 50
ORDER BY ChurnRate DESC;

--### Risk Analysis

--**Q12.** Based on the churn patterns identified above, which individual customers can be classified as high-risk customers?

SELECT
    customerID,
    Contract,
    InternetService,
    PaymentMethod,
    tenure,
    MonthlyCharges,
    TechSupport,
    OnlineSecurity,

    CASE
        WHEN Contract = 'Month-to-month'
             AND InternetService = 'Fiber optic'
             AND PaymentMethod = 'Electronic check'
             AND tenure <= 12
        THEN 'High Risk'

        WHEN Contract = 'Month-to-month'
             AND (
                    InternetService = 'Fiber optic'
                    OR PaymentMethod = 'Electronic check'
                    OR TechSupport = 'No'
                    OR OnlineSecurity = 'No'
                  )
        THEN 'Medium Risk'

        ELSE 'Low Risk'
    END AS RiskLevel

FROM CustomerChurn
ORDER BY
    CASE
        WHEN Contract = 'Month-to-month'
             AND InternetService = 'Fiber optic'
             AND PaymentMethod = 'Electronic check'
             AND tenure <= 12
        THEN 1

        WHEN Contract = 'Month-to-month'
             AND (
                    InternetService = 'Fiber optic'
                    OR PaymentMethod = 'Electronic check'
                    OR TechSupport = 'No'
                    OR OnlineSecurity = 'No'
                  )
        THEN 2

        ELSE 3
    END,
    MonthlyCharges DESC;
--### Advanced SQL

--**Q13.** Can you rank the customer segments from highest to lowest churn rate using a SQL window function?

WITH SegmentChurn AS
(
    SELECT
        Contract,
        InternetService,
        PaymentMethod,
        COUNT(*) AS TotalCustomers,
        SUM(CAST(Churn AS INT)) AS ChurnedCustomers,
        AVG(CAST(Churn AS FLOAT)) * 100 AS ChurnRate
    FROM CustomerChurn
    GROUP BY
        Contract,
        InternetService,
        PaymentMethod
    HAVING COUNT(*) >= 50
)

SELECT
    Contract,
    InternetService,
    PaymentMethod,
    TotalCustomers,
    ChurnedCustomers,
    CAST(ChurnRate AS DECIMAL(5,2)) AS ChurnRate,
    DENSE_RANK() OVER
    (
        PARTITION BY Contract
        ORDER BY ChurnRate DESC
    ) AS ChurnRank
FROM SegmentChurn
ORDER BY
    Contract,
    ChurnRank;
-----

