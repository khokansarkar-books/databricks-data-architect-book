<p align="center">
  <a href="https://www.amazon.com/dp/B0HCPJPNCR"><img src="docs/images/cover.jpg" alt="The Data Architect's Guide to Databricks, January 2027 edition, by Khokan Sarkar" width="260"></a>
</p>

<h1 align="center">The Data Architect's Guide to Databricks</h1>

<p align="center"><b>A Complete Guide to Designing, Securing, and Scaling the Lakehouse Platform</b><br>
Companion code for the book by <b>Khokan Sarkar</b> · January 2027 edition<br>
<i>The Databricks Data and AI Engineering Series</i></p>

<p align="center">
  <a href="https://www.amazon.com/dp/B0HCPJPNCR"><b>Kindle edition on Amazon</b></a> &nbsp;·&nbsp;
  <a href="https://www.amazon.com/dp/B0HCPGBRZJ"><b>Paperback on Amazon</b></a> &nbsp;·&nbsp;
  <a href="https://www.amazon.com/dp/B0HPWMJ49X"><b>Hardcover on Amazon</b></a>
</p>

---

## About the book

Most Databricks platforms are held back less by the technology than by decisions made in the first few months: how catalogs are laid out, where compute runs, who can see which data, and what each number means. *The Data Architect's Guide to Databricks* explains how the platform works underneath, from the control and compute planes to the **Delta Lake** transaction log and **Unity Catalog**, then turns each subject into a design choice with clear trade-offs and a recommended default.

The January 2027 edition adds two chapters: **the context layer**, with metric views and Unity Ontology, and **agents, Genie and Databricks Apps**, with an approval pattern that keeps an agent from completing a costly action on its own.

<p align="center">
  <img src="docs/images/lakehouse-four-layers.png" alt="The 2027 lakehouse as four layers inside Unity Catalog" width="820">
  <br><sub>Figure 1.2 from the book: the 2027 lakehouse as four layers inside Unity Catalog</sub>
</p>

### What you will find here

The 143 code listings from the book, in SQL, Python, YAML, Terraform and shell, one file each, named by chapter and section:

- Grants, row filters, column masks and ABAC policies in Unity Catalog, plus audit and billing queries on system tables
- Bronze, silver and gold patterns with Auto Loader, Lakeflow pipelines, expectations and SCD Type 2
- Compute policies, SQL warehouses and Declarative Automation Bundles
- Star schema, Data Vault and wide-table models, and a metric view with a test against signed-off figures
- Lakebase tables and a human-approval queue for an agent
- MLflow, Feature Engineering, Model Serving, AI Search, RAG and agent evaluation
- Disaster recovery, Terraform, unit and integration tests, and GitHub Actions and Azure Pipelines workflows

<p align="center">
  <img src="docs/images/context-layer.png" alt="Five kinds of context between the data and the people and agents that use it" width="700">
  <br><sub>Figure 10.1: the context layer, new in the January 2027 edition</sub>
</p>

<p align="center">
  <img src="docs/images/customer-service-agent.png" alt="A customer service agent with read tools, action tools, AI Search, Lakebase and Unity Gateway" width="760">
  <br><sub>Figure 19.5: a customer service agent that can act, with every step governed</sub>
</p>

The book explains the decision behind each listing, the options it rejects and the default to start from, with 34 diagrams, six reference architectures and appendices of default decisions and feature stages to check. **[Get the Kindle edition](https://www.amazon.com/dp/B0HCPJPNCR)**, **[the paperback](https://www.amazon.com/dp/B0HCPGBRZJ)** or **[the hardcover](https://www.amazon.com/dp/B0HPWMJ49X)**.

## What is here

| Path | Use it when you want to |
| --- | --- |
| [`chapters/`](chapters) | Copy a listing while you read. All 143 listings, indexed by chapter and section |
| [`ERRATA.md`](ERRATA.md) | See corrections, and what has and has not been tested |

This book is about design decisions, so there is no single project to deploy. Each listing shows one decision on its own.

## Using the listings

- **You need** a Databricks workspace with Unity Catalog. Most listings also need serverless compute or a SQL warehouse; a few need Lakebase, Model Serving or the Databricks CLI.
- **Names are examples.** Catalogs such as `prod` and `main`, groups and storage paths stand in for yours. Change them before you run anything.
- **Try them in a development workspace first.** Several listings change permissions, create shares or storage credentials, or delete old files. Do not run those against production until you have read the chapter.
- **Check the release stage.** Features marked Beta or Public Preview in the book can change. Appendix C lists them.

> Running these listings uses billable compute on paid workspaces.

## Questions and corrections

Databricks changes quickly. If a listing does not work, open an issue with the chapter, the section heading, the error message and your cloud (AWS, Azure or Google Cloud).

## Enjoying the book?

If this book or its code helped you, please consider leaving a short, honest review on Amazon. Reviews help other engineers find the book and help keep the series up to date.

**[Write a review on Amazon](https://www.amazon.com/review/create-review?asin=B0HCPJPNCR)** · ⭐ Star this repository on GitHub

## On the website

- [Posts from this book](https://khokansarkar-books.github.io/books/databricks-data-architect/#posts): short, practical fixes for real problems

## Also in The Databricks Data and AI Engineering Series

- *Databricks for Data Engineers* ([companion code](https://github.com/khokansarkar-books/databricks-data-engineering-book))
- *Mastering Databricks Lakeflow* ([companion code](https://github.com/khokansarkar-books/databricks-lakeflow-book))
- *Mastering Databricks Unity Catalog*
- *Mastering Databricks Lakebase*
- *Building AI Agents on Databricks*
- *Building Production Agentic Solutions on Databricks*
- *Databricks AI/BI and Advanced Analytics*
- *Databricks Genie & Ontology*

[See all books by Khokan Sarkar on Amazon](https://www.amazon.com/s?k=Khokan+Sarkar+Databricks)

## Licence

The code is under the [MIT Licence](LICENSE). The licence covers the code only: the text, diagrams and cover of the book, including the images in [`docs/images`](docs/images), are © Khokan Sarkar, all rights reserved.

Databricks, Delta Lake, Unity Catalog, Lakeflow and Lakebase are trademarks of Databricks, Inc. This is an independent project, not affiliated with or endorsed by Databricks.
