CREATE TABLE [dbo].[group_user] (
    [created_by]        NVARCHAR (50)  CONSTRAINT [df_group_user_created_by] DEFAULT ('SYSTEM') NOT NULL,
    [created_at]        DATETIME       CONSTRAINT [df_group_user_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]        NVARCHAR (50)  CONSTRAINT [df_group_user_updated_by] DEFAULT ('SYSTEM') NOT NULL,
    [updated_at]        DATETIME       CONSTRAINT [df_group_user_updated_at] DEFAULT (getdate()) NOT NULL,
    [group_number]      NUMERIC (20)   NOT NULL,
    [group_user_id]     NVARCHAR (30)  NOT NULL,
    [group_user_remark] NVARCHAR (100) CONSTRAINT [df_group_user_group_user_remark] DEFAULT ('') NOT NULL,
    CONSTRAINT [pk_group_user] PRIMARY KEY CLUSTERED ([group_number] ASC, [group_user_id] ASC)
);

