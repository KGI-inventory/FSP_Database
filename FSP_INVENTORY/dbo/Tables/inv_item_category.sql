CREATE TABLE [dbo].[inv_item_category] (
    [row_sequence] NUMERIC (20)  NOT NULL,
    [created_by]   NVARCHAR (50) CONSTRAINT [df_inv_item_category_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]   DATETIME      CONSTRAINT [df_inv_item_category_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]   NVARCHAR (50) CONSTRAINT [df_inv_item_category_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]   DATETIME      CONSTRAINT [df_inv_item_category_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]   DATETIME      NULL,
    [name]         NVARCHAR (80) CONSTRAINT [df_inv_item_category_name] DEFAULT (N'') NOT NULL,
    [code]         NVARCHAR (30) CONSTRAINT [df_inv_item_category_code] DEFAULT (N'') NOT NULL,
    [is_active]    BIT           CONSTRAINT [df_inv_item_category_is_active] DEFAULT ((1)) NOT NULL,
    CONSTRAINT [pk_inv_item_category] PRIMARY KEY CLUSTERED ([row_sequence] ASC),
    CONSTRAINT [ck_inv_item_category_code] CHECK ([code]<>N'' AND [name]<>N''),
    CONSTRAINT [ck_inv_item_category_row_sequence] CHECK ([row_sequence]>(0))
);


GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_item_category_code]
    ON [dbo].[inv_item_category]([code] ASC);

