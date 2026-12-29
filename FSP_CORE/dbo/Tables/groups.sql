CREATE TABLE [dbo].[groups] (
    [created_by]          NVARCHAR (50)  CONSTRAINT [df_groups_created_by] DEFAULT ('SYSTEM') NOT NULL,
    [created_at]          DATETIME       CONSTRAINT [df_groups_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]          NVARCHAR (50)  CONSTRAINT [df_groups_updated_by] DEFAULT ('SYSTEM') NOT NULL,
    [updated_at]          DATETIME       CONSTRAINT [df_groups_updated_at] DEFAULT (getdate()) NOT NULL,
    [group_number]        NUMERIC (20)   NOT NULL,
    [group_name]          NVARCHAR (100) CONSTRAINT [df_groups_group_name] DEFAULT ('') NOT NULL,
    [group_department_id] NVARCHAR (50)  CONSTRAINT [df_groups_group_department_id] DEFAULT ('') NOT NULL,
    CONSTRAINT [pk_groups] PRIMARY KEY CLUSTERED ([group_number] ASC)
);

