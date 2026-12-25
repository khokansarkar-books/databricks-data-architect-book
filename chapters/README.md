# Listings by chapter

Every code listing in the January 2027 edition of *The Data Architect's Guide to Databricks*, as printed, one file per listing. Most files start with a comment naming the chapter, the section and the listing number. JSON and text files have no comment, because their formats do not allow one.

- **Listing**: code as printed. It shows one design decision, so table, catalog and group names are examples. Change them to match your workspace.
- **Fragment**: part of a larger file, such as one section of a `databricks.yml`. It does not run on its own.
- **Folder layout**, **Naming pattern**, **Example file** and **Example page**: shown for reference, not to run.

Listing numbers are not printed in the book. They count the code blocks in each chapter in order, so you can find a listing by its section heading.

## Chapter 1: The Lakehouse Paradigm: Why Architecture Matters Now

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 1.1 | Emergence of open table formats | [`01-01-emergence-open-table-formats.sql`](ch01-lakehouse-paradigm/01-01-emergence-open-table-formats.sql) | Listing |

## Chapter 2: Inside the Databricks Platform: Control Plane, Compute Plane, and Workspaces

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 2.1 | Account console vs. workspace-level administration | [`02-01-account-console-workspace-level-administration.sql`](ch02-inside-databricks-platform/02-01-account-console-workspace-level-administration.sql) | Listing |
| 2.2 | Core services: from notebooks to agents | [`02-02-core-services-notebooks-agents.yml`](ch02-inside-databricks-platform/02-02-core-services-notebooks-agents.yml) | Listing |
| 2.3 | Core services: from notebooks to agents | [`02-03-core-services-notebooks-agents.sql`](ch02-inside-databricks-platform/02-03-core-services-notebooks-agents.sql) | Listing |

## Chapter 3: Delta Lake Internals: The Transactional Backbone

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 3.1 | The _delta_log transaction log structure | [`03-01-delta-log-transaction-log-structure.txt`](ch03-delta-lake-internals/03-01-delta-log-transaction-log-structure.txt) | Folder layout |
| 3.2 | The _delta_log transaction log structure | [`03-02-delta-log-transaction-log-structure.json`](ch03-delta-lake-internals/03-02-delta-log-transaction-log-structure.json) | Example file |
| 3.3 | Time travel, VACUUM, and retention | [`03-03-time-travel-vacuum-retention.sql`](ch03-delta-lake-internals/03-03-time-travel-vacuum-retention.sql) | Listing |
| 3.4 | Time travel, VACUUM, and retention | [`03-04-time-travel-vacuum-retention.sql`](ch03-delta-lake-internals/03-04-time-travel-vacuum-retention.sql) | Listing |
| 3.5 | Schema enforcement and schema evolution | [`03-05-schema-enforcement-schema-evolution.py`](ch03-delta-lake-internals/03-05-schema-enforcement-schema-evolution.py) | Listing |
| 3.6 | Schema enforcement and schema evolution | [`03-06-schema-enforcement-schema-evolution.sql`](ch03-delta-lake-internals/03-06-schema-enforcement-schema-evolution.sql) | Listing |
| 3.7 | OPTIMIZE, Z-ordering, and liquid clustering | [`03-07-optimize-z-ordering-liquid-clustering.sql`](ch03-delta-lake-internals/03-07-optimize-z-ordering-liquid-clustering.sql) | Listing |
| 3.8 | OPTIMIZE, Z-ordering, and liquid clustering | [`03-08-optimize-z-ordering-liquid-clustering.sql`](ch03-delta-lake-internals/03-08-optimize-z-ordering-liquid-clustering.sql) | Listing |
| 3.9 | OPTIMIZE, Z-ordering, and liquid clustering | [`03-09-optimize-z-ordering-liquid-clustering.sql`](ch03-delta-lake-internals/03-09-optimize-z-ordering-liquid-clustering.sql) | Listing |
| 3.10 | Delta, Iceberg and UniForm: choosing a format for each table | [`03-10-delta-iceberg-uniform-choosing-format.sql`](ch03-delta-lake-internals/03-10-delta-iceberg-uniform-choosing-format.sql) | Listing |
| 3.11 | Delta, Iceberg and UniForm: choosing a format for each table › Managed Iceberg tables | [`03-11-managed-iceberg-tables.sql`](ch03-delta-lake-internals/03-11-managed-iceberg-tables.sql) | Listing |
| 3.12 | Change Data Feed fundamentals | [`03-12-change-data-feed-fundamentals.sql`](ch03-delta-lake-internals/03-12-change-data-feed-fundamentals.sql) | Listing |
| 3.13 | Change Data Feed fundamentals | [`03-13-change-data-feed-fundamentals.py`](ch03-delta-lake-internals/03-13-change-data-feed-fundamentals.py) | Listing |

## Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 4.1 | Three-level namespace: catalog.schema.table | [`04-01-three-level-namespace-catalog-schema.sql`](ch04-unity-catalog/04-01-three-level-namespace-catalog-schema.sql) | Naming pattern |
| 4.2 | Three-level namespace: catalog.schema.table | [`04-02-three-level-namespace-catalog-schema.sql`](ch04-unity-catalog/04-02-three-level-namespace-catalog-schema.sql) | Naming pattern |
| 4.3 | Three-level namespace: catalog.schema.table | [`04-03-three-level-namespace-catalog-schema.sql`](ch04-unity-catalog/04-03-three-level-namespace-catalog-schema.sql) | Listing |
| 4.4 | Three-level namespace: catalog.schema.table | [`04-04-three-level-namespace-catalog-schema.py`](ch04-unity-catalog/04-04-three-level-namespace-catalog-schema.py) | Listing |
| 4.5 | Three-level namespace: catalog.schema.table | [`04-05-three-level-namespace-catalog-schema.sql`](ch04-unity-catalog/04-05-three-level-namespace-catalog-schema.sql) | Listing |
| 4.6 | Access control model and privilege inheritance | [`04-06-access-control-model-privilege-inheritance.sql`](ch04-unity-catalog/04-06-access-control-model-privilege-inheritance.sql) | Listing |
| 4.7 | Access control model and privilege inheritance | [`04-07-access-control-model-privilege-inheritance.sql`](ch04-unity-catalog/04-07-access-control-model-privilege-inheritance.sql) | Listing |
| 4.8 | Row filters, column masks and ABAC › Row filters | [`04-08-row-filters.sql`](ch04-unity-catalog/04-08-row-filters.sql) | Listing |
| 4.9 | Row filters, column masks and ABAC › Column masks | [`04-09-column-masks.sql`](ch04-unity-catalog/04-09-column-masks.sql) | Listing |
| 4.10 | Row filters, column masks and ABAC › Attribute-based access control: one policy, many tables | [`04-10-attribute-based-access-control-one.sql`](ch04-unity-catalog/04-10-attribute-based-access-control-one.sql) | Listing |
| 4.11 | External locations, storage credentials, and volumes | [`04-11-external-locations-storage-credentials-volumes.sql`](ch04-unity-catalog/04-11-external-locations-storage-credentials-volumes.sql) | Listing |
| 4.12 | External locations, storage credentials, and volumes | [`04-12-external-locations-storage-credentials-volumes.sql`](ch04-unity-catalog/04-12-external-locations-storage-credentials-volumes.sql) | Listing |
| 4.13 | External locations, storage credentials, and volumes | [`04-13-external-locations-storage-credentials-volumes.sql`](ch04-unity-catalog/04-13-external-locations-storage-credentials-volumes.sql) | Listing |
| 4.14 | External locations, storage credentials, and volumes | [`04-14-external-locations-storage-credentials-volumes.sql`](ch04-unity-catalog/04-14-external-locations-storage-credentials-volumes.sql) | Listing |
| 4.15 | OpenSharing, Clean Rooms and federation | [`04-15-opensharing-clean-rooms-federation.sql`](ch04-unity-catalog/04-15-opensharing-clean-rooms-federation.sql) | Listing |
| 4.16 | OpenSharing, Clean Rooms and federation | [`04-16-opensharing-clean-rooms-federation.sql`](ch04-unity-catalog/04-16-opensharing-clean-rooms-federation.sql) | Listing |
| 4.17 | System tables for auditing and governance reporting | [`04-17-system-tables-auditing-governance-reporting.sql`](ch04-unity-catalog/04-17-system-tables-auditing-governance-reporting.sql) | Listing |
| 4.18 | System tables for auditing and governance reporting | [`04-18-system-tables-auditing-governance-reporting.sql`](ch04-unity-catalog/04-18-system-tables-auditing-governance-reporting.sql) | Listing |
| 4.19 | System tables for auditing and governance reporting | [`04-19-system-tables-auditing-governance-reporting.yml`](ch04-unity-catalog/04-19-system-tables-auditing-governance-reporting.yml) | Fragment |

