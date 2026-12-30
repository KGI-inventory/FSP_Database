CREATE TABLE [dbo].[inv_item_unit] (
    [row_sequence] NUMERIC (20)  NOT NULL,
    [created_by]   NVARCHAR (50) CONSTRAINT [df_inv_item_unit_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]   DATETIME      CONSTRAINT [df_inv_item_unit_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]   NVARCHAR (50) CONSTRAINT [df_inv_item_unit_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]   DATETIME      CONSTRAINT [df_inv_item_unit_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]   DATETIME      NULL,
    [item_id]      NUMERIC (20)  CONSTRAINT [df_inv_item_unit_item_id] DEFAULT ((0)) NOT NULL,
    [unit]         NVARCHAR (20) CONSTRAINT [df_inv_item_unit_unit] DEFAULT (N'') NOT NULL,
    [factor]       NUMERIC (18)  CONSTRAINT [df_inv_item_unit_factor] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [pk_inv_item_unit] PRIMARY KEY CLUSTERED ([row_sequence] ASC),
    CONSTRAINT [ck_inv_item_unit_factor] CHECK ([factor]>(0)),
    CONSTRAINT [ck_inv_item_unit_item_id] CHECK ([item_id]>(0)),
    CONSTRAINT [ck_inv_item_unit_row_sequence] CHECK ([row_sequence]>(0)),
    CONSTRAINT [ck_inv_item_unit_unit] CHECK ([unit]<>N'')
);




GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_item_unit_item_id_unit]
    ON [dbo].[inv_item_unit]([item_id] ASC, [unit] ASC);


GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_item_unit_item_id_factor]
    ON [dbo].[inv_item_unit]([item_id] ASC, [factor] ASC);

