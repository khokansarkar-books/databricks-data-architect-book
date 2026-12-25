# The Data Architect's Guide to Databricks | Chapter 8: Workflow Orchestration: Lakeflow Jobs and Declarative Automation Bundles | Declarative Automation Bundles structure and syntax | Listing 8.5

databricks bundle validate --target staging
databricks bundle deploy --target staging
databricks bundle run sales_pipeline_job --target staging
