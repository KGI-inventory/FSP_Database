CREATE TABLE [dbo].[inv_stock_alert] (
    [row_sequence]  NUMERIC (20)  NOT NULL,
    [created_by]    NVARCHAR (50) CONSTRAINT [df_inv_stock_alert_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]    DATETIME      CONSTRAINT [df_inv_stock_alert_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]    NVARCHAR (50) CONSTRAINT [df_inv_stock_alert_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]    DATETIME      CONSTRAINT [df_inv_stock_alert_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]    DATETIME      NULL,
    [item_id]       NUMERIC (20)  CONSTRAINT [df_inv_stock_alert_item_id] DEFAULT ((0)) NOT NULL,
    [opened_at]     DATETIME      CONSTRAINT [df_inv_stock_alert_opened_at] DEFAULT (getdate()) NOT NULL,
    [closed_at]     DATETIME      NULL,
    [threshold_qty] NUMERIC (18)  CONSTRAINT [df_inv_stock_alert_threshold_qty] DEFAULT ((0)) NOT NULL,
    [actual_qty]    NUMERIC (18)  CONSTRAINT [df_inv_stock_alert_actual_qty] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [pk_inv_stock_alert] PRIMARY KEY CLUSTERED ([row_sequence] ASC),
    CONSTRAINT [ck_inv_stock_alert_actual_qty] CHECK ([actual_qty]>=(0) AND [actual_qty]<[threshold_qty]),
    CONSTRAINT [ck_inv_stock_alert_closed_at] CHECK ([closed_at] IS NULL OR [closed_at]>=[opened_at]),
    CONSTRAINT [ck_inv_stock_alert_item_id] CHECK ([item_id]>(0)),
    CONSTRAINT [ck_inv_stock_alert_row_sequence] CHECK ([row_sequence]>(0))
);


GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_stock_alert_item_id]
    ON [dbo].[inv_stock_alert]([item_id] ASC) WHERE ([closed_at] IS NULL);


GO
CREATE NONCLUSTERED INDEX [idx_inv_stock_alert_item_id_opened_at]
    ON [dbo].[inv_stock_alert]([item_id] ASC, [opened_at] ASC);

