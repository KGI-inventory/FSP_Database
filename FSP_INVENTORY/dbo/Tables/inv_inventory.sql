CREATE TABLE [dbo].[inv_inventory] (
    [row_sequence] NUMERIC (20)  NOT NULL,
    [created_by]   NVARCHAR (50) CONSTRAINT [df_inv_inventory_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]   DATETIME      CONSTRAINT [df_inv_inventory_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]   NVARCHAR (50) CONSTRAINT [df_inv_inventory_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]   DATETIME      CONSTRAINT [df_inv_inventory_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]   DATETIME      NULL,
    [item_id]      NUMERIC (20)  CONSTRAINT [df_inv_inventory_item_id] DEFAULT ((0)) NOT NULL,
    [on_hand]      NUMERIC (18)  CONSTRAINT [df_inv_inventory_on_hand] DEFAULT ((0)) NOT NULL,
    [revision]     NUMERIC (20)  CONSTRAINT [df_inv_inventory_revision] DEFAULT ((0)) NOT NULL,
    [reserved_qty] NUMERIC (18)  CONSTRAINT [df_inv_inventory_reserved_qty] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [pk_inv_inventory] PRIMARY KEY CLUSTERED ([row_sequence] ASC),
    CONSTRAINT [ck_inv_inventory_item_id] CHECK ([item_id]>(0)),
    CONSTRAINT [ck_inv_inventory_on_hand] CHECK ([on_hand]>=(0) AND [revision]>=(0)),
    CONSTRAINT [ck_inv_inventory_reserved_qty] CHECK ([reserved_qty]>=(0) AND [reserved_qty]<=[on_hand]),
    CONSTRAINT [ck_inv_inventory_row_sequence] CHECK ([row_sequence]>(0))
);




GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_inventory_item_id]
    ON [dbo].[inv_inventory]([item_id] ASC);

