CREATE TABLE [dbo].[group_functions] (
    [group_number] NUMERIC (20) NOT NULL,
    [function_id]  NUMERIC (20) NOT NULL,
    CONSTRAINT [pk_group_functions] PRIMARY KEY CLUSTERED ([group_number] ASC, [function_id] ASC)
);


GO
CREATE NONCLUSTERED INDEX [ix_group_functions_function_id]
    ON [dbo].[group_functions]([function_id] ASC);