## Chapter 5: Medallion Architecture: Designing Bronze, Silver, and Gold

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 5.1 | Bronze layer: raw ingestion and immutability principles | [`05-01-bronze-layer-raw-ingestion-immutability.py`](ch05-medallion-architecture/05-01-bronze-layer-raw-ingestion-immutability.py) | Listing |
| 5.2 | Bronze layer: raw ingestion and immutability principles | [`05-02-bronze-layer-raw-ingestion-immutability.sql`](ch05-medallion-architecture/05-02-bronze-layer-raw-ingestion-immutability.sql) | Listing |
| 5.3 | Silver layer: cleansing, conforming, and deduplication | [`05-03-silver-layer-cleansing-conforming-deduplication.py`](ch05-medallion-architecture/05-03-silver-layer-cleansing-conforming-deduplication.py) | Listing |
| 5.4 | Silver layer: cleansing, conforming, and deduplication | [`05-04-silver-layer-cleansing-conforming-deduplication.sql`](ch05-medallion-architecture/05-04-silver-layer-cleansing-conforming-deduplication.sql) | Listing |
| 5.5 | Gold layer: aggregation and serving patterns | [`05-05-gold-layer-aggregation-serving-patterns.sql`](ch05-medallion-architecture/05-05-gold-layer-aggregation-serving-patterns.sql) | Listing |
| 5.6 | Slowly changing dimensions with MERGE | [`05-06-slowly-changing-dimensions-merge.sql`](ch05-medallion-architecture/05-06-slowly-changing-dimensions-merge.sql) | Listing |
| 5.7 | Slowly changing dimensions with MERGE | [`05-07-slowly-changing-dimensions-merge.sql`](ch05-medallion-architecture/05-07-slowly-changing-dimensions-merge.sql) | Listing |
| 5.8 | Slowly changing dimensions with MERGE | [`05-08-slowly-changing-dimensions-merge.py`](ch05-medallion-architecture/05-08-slowly-changing-dimensions-merge.py) | Listing |
| 5.9 | Slowly changing dimensions with MERGE | [`05-09-slowly-changing-dimensions-merge.sql`](ch05-medallion-architecture/05-09-slowly-changing-dimensions-merge.sql) | Listing |
| 5.10 | Medallion layering across domains vs. data mesh | [`05-10-medallion-layering-across-domains-data.yml`](ch05-medallion-architecture/05-10-medallion-layering-across-domains-data.yml) | Listing |

