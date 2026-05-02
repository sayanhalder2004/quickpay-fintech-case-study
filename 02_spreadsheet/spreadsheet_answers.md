# Spreadsheet Answers

## Cleaning Steps
- Inserted blank columns adjacent to raw data columns to build cleaned versions.
- Standardized text strings using Excel text formulas.
- Formatted date fields uniformly using Excel's built-in Short Date format.
- Replaced blank/null values in the risk_score column with 0 using Find & Replace.
- Hardcoded all formula-driven clean columns using Paste Special > Values before deleting the original raw columns.

## Standardization Rules
- Merchant Names, Status: Standardized using TRIM and PROPER formulas to remove excess spaces and ensure consistent title casing.
- Gateway Region: Standardized using TRIM and UPPER formulas to enforce strict uppercase formatting (e.g., APAC, EU, US).
- Dates: Standardized uniformly to YYYY-MM-DD (Short Date) format.

## Lookup and Enrichment Logic
- Converted transaction amounts to a single reporting currency (USD) by multiplying the transaction_amount by the corresponding rate found via VLOOKUP on the exchange_rates file.
- Enriched transaction data by pulling the Merchant Category from the merchant_master file using VLOOKUP based on the matching Merchant Name.

## Final Answers
- Total raw rows: [30]
- Total cleaned rows: [30]
- Invalid or missing rows handled: [1]
- Top region by GMV: [APAC]
- Number of high value transactions: [6]
- Number of high risk transactions: [19]
- Top merchant by captured GMV: [Eco Home]

## Formula Samples
- Text Cleaning: `=TRIM(PROPER(C2))`
- Region Cleaning: `=TRIM(UPPER(E2))`
- USD Conversion: `=D2 * VLOOKUP(TRIM(UPPER(E2)), Rates!B:C, 2, FALSE)`
- Merchant Enrichment: `=VLOOKUP(B2, Merchants!A:B, 3, FALSE)`
- High Value Flag: `=IF(OR(AND(H2="APAC", K2>5000), AND(H2="EU", K2>6000), AND(H2="US", K2>7000)), 1, 0)`
- High Risk Flag: `=IF(OR(G2>=70, ISNUMBER(SEARCH("chargeback", LOWER(F2)))), 1, 0)`