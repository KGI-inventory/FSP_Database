CREATE TABLE [dbo].[inv_requisition] (
    [row_sequence]         NUMERIC (20)   NOT NULL,
    [created_by]           NVARCHAR (50)  CONSTRAINT [df_inv_requisition_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]           DATETIME       CONSTRAINT [df_inv_requisition_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]           NVARCHAR (50)  CONSTRAINT [df_inv_requisition_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]           DATETIME       CONSTRAINT [df_inv_requisition_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]           DATETIME       NULL,
    [request_no]           NVARCHAR (40)  CONSTRAINT [df_inv_requisition_request_no] DEFAULT (N'') NOT NULL,
    [request_key]          NVARCHAR (80)  CONSTRAINT [df_inv_requisition_request_key] DEFAULT (N'') NOT NULL,
    [applicant_id]         NVARCHAR (30)  CONSTRAINT [df_inv_requisition_applicant_id] DEFAULT (N'') NOT NULL,
    [department_id]        NVARCHAR (50)  CONSTRAINT [df_inv_requisition_department_id] DEFAULT (N'') NOT NULL,
    [reason]               NVARCHAR (300) CONSTRAINT [df_inv_requisition_reason] DEFAULT (N'') NOT NULL,
    [status]               NVARCHAR (20)  CONSTRAINT [df_inv_requisition_status] DEFAULT (N'DRAFT') NOT NULL,
    [approval_attempt]     NUMERIC (20)   CONSTRAINT [df_inv_requisition_approval_attempt] DEFAULT ((0)) NOT NULL,
    [approval_request_key] NVARCHAR (80)  CONSTRAINT [df_inv_requisition_approval_request_key] DEFAULT (N'') NOT NULL,
    [workflow_id]          NVARCHAR (80)  CONSTRAINT [df_inv_requisition_workflow_id] DEFAULT (N'') NOT NULL,
    [approval_event_seq]   NUMERIC (20)   CONSTRAINT [df_inv_requisition_approval_event_seq] DEFAULT ((0)) NOT NULL,
    [submitted_at]         DATETIME       NULL,
    [approved_at]          DATETIME       NULL,
    [issued_at]            DATETIME       NULL,
    [issuer_id]            NVARCHAR (30)  CONSTRAINT [df_inv_requisition_issuer_id] DEFAULT (N'') NOT NULL,
    [delivery_method]      NVARCHAR (12)  CONSTRAINT [df_inv_requisition_delivery_method] DEFAULT (N'') NOT NULL,
    [recipient_name]       NVARCHAR (100) CONSTRAINT [df_inv_requisition_recipient_name] DEFAULT (N'') NOT NULL,
    [delivery_address]     NVARCHAR (300) CONSTRAINT [df_inv_requisition_delivery_address] DEFAULT (N'') NOT NULL,
    CONSTRAINT [pk_inv_requisition] PRIMARY KEY CLUSTERED ([row_sequence] ASC),
    CONSTRAINT [ck_inv_requisition_approval_attempt] CHECK ([approval_attempt]=(0) AND [approval_request_key]=N'' AND [workflow_id]=N'' AND [approval_event_seq]=(0) AND [approved_at] IS NULL OR [approval_attempt]>(0) AND [approval_request_key]<>N'' AND [approval_event_seq]>=(0)),
    CONSTRAINT [ck_inv_requisition_issued_at] CHECK ([status]=N'FULFILLED' AND [issued_at] IS NOT NULL AND [issuer_id]<>N'' OR [status]<>N'FULFILLED' AND [issued_at] IS NULL AND [issuer_id]=N''),
    CONSTRAINT [ck_inv_requisition_request_no] CHECK ([request_no]<>N'' AND [request_key]<>N'' AND [applicant_id]<>N'' AND [department_id]<>N''),
    CONSTRAINT [ck_inv_requisition_row_sequence] CHECK ([row_sequence]>(0)),
    CONSTRAINT [ck_inv_requisition_status] CHECK ([status]=N'FULFILLED' OR [status]=N'READY_TO_ISSUE' OR [status]=N'CANCELLED' OR [status]=N'REJECTED' OR [status]=N'RETURNED' OR [status]=N'IN_APPROVAL' OR [status]=N'SUBMITTING' OR [status]=N'DRAFT'),
    CONSTRAINT [ck_inv_requisition_workflow_id] CHECK ([approval_event_seq]=(0) OR [workflow_id]<>N'')
);


GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_requisition_request_no]
    ON [dbo].[inv_requisition]([request_no] ASC);


GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_requisition_request_key]
    ON [dbo].[inv_requisition]([request_key] ASC);


GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_requisition_approval_request_key]
    ON [dbo].[inv_requisition]([approval_request_key] ASC) WHERE ([approval_request_key]<>N'');


GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_requisition_workflow_id]
    ON [dbo].[inv_requisition]([workflow_id] ASC) WHERE ([workflow_id]<>N'');


GO
CREATE NONCLUSTERED INDEX [idx_inv_requisition_applicant_id_submitted_at]
    ON [dbo].[inv_requisition]([applicant_id] ASC, [submitted_at] ASC);


GO
CREATE NONCLUSTERED INDEX [idx_inv_requisition_department_id_status_submitted_at]
    ON [dbo].[inv_requisition]([department_id] ASC, [status] ASC, [submitted_at] ASC);