## Chapter 6: Data Ingestion: Batch, Streaming, Auto Loader, and Lakeflow Pipelines

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 6.1 | Auto Loader: schema inference and file discovery | [`06-01-auto-loader-schema-inference-file.py`](ch06-data-ingestion/06-01-auto-loader-schema-inference-file.py) | Listing |
| 6.2 | Structured Streaming fundamentals and checkpointing | [`06-02-structured-streaming-fundamentals-checkpointing.py`](ch06-data-ingestion/06-02-structured-streaming-fundamentals-checkpointing.py) | Listing |
| 6.3 | Structured Streaming fundamentals and checkpointing › Real-Time Mode: when micro-batches are too slow | [`06-03-real-time-mode-micro-batches.py`](ch06-data-ingestion/06-03-real-time-mode-micro-batches.py) | Listing |
| 6.4 | Lakeflow pipelines | [`06-04-lakeflow-pipelines.py`](ch06-data-ingestion/06-04-lakeflow-pipelines.py) | Listing |
| 6.5 | Data quality expectations and quarantine patterns | [`06-05-data-quality-expectations-quarantine-patterns.py`](ch06-data-ingestion/06-05-data-quality-expectations-quarantine-patterns.py) | Listing |
| 6.6 | Data quality expectations and quarantine patterns | [`06-06-data-quality-expectations-quarantine-patterns.py`](ch06-data-ingestion/06-06-data-quality-expectations-quarantine-patterns.py) | Listing |
| 6.7 | CDC ingestion with MERGE and Change Data Feed › Lakeflow Connect: start with a managed connector | [`06-07-lakeflow-connect-start-managed-connector.sql`](ch06-data-ingestion/06-07-lakeflow-connect-start-managed-connector.sql) | Listing |
| 6.8 | CDC ingestion with MERGE and Change Data Feed › Lakeflow Connect: start with a managed connector | [`06-08-lakeflow-connect-start-managed-connector.py`](ch06-data-ingestion/06-08-lakeflow-connect-start-managed-connector.py) | Listing |
| 6.9 | CDC ingestion with MERGE and Change Data Feed › Lakeflow Connect: start with a managed connector | [`06-09-lakeflow-connect-start-managed-connector.sql`](ch06-data-ingestion/06-09-lakeflow-connect-start-managed-connector.sql) | Listing |
| 6.10 | CDC ingestion with MERGE and Change Data Feed › Lakeflow Connect: start with a managed connector | [`06-10-lakeflow-connect-start-managed-connector.py`](ch06-data-ingestion/06-10-lakeflow-connect-start-managed-connector.py) | Listing |
| 6.11 | Ingesting from Kafka, Kinesis, and Event Hubs | [`06-11-ingesting-kafka-kinesis-event-hubs.py`](ch06-data-ingestion/06-11-ingesting-kafka-kinesis-event-hubs.py) | Listing |
| 6.12 | Ingesting from Kafka, Kinesis, and Event Hubs | [`06-12-ingesting-kafka-kinesis-event-hubs.py`](ch06-data-ingestion/06-12-ingesting-kafka-kinesis-event-hubs.py) | Listing |

## Chapter 7: Compute Architecture: Clusters, Photon, SQL Warehouses, and Serverless

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 7.1 | Cluster types, lifecycle, and compute policies › Compute policies | [`07-01-compute-policies.json`](ch07-compute-architecture/07-01-compute-policies.json) | Listing |
| 7.2 | SQL warehouses: classic, pro, and serverless | [`07-02-sql-warehouses-classic-pro-serverless.sh`](ch07-compute-architecture/07-02-sql-warehouses-classic-pro-serverless.sh) | Listing |
| 7.3 | SQL warehouses: classic, pro, and serverless | [`07-03-sql-warehouses-classic-pro-serverless.sh`](ch07-compute-architecture/07-03-sql-warehouses-classic-pro-serverless.sh) | Listing |
| 7.4 | SQL warehouses: classic, pro, and serverless | [`07-04-sql-warehouses-classic-pro-serverless.yml`](ch07-compute-architecture/07-04-sql-warehouses-classic-pro-serverless.yml) | Fragment |
| 7.5 | Instance type selection and spot/preemptible usage › Spot instances | [`07-05-spot-instances.json`](ch07-compute-architecture/07-05-spot-instances.json) | Fragment |

## Chapter 8: Workflow Orchestration: Lakeflow Jobs and Declarative Automation Bundles

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 8.1 | Parameters, job clusters, and retries | [`08-01-parameters-job-clusters-retries.yml`](ch08-workflow-orchestration/08-01-parameters-job-clusters-retries.yml) | Fragment |
| 8.2 | Declarative Automation Bundles structure and syntax | [`08-02-declarative-automation-bundles-structure-syntax.txt`](ch08-workflow-orchestration/08-02-declarative-automation-bundles-structure-syntax.txt) | Folder layout |
| 8.3 | Declarative Automation Bundles structure and syntax | [`08-03-declarative-automation-bundles-structure-syntax.yml`](ch08-workflow-orchestration/08-03-declarative-automation-bundles-structure-syntax.yml) | Listing |
| 8.4 | Declarative Automation Bundles structure and syntax | [`08-04-declarative-automation-bundles-structure-syntax.yml`](ch08-workflow-orchestration/08-04-declarative-automation-bundles-structure-syntax.yml) | Listing |
| 8.5 | Declarative Automation Bundles structure and syntax | [`08-05-declarative-automation-bundles-structure-syntax.sh`](ch08-workflow-orchestration/08-05-declarative-automation-bundles-structure-syntax.sh) | Listing |

