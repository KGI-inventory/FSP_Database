CREATE TABLE [dbo].[inv_requisition_detail] (
    [row_sequence]   NUMERIC (20)  NOT NULL,
    [created_by]     NVARCHAR (50) CONSTRAINT [df_inv_requisition_detail_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]     DATETIME      CONSTRAINT [df_inv_requisition_detail_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]     NVARCHAR (50) CONSTRAINT [df_inv_requisition_detail_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]     DATETIME      CONSTRAINT [df_inv_requisition_detail_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]     DATETIME      NULL,
    [requisition_id] NUMERIC (20)  CONSTRAINT [df_inv_requisition_detail_requisition_id] DEFAULT ((0)) NOT NULL,
    [item_id]        NUMERIC (20)  CONSTRAINT [df_inv_requisition_detail_item_id] DEFAULT ((0)) NOT NULL,
    [requested_qty]  NUMERIC (18)  CONSTRAINT [df_inv_requisition_detail_requested_qty] DEFAULT ((0)) NOT NULL,
    [issue_mode]     NVARCHAR (12) CONSTRAINT [df_inv_requisition_detail_issue_mode] DEFAULT (N'') NOT NULL,
    [requested_unit] NVARCHAR (20) CONSTRAINT [df_inv_requisition_detail_requested_unit] DEFAULT (N'') NOT NULL,
    [unit_factor]    NUMERIC (18)  CONSTRAINT [df_inv_requisition_detail_unit_factor] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [pk_inv_requisition_detail] PRIMARY KEY CLUSTERED ([row_sequence] ASC),
    CONSTRAINT [ck_inv_requisition_detail_issue_mode] CHECK ([issue_mode]=N'APPROVAL' OR [issue_mode]=N'EXEMPT'),
    CONSTRAINT [ck_inv_requisition_detail_requested_qty] CHECK ([requested_qty]>(0)),
    CONSTRAINT [ck_inv_requisition_detail_requisition_id] CHECK ([requisition_id]>(0) AND [item_id]>(0)),
    CONSTRAINT [ck_inv_requisition_detail_row_sequence] CHECK ([row_sequence]>(0))
);


GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_requisition_detail_requisition_id_item_id]
    ON [dbo].[inv_requisition_detail]([requisition_id] ASC, [item_id] ASC);


GO
CREATE NONCLUSTERED INDEX [idx_inv_requisition_detail_item_id]
    ON [dbo].[inv_requisition_detail]([item_id] ASC);

