CREATE TABLE [dbo].[User]
(
    [Id] int IDENTITY(1, 1) NOT NULL CONSTRAINT [PK_User] PRIMARY KEY,
    [UserName] nvarchar(256) NULL,
    [NormalizedUserName] nvarchar(256) NULL,
    [Email] nvarchar(256) NULL,
    [NormalizedEmail] nvarchar(256) NULL,
    [EmailConfirmed] bit NOT NULL,
    [PasswordHash] nvarchar(max) NULL,
    [SecurityStamp] nvarchar(max) NULL,
    [ConcurrencyStamp] nvarchar(max) NULL,
    [PhoneNumber] nvarchar(256) NULL,
    [PhoneNumberConfirmed] bit NOT NULL,
    [TwoFactorEnabled] bit NOT NULL,
    [LockoutEnd] datetimeoffset(7) NULL,
    [LockoutEnabled] bit NOT NULL,
    [AccessFailedCount] int NOT NULL,
    [Title] nvarchar(64) NOT NULL,
    [FirstName] nvarchar(128) NOT NULL,
    [LastName] nvarchar(128) NOT NULL,
    [AcceptTerms] bit NOT NULL,
    [Created] datetime2(7) NOT NULL CONSTRAINT [DF_User_Created] DEFAULT (SYSUTCDATETIME()),
    [Updated] datetime2(7) NULL
);
GO

CREATE UNIQUE INDEX [UX_User_NormalizedUserName]
    ON [dbo].[User] ([NormalizedUserName])
    WHERE [NormalizedUserName] IS NOT NULL;
GO

CREATE UNIQUE INDEX [UX_User_NormalizedEmail]
    ON [dbo].[User] ([NormalizedEmail])
    WHERE [NormalizedEmail] IS NOT NULL;