## Chapter 9: Data Modeling for the Lakehouse

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 9.1 | Dimensional modeling (star schemas) in Delta | [`09-01-dimensional-modeling-star-schemas-delta.sql`](ch09-data-modeling-lakehouse/09-01-dimensional-modeling-star-schemas-delta.sql) | Listing |
| 9.2 | Dimensional modeling (star schemas) in Delta | [`09-02-dimensional-modeling-star-schemas-delta.sql`](ch09-data-modeling-lakehouse/09-02-dimensional-modeling-star-schemas-delta.sql) | Listing |
| 9.3 | Data Vault on the Lakehouse | [`09-03-data-vault-lakehouse.sql`](ch09-data-modeling-lakehouse/09-03-data-vault-lakehouse.sql) | Listing |
| 9.4 | Data Vault on the Lakehouse | [`09-04-data-vault-lakehouse.sql`](ch09-data-modeling-lakehouse/09-04-data-vault-lakehouse.sql) | Listing |
| 9.5 | Data Vault on the Lakehouse | [`09-05-data-vault-lakehouse.sql`](ch09-data-modeling-lakehouse/09-05-data-vault-lakehouse.sql) | Listing |
| 9.6 | Data Vault on the Lakehouse | [`09-06-data-vault-lakehouse.py`](ch09-data-modeling-lakehouse/09-06-data-vault-lakehouse.py) | Listing |
| 9.7 | Wide/denormalized modeling for BI performance | [`09-07-wide-denormalized-modeling-bi-performance.sql`](ch09-data-modeling-lakehouse/09-07-wide-denormalized-modeling-bi-performance.sql) | Listing |
| 9.8 | Wide/denormalized modeling for BI performance | [`09-08-wide-denormalized-modeling-bi-performance.sql`](ch09-data-modeling-lakehouse/09-08-wide-denormalized-modeling-bi-performance.sql) | Listing |
| 9.9 | Modeling for streaming and CDC sources | [`09-09-modeling-streaming-cdc-sources.py`](ch09-data-modeling-lakehouse/09-09-modeling-streaming-cdc-sources.py) | Listing |

## Chapter 10: The Context Layer: Metric Views and Unity Ontology

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 10.1 | What context is made of › Start with comments: the cheapest accuracy you can buy | [`10-01-start-comments-cheapest-accuracy-you.sql`](ch10-context-layer/10-01-start-comments-cheapest-accuracy-you.sql) | Listing |
| 10.2 | Metric views: one definition for every number | [`10-02-metric-views-one-definition-every.yml`](ch10-context-layer/10-02-metric-views-one-definition-every.yml) | Listing |
| 10.3 | Metric views: one definition for every number | [`10-03-metric-views-one-definition-every.sql`](ch10-context-layer/10-03-metric-views-one-definition-every.sql) | Listing |
| 10.4 | Designing metric views that last › Making them fast | [`10-04-making-them-fast.yml`](ch10-context-layer/10-04-making-them-fast.yml) | Fragment |
| 10.5 | Designing metric views that last › Testing a metric | [`10-05-testing-metric.sql`](ch10-context-layer/10-05-testing-metric.sql) | Listing |
| 10.6 | Domains and Pages: the part you design | [`10-06-domains-pages-part-you-design.md`](ch10-context-layer/10-06-domains-pages-part-you-design.md) | Example page |

## Chapter 11: Lakebase: Operational Data for the Lakehouse

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 11.1 | What Lakebase is: serverless Postgres inside the platform | [`11-01-what-lakebase-serverless-postgres-inside.py`](ch11-lakebase/11-01-what-lakebase-serverless-postgres-inside.py) | Listing |
| 11.2 | What Lakebase is: serverless Postgres inside the platform | [`11-02-what-lakebase-serverless-postgres-inside.sql`](ch11-lakebase/11-02-what-lakebase-serverless-postgres-inside.sql) | Listing |
| 11.3 | Moving data: synced tables and the Change Data Feed | [`11-03-moving-data-synced-tables-change.sh`](ch11-lakebase/11-03-moving-data-synced-tables-change.sh) | Listing |

