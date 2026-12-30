CREATE TABLE [dbo].[inv_item] (
    [row_sequence]        NUMERIC (20)   NOT NULL,
    [created_by]          NVARCHAR (50)  CONSTRAINT [df_inv_item_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]          DATETIME       CONSTRAINT [df_inv_item_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]          NVARCHAR (50)  CONSTRAINT [df_inv_item_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]          DATETIME       CONSTRAINT [df_inv_item_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]          DATETIME       NULL,
    [name]                NVARCHAR (100) CONSTRAINT [df_inv_item_name] DEFAULT (N'') NOT NULL,
    [item_category_id]    NUMERIC (20)   CONSTRAINT [df_inv_item_item_category_id] DEFAULT ((0)) NOT NULL,
    [code]                NVARCHAR (30)  CONSTRAINT [df_inv_item_code] DEFAULT (N'') NOT NULL,
    [unit]                NVARCHAR (20)  CONSTRAINT [df_inv_item_unit] DEFAULT (N'') NOT NULL,
    [issue_mode]          NVARCHAR (12)  CONSTRAINT [df_inv_item_issue_mode] DEFAULT (N'') NOT NULL,
    [is_active]           BIT            CONSTRAINT [df_inv_item_is_active] DEFAULT ((1)) NOT NULL,
    [min_issue_unit]      NVARCHAR (20)  CONSTRAINT [df_inv_item_min_issue_unit] DEFAULT (N'') NOT NULL,
    [max_issue_unit]      NVARCHAR (20)  CONSTRAINT [df_inv_item_max_issue_unit] DEFAULT (N'') NOT NULL,
    [max_issue_qty]       NUMERIC (18)   CONSTRAINT [df_inv_item_max_issue_qty] DEFAULT ((0)) NOT NULL,
    [deactivation_reason] NVARCHAR (200) CONSTRAINT [df_inv_item_deactivation_reason] DEFAULT (N'') NOT NULL,
    [activation_reason]   NVARCHAR (200) CONSTRAINT [df_inv_item_activation_reason] DEFAULT (N'') NOT NULL,
    [is_serial_managed]   BIT            CONSTRAINT [df_inv_item_is_serial_managed] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [pk_inv_item] PRIMARY KEY CLUSTERED ([row_sequence] ASC),
    CONSTRAINT [ck_inv_item_code] CHECK ([code]<>N'' AND [name]<>N'' AND [unit]<>N''),
    CONSTRAINT [ck_inv_item_issue_mode] CHECK ([issue_mode]=N'APPROVAL' OR [issue_mode]=N'EXEMPT'),
    CONSTRAINT [ck_inv_item_item_category_id] CHECK ([item_category_id]>(0)),
    CONSTRAINT [ck_inv_item_row_sequence] CHECK ([row_sequence]>(0))
);




GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_item_code]
    ON [dbo].[inv_item]([code] ASC);


GO
CREATE NONCLUSTERED INDEX [idx_inv_item_item_category_id_is_active]
    ON [dbo].[inv_item]([item_category_id] ASC, [is_active] ASC);


GO
CREATE NONCLUSTERED INDEX [idx_inv_item_name]
    ON [dbo].[inv_item]([name] ASC);

