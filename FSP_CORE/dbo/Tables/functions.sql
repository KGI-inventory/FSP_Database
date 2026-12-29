CREATE TABLE [dbo].[functions] (
    [id]            NUMERIC (20)   NOT NULL,
    [parent_id]     NUMERIC (20)   CONSTRAINT [df_functions_parent_id] DEFAULT ((0)) NOT NULL,
    [function_type] NVARCHAR (20)  NOT NULL,
    [caption]       NVARCHAR (100) CONSTRAINT [df_functions_caption] DEFAULT ('') NOT NULL,
    [sort_order]    INT            CONSTRAINT [df_functions_sort_order] DEFAULT ((0)) NOT NULL,
    [enabled]       BIT            CONSTRAINT [df_functions_enabled] DEFAULT ((1)) NOT NULL,
    CONSTRAINT [pk_functions] PRIMARY KEY CLUSTERED ([id] ASC),
    CONSTRAINT [ck_functions_function_type] CHECK ([function_type]='button' OR [function_type]='action' OR [function_type]='page' OR [function_type]='menu' OR [function_type]='api')
);


GO
CREATE NONCLUSTERED INDEX [ix_functions_parent_sort]
    ON [dbo].[functions]([parent_id] ASC, [sort_order] ASC);