## Chapter 12: Performance Tuning and Cost Optimization

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 12.1 | Table layout revisited: partitioning, Z-ordering, and liquid clustering | [`12-01-table-layout-revisited-partitioning-z.sql`](ch12-performance-cost/12-01-table-layout-revisited-partitioning-z.sql) | Listing |
| 12.2 | File size health checks | [`12-02-file-size-health-checks.sql`](ch12-performance-cost/12-02-file-size-health-checks.sql) | Listing |
| 12.3 | File size health checks | [`12-03-file-size-health-checks.sql`](ch12-performance-cost/12-03-file-size-health-checks.sql) | Listing |
| 12.4 | Caching strategies: disk cache and materialized views | [`12-04-caching-strategies-disk-cache-materialized.py`](ch12-performance-cost/12-04-caching-strategies-disk-cache-materialized.py) | Listing |
| 12.5 | Caching strategies: disk cache and materialized views | [`12-05-caching-strategies-disk-cache-materialized.sql`](ch12-performance-cost/12-05-caching-strategies-disk-cache-materialized.sql) | Listing |
| 12.6 | Cost attribution with tags and system tables | [`12-06-cost-attribution-tags-system-tables.yml`](ch12-performance-cost/12-06-cost-attribution-tags-system-tables.yml) | Fragment |
| 12.7 | Cost attribution with tags and system tables | [`12-07-cost-attribution-tags-system-tables.sql`](ch12-performance-cost/12-07-cost-attribution-tags-system-tables.sql) | Listing |

## Chapter 13: Security, Compliance, and Governance at Scale

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 13.1 | Secrets management | [`13-01-secrets-management.sh`](ch13-security-compliance/13-01-secrets-management.sh) | Listing |
| 13.2 | Secrets management | [`13-02-secrets-management.py`](ch13-security-compliance/13-02-secrets-management.py) | Listing |
| 13.3 | Audit logging and system tables for compliance reporting | [`13-03-audit-logging-system-tables-compliance.sql`](ch13-security-compliance/13-03-audit-logging-system-tables-compliance.sql) | Listing |
| 13.4 | Audit logging and system tables for compliance reporting | [`13-04-audit-logging-system-tables-compliance.sql`](ch13-security-compliance/13-04-audit-logging-system-tables-compliance.sql) | Listing |

## Chapter 14: MLOps on Databricks: MLflow, Feature Engineering, and Model Serving

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 14.1 | MLflow tracking and experiment management | [`14-01-mlflow-tracking-experiment-management.py`](ch14-mlops/14-01-mlflow-tracking-experiment-management.py) | Listing |
| 14.2 | Feature engineering and the Online Feature Store | [`14-02-feature-engineering-online-feature-store.py`](ch14-mlops/14-02-feature-engineering-online-feature-store.py) | Listing |
| 14.3 | Feature engineering and the Online Feature Store | [`14-03-feature-engineering-online-feature-store.py`](ch14-mlops/14-03-feature-engineering-online-feature-store.py) | Listing |
| 14.4 | Feature engineering and the Online Feature Store | [`14-04-feature-engineering-online-feature-store.py`](ch14-mlops/14-04-feature-engineering-online-feature-store.py) | Listing |
| 14.5 | Unity Catalog model registry | [`14-05-unity-catalog-model-registry.py`](ch14-mlops/14-05-unity-catalog-model-registry.py) | Listing |
| 14.6 | Model deployment patterns and Model Serving | [`14-06-model-deployment-patterns-model-serving.py`](ch14-mlops/14-06-model-deployment-patterns-model-serving.py) | Listing |
| 14.7 | Model deployment patterns and Model Serving | [`14-07-model-deployment-patterns-model-serving.py`](ch14-mlops/14-07-model-deployment-patterns-model-serving.py) | Listing |
| 14.8 | Model deployment patterns and Model Serving | [`14-08-model-deployment-patterns-model-serving.sql`](ch14-mlops/14-08-model-deployment-patterns-model-serving.sql) | Listing |
| 14.9 | Integrating ML pipelines with Lakeflow Jobs | [`14-09-integrating-ml-pipelines-lakeflow-jobs.yml`](ch14-mlops/14-09-integrating-ml-pipelines-lakeflow-jobs.yml) | Listing |

