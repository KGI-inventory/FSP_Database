CREATE TABLE [dbo].[inv_safety_stock_rule] (
    [row_sequence]        NUMERIC (20)    NOT NULL,
    [created_by]          NVARCHAR (50)   CONSTRAINT [df_inv_safety_stock_rule_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]          DATETIME        CONSTRAINT [df_inv_safety_stock_rule_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]          NVARCHAR (50)   CONSTRAINT [df_inv_safety_stock_rule_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]          DATETIME        CONSTRAINT [df_inv_safety_stock_rule_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]          DATETIME        NULL,
    [item_id]             NUMERIC (20)    CONSTRAINT [df_inv_safety_stock_rule_item_id] DEFAULT ((0)) NOT NULL,
    [usage_source]        NVARCHAR (10)   CONSTRAINT [df_inv_safety_stock_rule_usage_source] DEFAULT (N'') NOT NULL,
    [base_qty]            NUMERIC (18)    CONSTRAINT [df_inv_safety_stock_rule_base_qty] DEFAULT ((0)) NOT NULL,
    [factor]              NUMERIC (6, 3)  CONSTRAINT [df_inv_safety_stock_rule_factor] DEFAULT ((1)) NOT NULL,
    [sample_from_at]      DATETIME        NULL,
    [sample_to_at]        DATETIME        NULL,
    [suggested_qty]       NUMERIC (24, 3) CONSTRAINT [df_inv_safety_stock_rule_suggested_qty] DEFAULT ((0)) NOT NULL,
    [final_threshold_qty] NUMERIC (18)    CONSTRAINT [df_inv_safety_stock_rule_final_threshold_qty] DEFAULT ((0)) NOT NULL,
    [forecast_qty]        NUMERIC (18)    CONSTRAINT [df_inv_safety_stock_rule_forecast_qty] DEFAULT ((0)) NOT NULL,
    [forecast_from_at]    DATETIME        NULL,
    [forecast_to_at]      DATETIME        NULL,
    [forecast_at]         DATETIME        NULL,
    [is_active]           BIT             CONSTRAINT [df_inv_safety_stock_rule_is_active] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [pk_inv_safety_stock_rule] PRIMARY KEY CLUSTERED ([row_sequence] ASC),
    CONSTRAINT [ck_inv_safety_stock_rule_forecast_at] CHECK ([forecast_at] IS NULL AND [forecast_from_at] IS NULL AND [forecast_to_at] IS NULL AND [forecast_qty]=(0) OR [forecast_at] IS NOT NULL AND [forecast_from_at] IS NOT NULL AND [forecast_to_at] IS NOT NULL AND [forecast_to_at]>[forecast_from_at] AND [forecast_qty]>=(0)),
    CONSTRAINT [ck_inv_safety_stock_rule_item_id] CHECK ([item_id]>(0)),
    CONSTRAINT [ck_inv_safety_stock_rule_row_sequence] CHECK ([row_sequence]>(0)),
    CONSTRAINT [ck_inv_safety_stock_rule_suggested_qty] CHECK ([base_qty]>=(0) AND [factor]>=(1) AND [suggested_qty]=[base_qty]*[factor] AND [final_threshold_qty]>=(0)),
    CONSTRAINT [ck_inv_safety_stock_rule_usage_source] CHECK ([usage_source]=N'HISTORY' AND [sample_from_at] IS NOT NULL AND [sample_to_at] IS NOT NULL AND [sample_to_at]>[sample_from_at] OR [usage_source]=N'MANUAL' AND ([sample_from_at] IS NULL AND [sample_to_at] IS NULL OR [sample_from_at] IS NOT NULL AND [sample_to_at] IS NOT NULL AND [sample_to_at]>[sample_from_at]))
);


GO
CREATE UNIQUE NONCLUSTERED INDEX [idx_inv_safety_stock_rule_item_id]
    ON [dbo].[inv_safety_stock_rule]([item_id] ASC);

