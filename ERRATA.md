# Errata and testing

This repository goes with the **January 2027 edition** of *The Data Architect's Guide to Databricks*.
The files in `chapters/` are exactly as printed in that edition.

## Corrections to the printed listings

None reported yet. If you find one, please open an issue.

## Corrections to the first edition

If you have the first edition (November 2026), these points were wrong there or have since changed. The January 2027 edition and the listings here are correct. Chapter numbers are those of the January 2027 edition.

| Chapter | What is correct |
| --- | --- |
| 14 | A Model Serving endpoint does not follow a model alias. It needs a version number |
| 4, 13 | `system.information_schema` covers all catalogs in the metastore, not only the system catalog |
| 13 | Permission changes appear in the audit log as `updatePermissions` |
| 7 | Serverless SQL warehouses do have minimum and maximum cluster settings |
| 3 | Time travel is limited by the deleted-file retention setting, which is 7 days by default |
| 11, 14, 15 | Databricks Online Tables and Foundation Model Fine-tuning are no longer available |

The January 2027 edition also uses current product names throughout. Appendix A of the book lists the old and new names.

## What has been tested

- Every Python file parses, and every YAML and JSON file loads.
- The SQL was checked against the Databricks documentation as of December 2026, and parsed where a general SQL parser understands it. Databricks-only statements, such as grants, ABAC policies and metric views, were checked against the documentation only.

The listings have **not been run in a Databricks workspace**. Treat them as examples to adapt and test in a development workspace.