## Chapter 15: Generative AI Foundations: Models, Search, RAG and Unity Gateway

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 15.1 | The AI building blocks and Foundation Model APIs | [`15-01-ai-building-blocks-foundation-model.py`](ch15-generative-ai-foundations/15-01-ai-building-blocks-foundation-model.py) | Listing |
| 15.2 | AI Search and embeddings on your data | [`15-02-ai-search-embeddings-data.py`](ch15-generative-ai-foundations/15-02-ai-search-embeddings-data.py) | Listing |
| 15.3 | AI Search and embeddings on your data | [`15-03-ai-search-embeddings-data.py`](ch15-generative-ai-foundations/15-03-ai-search-embeddings-data.py) | Listing |
| 15.4 | RAG architecture patterns on the Lakehouse | [`15-04-rag-architecture-patterns-lakehouse.sql`](ch15-generative-ai-foundations/15-04-rag-architecture-patterns-lakehouse.sql) | Listing |
| 15.5 | Fine-tuning and custom model training | [`15-05-fine-tuning-custom-model-training.json`](ch15-generative-ai-foundations/15-05-fine-tuning-custom-model-training.json) | Listing |

## Chapter 16: Agents, Genie and Databricks Apps

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 16.1 | Building agents with Agent Bricks | [`16-01-building-agents-agent-bricks.py`](ch16-agents-genie-apps/16-01-building-agents-agent-bricks.py) | Listing |
| 16.2 | Building agents with Agent Bricks | [`16-02-building-agents-agent-bricks.sh`](ch16-agents-genie-apps/16-02-building-agents-agent-bricks.sh) | Listing |
| 16.3 | Designing an agent you can trust › Put approval in the database, not in the prompt | [`16-03-put-approval-database-prompt.sql`](ch16-agents-genie-apps/16-03-put-approval-database-prompt.sql) | Listing |
| 16.4 | Databricks Apps: putting data and agents in front of people | [`16-04-databricks-apps-putting-data-agents.py`](ch16-agents-genie-apps/16-04-databricks-apps-putting-data-agents.py) | Listing |
| 16.5 | Evaluation, guardrails and responsible AI | [`16-05-evaluation-guardrails-responsible-ai.py`](ch16-agents-genie-apps/16-05-evaluation-guardrails-responsible-ai.py) | Listing |

## Chapter 17: Multi-Cloud, Multi-Workspace Architecture, and Disaster Recovery

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 17.1 | Cross-region replication of Delta tables | [`17-01-cross-region-replication-delta-tables.sql`](ch17-multi-cloud-dr/17-01-cross-region-replication-delta-tables.sql) | Listing |
| 17.2 | Metastore and catalog replication approaches | [`17-02-metastore-catalog-replication-approaches.tf`](ch17-multi-cloud-dr/17-02-metastore-catalog-replication-approaches.tf) | Listing |
| 17.3 | Metastore and catalog replication approaches | [`17-03-metastore-catalog-replication-approaches.sql`](ch17-multi-cloud-dr/17-03-metastore-catalog-replication-approaches.sql) | Listing |
| 17.4 | Backup strategies for tables and workspace configuration | [`17-04-backup-strategies-tables-workspace-configuration.yml`](ch17-multi-cloud-dr/17-04-backup-strategies-tables-workspace-configuration.yml) | Fragment |

