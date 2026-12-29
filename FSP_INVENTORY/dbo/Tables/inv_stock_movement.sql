CREATE TABLE [dbo].[inv_stock_movement] (
    [row_sequence]          NUMERIC (20)   NOT NULL,
    [created_by]            NVARCHAR (50)  CONSTRAINT [df_inv_stock_movement_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]            DATETIME       CONSTRAINT [df_inv_stock_movement_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]            NVARCHAR (50)  CONSTRAINT [df_inv_stock_movement_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]            DATETIME       CONSTRAINT [df_inv_stock_movement_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]            DATETIME       NULL,
    [item_id]               NUMERIC (20)   CONSTRAINT [df_inv_stock_movement_item_id] DEFAULT ((0)) NOT NULL,
    [requisition_detail_id] NUMERIC (20)   CONSTRAINT [df_inv_stock_movement_requisition_detail_id] DEFAULT ((0)) NOT NULL,
    [movement_type]         NVARCHAR (10)  CONSTRAINT [df_inv_stock_movement_movement_type] DEFAULT (N'') NOT NULL,
    [delta_qty]             NUMERIC (18)   CONSTRAINT [df_inv_stock_movement_delta_qty] DEFAULT ((0)) NOT NULL,
    [after_qty]             NUMERIC (18)   CONSTRAINT [df_inv_stock_movement_after_qty] DEFAULT ((0)) NOT NULL,
    [revision]              NUMERIC (20)   CONSTRAINT [df_inv_stock_movement_revision] DEFAULT ((0)) NOT NULL,
    [operation_key]         NVARCHAR (120) CONSTRAINT [df_inv_stock_movement_operation_key] DEFAULT (N'') NOT NULL,
    [operator_id]           NVARCHAR (30)  CONSTRAINT [df_inv_stock_movement_operator_id] DEFAULT (N'') NOT NULL,
    [posted_at]             DATETIME       CONSTRAINT [df_inv_stock_movement_posted_at] DEFAULT (getdate()) NOT NULL,
    [receipt_source]        NVARCHAR (120) CONSTRAINT [df_inv_stock_movement_receipt_source] DEFAULT (N'') NOT NULL,
    [receipt_no]            NVARCHAR (40)  CONSTRAINT [df_inv_stock_movement_receipt_no] DEFAULT (N'') NOT NULL,
    [receipt_purpose]       NVARCHAR (200) CONSTRAINT [df_inv_stock_movement_receipt_purpose] DEFAULT (N'') NOT NULL,
    [receipt_reason]        NVARCHAR (200) CONSTRAINT [df_inv_stock_movement_receipt_reason] DEFAULT (N'') NOT NULL,
    [input_qty]             NUMERIC (18)   CONSTRAINT [df_inv_stock_movement_input_qty] DEFAULT ((0)) NOT NULL,
    [input_unit]            NVARCHAR (20)  CONSTRAINT [df_inv_stock_movement_input_unit] DEFAULT (N'') NOT NULL,
    [unit_factor]           NUMERIC (18)   CONSTRAINT [df_inv_stock_movement_unit_factor] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [pk_inv_stock_movement] PRIMARY KEY CLUSTERED ([row_sequence] ASC),
    CONSTRAINT [ck_inv_stock_movement_after_qty] CHECK ([after_qty]>=(0) AND ([after_qty]-[delta_qty])>=(0)),
    CONSTRAINT [ck_inv_stock_movement_item_id] CHECK ([item_id]>(0) AND [revision]>(0) AND [operator_id]<>N'' AND [operation_key]<>N''),
    CONSTRAINT [ck_inv_stock_movement_movement_type] CHECK ([movement_type]=N'RECEIPT' AND [requisition_detail_id]=(0) AND [delta_qty]>(0) AND [receipt_source]<>N'' AND [receipt_reason]<>N'' AND [receipt_purpose]<>N'' OR [movement_type]=N'ISSUE' AND [requisition_detail_id]>(0) AND [delta_qty]<(0) AND [receipt_source]=N'' AND [receipt_no]=N'' AND [receipt_purpose]=N'' AND [receipt_reason]=N''),
    CONSTRAINT [ck_inv_stock_movement_row_sequence] CHECK ([row_sequence]>(0))
);


GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_stock_movement_operation_key]
    ON [dbo].[inv_stock_movement]([operation_key] ASC);


GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_stock_movement_requisition_detail_id]
    ON [dbo].[inv_stock_movement]([requisition_detail_id] ASC) WHERE ([requisition_detail_id]>(0));


GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_stock_movement_item_id_revision]
    ON [dbo].[inv_stock_movement]([item_id] ASC, [revision] ASC);


GO
CREATE NONCLUSTERED INDEX [idx_inv_stock_movement_item_id_posted_at]
    ON [dbo].[inv_stock_movement]([item_id] ASC, [posted_at] ASC);

