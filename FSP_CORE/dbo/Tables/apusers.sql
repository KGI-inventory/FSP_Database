CREATE TABLE [dbo].[apusers] (
    [created_by]     NVARCHAR (50)  CONSTRAINT [df_apusers_created_by] DEFAULT ('SYSTEM') NOT NULL,
    [created_at]     DATETIME       CONSTRAINT [df_apusers_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]     NVARCHAR (50)  CONSTRAINT [df_apusers_updated_by] DEFAULT ('SYSTEM') NOT NULL,
    [updated_at]     DATETIME       CONSTRAINT [df_apusers_updated_at] DEFAULT (getdate()) NOT NULL,
    [user_id]        NVARCHAR (30)  NOT NULL,
    [user_name]      NVARCHAR (100) CONSTRAINT [df_apusers_user_name] DEFAULT ('') NOT NULL,
    [department_id]  NVARCHAR (50)  CONSTRAINT [df_apusers_department_id] DEFAULT ('') NOT NULL,
    [email]          NVARCHAR (50)  CONSTRAINT [df_apusers_email] DEFAULT ('') NOT NULL,
    [extension]      NVARCHAR (20)  CONSTRAINT [df_apusers_extension] DEFAULT ('') NOT NULL,
    [is_resigned]    BIT            CONSTRAINT [df_apusers_is_resigned] DEFAULT ((0)) NOT NULL,
    [is_system_user] BIT            CONSTRAINT [df_apusers_is_system_user] DEFAULT ((0)) NOT NULL,
    [remark]         NVARCHAR (100) CONSTRAINT [df_apusers_remark] DEFAULT ('') NOT NULL,
    CONSTRAINT [pk_apusers] PRIMARY KEY CLUSTERED ([user_id] ASC)
);

