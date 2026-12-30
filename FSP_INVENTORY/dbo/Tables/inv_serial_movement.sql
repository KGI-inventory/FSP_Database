CREATE TABLE [dbo].[inv_serial_movement] (
    [row_sequence]      NUMERIC (20)   NOT NULL,
    [created_by]        NVARCHAR (50)  CONSTRAINT [df_inv_serial_movement_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]        DATETIME       CONSTRAINT [df_inv_serial_movement_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]        NVARCHAR (50)  CONSTRAINT [df_inv_serial_movement_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]        DATETIME       CONSTRAINT [df_inv_serial_movement_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]        DATETIME       NULL,
    [stock_movement_id] NUMERIC (20)   CONSTRAINT [df_inv_serial_movement_stock_movement_id] DEFAULT ((0)) NOT NULL,
    [serial_start]      NVARCHAR (100) CONSTRAINT [df_inv_serial_movement_serial_start] DEFAULT (N'') NOT NULL,
    [serial_end]        NVARCHAR (100) CONSTRAINT [df_inv_serial_movement_serial_end] DEFAULT (N'') NOT NULL,
    [serial_unit]       NVARCHAR (20)  CONSTRAINT [df_inv_serial_movement_serial_unit] DEFAULT (N'') NOT NULL,
    [unit_factor]       NUMERIC (18)   CONSTRAINT [df_inv_serial_movement_unit_factor] DEFAULT ((0)) NOT NULL,
    [serial_qty]        NUMERIC (18)   CONSTRAINT [df_inv_serial_movement_serial_qty] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [pk_inv_serial_movement] PRIMARY KEY CLUSTERED ([row_sequence] ASC),
    CONSTRAINT [ck_inv_serial_movement_row_sequence] CHECK ([row_sequence]>(0)),
    CONSTRAINT [ck_inv_serial_movement_serial_end] CHECK (ltrim(rtrim([serial_end]))<>N''),
    CONSTRAINT [ck_inv_serial_movement_serial_qty] CHECK ([serial_qty]>(0)),
    CONSTRAINT [ck_inv_serial_movement_serial_start] CHECK (ltrim(rtrim([serial_start]))<>N''),
    CONSTRAINT [ck_inv_serial_movement_serial_unit] CHECK (ltrim(rtrim([serial_unit]))<>N''),
    CONSTRAINT [ck_inv_serial_movement_stock_movement_id] CHECK ([stock_movement_id]>(0)),
    CONSTRAINT [ck_inv_serial_movement_unit_factor] CHECK ([unit_factor]>(0))
);


GO
CREATE NONCLUSTERED INDEX [idx_inv_serial_movement_stock_movement_id]
    ON [dbo].[inv_serial_movement]([stock_movement_id] ASC);

