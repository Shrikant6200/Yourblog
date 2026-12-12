-- Create Users Table
CREATE TABLE [dbo].[users] (
    [uid] INT IDENTITY (1, 1) PRIMARY KEY,
    [fname] VARCHAR (50),
    [email] VARCHAR (50) NOT NULL UNIQUE,
    [pwd] VARCHAR (50) NOT NULL,
    [profile] TEXT
);

-- Create Blogs Table
CREATE TABLE [dbo].[blogs] (
    [bid] INT IDENTITY (1, 1) PRIMARY KEY,
    [uid] INT REFERENCES [users]([uid]),
    [title] VARCHAR (200),
    [content] TEXT,
    [postedon] DATETIME DEFAULT GETDATE()
);