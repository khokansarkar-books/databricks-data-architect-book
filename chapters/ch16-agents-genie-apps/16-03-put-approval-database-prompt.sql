-- The Data Architect's Guide to Databricks | Chapter 16: Agents, Genie and Databricks Apps | Designing an agent you can trust › Put approval in the database, not in the prompt | Listing 16.3

-- Lakebase (Postgres). The agent's role may add a request and read its status.
CREATE TABLE refund_requests (
    request_id   UUID PRIMARY KEY, -- sent by the caller, so a retry is harmless
    order_id     BIGINT        NOT NULL,
    amount       NUMERIC(10,2) NOT NULL CHECK (amount > 0),
    reason       TEXT          NOT NULL,
    evidence     JSONB         NOT NULL, -- what the agent saw
    trace_id     TEXT          NOT NULL, -- link to the MLflow trace
    status       TEXT          NOT NULL DEFAULT 'pending'
                 CHECK (status IN ('pending', 'approved', 'rejected', 'paid')),
    decided_by   TEXT,
    created_at   TIMESTAMPTZ   NOT NULL DEFAULT now()
);

GRANT INSERT (request_id, order_id, amount, reason, evidence, trace_id)
    ON refund_requests TO agent_role;
GRANT SELECT ON refund_requests TO agent_role;

GRANT SELECT, UPDATE (status, decided_by)
    ON refund_requests TO approval_app_role;