## Chapter 18: CI/CD and DevOps for the Data Platform

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 18.1 | Git integration and Git folders | [`18-01-git-integration-git-folders.txt`](ch18-ci-cd-devops/18-01-git-integration-git-folders.txt) | Folder layout |
| 18.2 | Testing strategies for notebooks and pipelines › Unit tests for transformation logic | [`18-02-unit-tests-transformation-logic.py`](ch18-ci-cd-devops/18-02-unit-tests-transformation-logic.py) | Listing |
| 18.3 | Testing strategies for notebooks and pipelines › Unit tests for transformation logic | [`18-03-unit-tests-transformation-logic.py`](ch18-ci-cd-devops/18-03-unit-tests-transformation-logic.py) | Listing |
| 18.4 | Testing strategies for notebooks and pipelines › Integration tests against real Databricks compute | [`18-04-integration-tests-against-real-databricks.py`](ch18-ci-cd-devops/18-04-integration-tests-against-real-databricks.py) | Listing |
| 18.5 | Testing strategies for notebooks and pipelines › Data quality and expectation tests | [`18-05-data-quality-expectation-tests.py`](ch18-ci-cd-devops/18-05-data-quality-expectation-tests.py) | Listing |
| 18.6 | CI/CD with bundles and GitHub Actions or Azure DevOps | [`18-06-ci-cd-bundles-github-actions.yml`](ch18-ci-cd-devops/18-06-ci-cd-bundles-github-actions.yml) | Listing |
| 18.7 | CI/CD with bundles and GitHub Actions or Azure DevOps | [`18-07-ci-cd-bundles-github-actions.yml`](ch18-ci-cd-devops/18-07-ci-cd-bundles-github-actions.yml) | Listing |
| 18.8 | CI/CD with bundles and GitHub Actions or Azure DevOps | [`18-08-ci-cd-bundles-github-actions.yml`](ch18-ci-cd-devops/18-08-ci-cd-bundles-github-actions.yml) | Listing |
| 18.9 | CI/CD with bundles and GitHub Actions or Azure DevOps | [`18-09-ci-cd-bundles-github-actions.yml`](ch18-ci-cd-devops/18-09-ci-cd-bundles-github-actions.yml) | Listing |
| 18.10 | Infrastructure as code with the Databricks Terraform provider | [`18-10-infrastructure-code-databricks-terraform-provider.tf`](ch18-ci-cd-devops/18-10-infrastructure-code-databricks-terraform-provider.tf) | Listing |
| 18.11 | Observability, rollback, and release safety › Rollback strategy | [`18-11-rollback-strategy.sql`](ch18-ci-cd-devops/18-11-rollback-strategy.sql) | Listing |

## Chapter 19: Reference Architectures and Case Studies

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 19.1 | Retail/e-commerce analytics reference architecture › Architecture overview | [`19-01-architecture-overview.py`](ch19-reference-architectures/19-01-architecture-overview.py) | Listing |
| 19.2 | Retail/e-commerce analytics reference architecture › Governance and orchestration | [`19-02-governance-orchestration.yml`](ch19-reference-architectures/19-02-governance-orchestration.yml) | Listing |
| 19.3 | Financial services regulated-data architecture › Architecture overview | [`19-03-architecture-overview.sql`](ch19-reference-architectures/19-03-architecture-overview.sql) | Listing |
| 19.4 | Financial services regulated-data architecture › Fine-grained access control | [`19-04-fine-grained-access-control.sql`](ch19-reference-architectures/19-04-fine-grained-access-control.sql) | Listing |
| 19.5 | Financial services regulated-data architecture › Fine-grained access control | [`19-05-fine-grained-access-control.sql`](ch19-reference-architectures/19-05-fine-grained-access-control.sql) | Listing |
| 19.6 | Streaming IoT and manufacturing architecture › Architecture overview | [`19-06-architecture-overview.py`](ch19-reference-architectures/19-06-architecture-overview.py) | Listing |
| 19.7 | Enterprise data mesh with Unity Catalog as the backbone › Data products and discoverability | [`19-07-data-products-discoverability.sql`](ch19-reference-architectures/19-07-data-products-discoverability.sql) | Listing |
| 19.8 | Migration case study: legacy warehouse to Lakehouse › Migration strategy: parallel run, not lift-and-shift | [`19-08-migration-strategy-parallel-run-lift.py`](ch19-reference-architectures/19-08-migration-strategy-parallel-run-lift.py) | Listing |

## Chapter 20: The Road Ahead: Future Trends in Lakehouse Architecture

| Listing | Section | File | Type |
| --- | --- | --- | --- |
| 20.1 | Open table format convergence: Delta and Iceberg interoperability | [`20-01-open-table-format-convergence-delta.sql`](ch20-road-ahead/20-01-open-table-format-convergence-delta.sql) | Listing |
| 20.2 | The future of BI in an LLM-assisted world | [`20-02-future-bi-llm-assisted-world.sql`](ch20-road-ahead/20-02-future-bi-llm-assisted-world.sql) | Listing |
| 20.3 | Evolving governance and compliance demands | [`20-03-evolving-governance-compliance-demands.py`](ch20-road-ahead/20-03-evolving-governance-compliance-demands.py) | Listing |
| 20.4 | Skills architects will need going forward | [`20-04-skills-architects-will-need-going.yml`](ch20-road-ahead/20-04-skills-architects-will-need-going.yml) | Listing |
