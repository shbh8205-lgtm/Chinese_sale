--create database Chinese_sale
USE [Chinese_sale]
GO
/****** Object:  UserDefinedFunction [dbo].[invited]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
--מוזמנות להופעה!!!!!--
create function [dbo].[invited]() 
returns @invited table(id smallint,[firstName] varchar(20),[lastName] varchar(20),[leaderId] smallint)
as
begin
insert into @invited
select [id],[firstName],[lastName],[leaderId]
from [dbo].[volunteers] join [dbo].[rules]
on amount>=[minPointsForAppearance]
return
end
GO
/****** Object:  UserDefinedFunction [dbo].[winner]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create function [dbo].[winner]() returns @win table(id smallint,firstname varchar(20),lastName varchar(20))
as
begin
declare @winner smallint,@Donor int
select @Donor= max(id) from[dbo].[Donors]
declare @x smallint
select  @x=myrand from RandView
set @winner= CONVERT (int,(@x * @donor))
insert into @win
select [id],[firstName],[lastName]from [dbo].[Donors]
where id=@winner
return
end
GO
/****** Object:  View [dbo].[RandView]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create view [dbo].[RandView] as select rand() myrand
GO
/****** Object:  Table [dbo].[area]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[area](
	[id] [smallint] IDENTITY(1,1) NOT NULL,
	[name] [varchar](20) NULL,
 CONSTRAINT [PK__area__52936C577A21935E] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[buy]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[buy](
	[id] [smallint] IDENTITY(1,1) NOT NULL,
	[donorId] [smallint] NULL,-------------------
	[envelopeId] [smallint] NULL,-------------------
	[buyType] [varchar](20) NULL,
	[volunteerId] [smallint]  NULL,--------------
	[buyDate] [date] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[buyDetails]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[buyDetails](
	[id] [smallint] IDENTITY(1,1) NOT NULL,
	[buyId] [smallint] NULL,
	[catdId] [smallint] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[cards]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[cards](
	[id] [smallint] IDENTITY(1,1) NOT NULL,
	[img] [image] NULL,
	[desc] [varchar](20) NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Donors]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Donors](
	[id] [smallint] IDENTITY(1,1) NOT NULL,
	[firstName] [varchar](20) NULL,
	[lastName] [varchar](20) NULL,
	[phone] [varchar](20) NULL,
	[address] [varchar](20) NULL,
	[email] [varchar](20) NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[envelope]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[envelope](
	[id] [smallint] IDENTITY(1,1) NOT NULL,
	[desc] [varchar](20) NULL,
	[price] [smallint] NULL,
	[point] [smallint] NULL,
	[tickets] [smallint] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[head]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[head](
	[id] [smallint] IDENTITY(1,1) NOT NULL,
	[firstName] [varchar](20) NULL,
	[lastName] [varchar](20) NULL,
	[phone] [varchar](20) NULL,
	[address] [varchar](20) NULL,
	[areaId] [smallint] NULL,
	[tz] [smallint] NULL,
	[sum] [smallint] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[leader]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[leader](
	[id] [smallint] IDENTITY(1,1) NOT NULL,
	[firstName] [varchar](20) NULL,
	[lastName] [varchar](20) NULL,
	[phone] [varchar](20) NULL,
	[address] [varchar](20) NULL,
	[headId] [smallint] NULL,
	[amount] [smallint] NULL,
	[tz] [smallint] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[rules]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[rules](
	[smallPackagPoints] [smallint] NULL,
	[basicPackagePoints] [smallint] NULL,
	[luxuryPackagePoints] [smallint] NULL,
	[dreamPackagePoints] [smallint] NULL,
	[countVolunteers] [smallint] NULL,
	[countLeaders] [smallint] NULL,
	[minPointsForAppearance] [smallint] NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[volunteers]    Script Date: 20/03/2025 14:56:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[volunteers](
	[id] [smallint] IDENTITY(1,1) NOT NULL,
	[firstName] [varchar](20) NULL,
	[lastName] [varchar](20) NULL,
	[phone] [varchar](20) NULL,
	[address] [varchar](20) NULL,
	[leaderId] [smallint] NULL,
	[amount] [smallint] NOT NULL,
 CONSTRAINT [PK__voluntee__B51A3169E342F90E] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[area] ON 
GO
INSERT [dbo].[area] ([id], [name]) VALUES (1, N'ירושלים')
GO
INSERT [dbo].[area] ([id], [name]) VALUES (2, N'בני-ברק')
GO
INSERT [dbo].[area] ([id], [name]) VALUES (3, N'אלעד')
GO
INSERT [dbo].[area] ([id], [name]) VALUES (4, N'בית-שמש')
GO
INSERT [dbo].[area] ([id], [name]) VALUES (5, N'ביתר')
GO
INSERT [dbo].[area] ([id], [name]) VALUES (6, N'צפת')
GO
INSERT [dbo].[area] ([id], [name]) VALUES (7, N'לוד')
GO
INSERT [dbo].[area] ([id], [name]) VALUES (8, N'קריית-ספר')
GO
INSERT [dbo].[area] ([id], [name]) VALUES (9, N'באר-שבע')
GO
INSERT [dbo].[area] ([id], [name]) VALUES (10, N'עוטף-עזה')
GO
INSERT [dbo].[area] ([id], [name]) VALUES (11, N'שדרות')
GO
INSERT [dbo].[area] ([id], [name]) VALUES (12, N'אופקים')
GO
SET IDENTITY_INSERT [dbo].[area] OFF
GO
SET IDENTITY_INSERT [dbo].[buy] ON 
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (10, 1, 6, N'''lll''', 1, CAST(N'2020-12-12' AS Date))
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (14, NULL, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (15, NULL, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (16, NULL, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (17, NULL, NULL, NULL, NULL, NULL)
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (18, 1, 5, NULL, 1, CAST(N'2222-01-01' AS Date))
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (19, 1, 5, NULL, 1, NULL)
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (29, 1, 1, NULL, 1, CAST(N'2020-04-01' AS Date))
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (30, 5, 5, N'null', NULL, CAST(N'2000-02-02' AS Date))
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (31, 1, 1, NULL, 1, CAST(N'2020-04-01' AS Date))
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (32, 6, 6, N'''נאמנת''', 14, CAST(N'2025-03-17' AS Date))
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (33, 6, 6, N'''נאמנת''', 14, CAST(N'2025-03-17' AS Date))
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (34, 2, 5, NULL, 10, CAST(N'2025-03-17' AS Date))
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (35, 2, 6, NULL, 2, CAST(N'2025-03-03' AS Date))
GO
INSERT [dbo].[buy] ([id], [donorId], [envelopeId], [buyType], [volunteerId], [buyDate]) VALUES (36, 6, 6, NULL, 2, CAST(N'2025-03-03' AS Date))
GO
SET IDENTITY_INSERT [dbo].[buy] OFF
GO
SET IDENTITY_INSERT [dbo].[cards] ON 
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (1, NULL, N'כספת מלאה')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (2, NULL, N'רכב')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (3, NULL, N'משכנתא לשנה')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (4, NULL, N'ספר תורה')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (5, NULL, N'12000 -באושר עד')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (6, NULL, N'25000-לחשבון בנק')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (7, NULL, N'מטבח')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (9, NULL, N'18000-בהצורפים')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (10, NULL, N'חופשה בארופה')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (11, NULL, N'טיסה לארהב')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (12, NULL, N'מכונת קפה')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (13, NULL, N'פרס הפתעה')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (14, NULL, N'חדר שינה')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (15, NULL, N'וילונות')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (16, NULL, N'מיזוג לבית')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (17, NULL, N'דלק לשנה')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (18, NULL, N'נינגה במטבח')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (19, NULL, N'בר מים')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (20, NULL, N'מקרר')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (21, NULL, N'מחשב')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (22, NULL, N'מצלמה')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (23, NULL, N'רחפן')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (24, NULL, N'שופינג לגבר')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (25, NULL, N'שס')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (26, NULL, N'כלי עבודה')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (27, NULL, N'שופינג לאישה')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (28, NULL, N'פאה')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (29, NULL, N'טבעת יהלום')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (30, NULL, N'חדר ילדים')
GO
INSERT [dbo].[cards] ([id], [img], [desc]) VALUES (31, NULL, N'עגלת בוגבו')
GO
SET IDENTITY_INSERT [dbo].[cards] OFF
GO
SET IDENTITY_INSERT [dbo].[Donors] ON 
GO
INSERT [dbo].[Donors] ([id], [firstName], [lastName], [phone], [address], [email]) VALUES (1, N'ישראל', N'ישראלי', N'0556777777', NULL, NULL)
GO
INSERT [dbo].[Donors] ([id], [firstName], [lastName], [phone], [address], [email]) VALUES (2, N'ישראל', N'ישראלי', N'022222222', NULL, NULL)
GO
INSERT [dbo].[Donors] ([id], [firstName], [lastName], [phone], [address], [email]) VALUES (3, NULL, NULL, NULL, N'1', NULL)
GO
INSERT [dbo].[Donors] ([id], [firstName], [lastName], [phone], [address], [email]) VALUES (4, NULL, NULL, NULL, N'1', NULL)
GO
INSERT [dbo].[Donors] ([id], [firstName], [lastName], [phone], [address], [email]) VALUES (5, NULL, NULL, NULL, N'1', NULL)
GO
INSERT [dbo].[Donors] ([id], [firstName], [lastName], [phone], [address], [email]) VALUES (6, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', N'israel@gmail.com')
GO
SET IDENTITY_INSERT [dbo].[Donors] OFF
GO
SET IDENTITY_INSERT [dbo].[envelope] ON 
GO
INSERT [dbo].[envelope] ([id], [desc], [price], [point], [tickets]) VALUES (1, N'בודד', 50, 7, 1)
GO
INSERT [dbo].[envelope] ([id], [desc], [price], [point], [tickets]) VALUES (2, N'כספת מלאה', 60, 7, 1)
GO
INSERT [dbo].[envelope] ([id], [desc], [price], [point], [tickets]) VALUES (3, N'בסיסית', 225, 30, 10)
GO
INSERT [dbo].[envelope] ([id], [desc], [price], [point], [tickets]) VALUES (4, N'כדאית', 460, 60, 30)
GO
INSERT [dbo].[envelope] ([id], [desc], [price], [point], [tickets]) VALUES (5, N'יוקרתית', 1248, 190, 100)
GO
INSERT [dbo].[envelope] ([id], [desc], [price], [point], [tickets]) VALUES (6, N'חלומית', 2400, 400, 300)
GO
INSERT [dbo].[envelope] ([id], [desc], [price], [point], [tickets]) VALUES (7, N'קטנה', 114, 15, 3)
GO
SET IDENTITY_INSERT [dbo].[envelope] OFF
GO
SET IDENTITY_INSERT [dbo].[head] ON 
GO
INSERT [dbo].[head] ([id], [firstName], [lastName], [phone], [address], [areaId], [tz], [sum]) VALUES (1, N'ישראל', N'ישראלי', N'0556777777', N'ישראל', 1, 32, 100)
GO
INSERT [dbo].[head] ([id], [firstName], [lastName], [phone], [address], [areaId], [tz], [sum]) VALUES (2, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', 2, NULL, 4800)
GO
INSERT [dbo].[head] ([id], [firstName], [lastName], [phone], [address], [areaId], [tz], [sum]) VALUES (3, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', 7, NULL, 0)
GO
INSERT [dbo].[head] ([id], [firstName], [lastName], [phone], [address], [areaId], [tz], [sum]) VALUES (4, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', 3, NULL, 0)
GO
INSERT [dbo].[head] ([id], [firstName], [lastName], [phone], [address], [areaId], [tz], [sum]) VALUES (5, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', 4, NULL, 0)
GO
INSERT [dbo].[head] ([id], [firstName], [lastName], [phone], [address], [areaId], [tz], [sum]) VALUES (6, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', 5, NULL, 0)
GO
INSERT [dbo].[head] ([id], [firstName], [lastName], [phone], [address], [areaId], [tz], [sum]) VALUES (7, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', 6, NULL, 0)
GO
INSERT [dbo].[head] ([id], [firstName], [lastName], [phone], [address], [areaId], [tz], [sum]) VALUES (8, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', 1, NULL, 0)
GO
SET IDENTITY_INSERT [dbo].[head] OFF
GO
SET IDENTITY_INSERT [dbo].[leader] ON 
GO
INSERT [dbo].[leader] ([id], [firstName], [lastName], [phone], [address], [headId], [amount], [tz]) VALUES (1, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', 1, 14, NULL)
GO
INSERT [dbo].[leader] ([id], [firstName], [lastName], [phone], [address], [headId], [amount], [tz]) VALUES (2, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', 2, 160, NULL)
GO
INSERT [dbo].[leader] ([id], [firstName], [lastName], [phone], [address], [headId], [amount], [tz]) VALUES (3, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', NULL, 0, 11)
GO
INSERT [dbo].[leader] ([id], [firstName], [lastName], [phone], [address], [headId], [amount], [tz]) VALUES (4, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', NULL, 0, NULL)
GO
INSERT [dbo].[leader] ([id], [firstName], [lastName], [phone], [address], [headId], [amount], [tz]) VALUES (5, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', NULL, 0, NULL)
GO
INSERT [dbo].[leader] ([id], [firstName], [lastName], [phone], [address], [headId], [amount], [tz]) VALUES (6, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', NULL, 0, NULL)
GO
INSERT [dbo].[leader] ([id], [firstName], [lastName], [phone], [address], [headId], [amount], [tz]) VALUES (7, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', NULL, 0, NULL)
GO
INSERT [dbo].[leader] ([id], [firstName], [lastName], [phone], [address], [headId], [amount], [tz]) VALUES (8, N'ישראל', N'ישראלי', N'0522222222', N'ישראל', NULL, 0, NULL)
GO
SET IDENTITY_INSERT [dbo].[leader] OFF
GO
INSERT [dbo].[rules] ([smallPackagPoints], [basicPackagePoints], [luxuryPackagePoints], [dreamPackagePoints], [countVolunteers], [countLeaders], [minPointsForAppearance]) VALUES (NULL, NULL, NULL, 2248, 15, NULL, 10)
GO
SET IDENTITY_INSERT [dbo].[volunteers] ON 
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (1, N'שרה', N'כהן', N'0522222222', N'ישראל', 1, 14)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (2, N'שרה', N'כהן', N'0522222222', N'ישראל', 2, 800)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (3, N'שרה', N'כהן', N'0522222222', N'ישראל', 3, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (4, N'שרה', N'כהן', N'0522222222', N'ישראל', 1, 60)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (5, N'שרה', N'כהן', N'0522222222', N'ישראל', 1, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (6, N'שרה', N'כהן', N'0522222222', N'ישראל', 1, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (7, N'שרה', N'כהן', N'0522222222', N'ישראל', NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (8, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (9, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (10, N'שרה', N'כהן', N'0522222222', NULL, 1, 190)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (11, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (12, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (13, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (14, N'שרה', N'כהן', N'0522222222', NULL, 1, 400)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (15, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (16, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (17, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (18, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (19, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (20, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (21, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (22, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
INSERT [dbo].[volunteers] ([id], [firstName], [lastName], [phone], [address], [leaderId], [amount]) VALUES (23, N'שרה', N'כהן', N'0522222222', NULL, NULL, 0)
GO
SET IDENTITY_INSERT [dbo].[volunteers] OFF
GO
ALTER TABLE [dbo].[volunteers] ADD  CONSTRAINT [DF_volunteers_amount]  DEFAULT ((0)) FOR [amount]
GO
ALTER TABLE [dbo].[buy]  WITH CHECK ADD FOREIGN KEY([donorId])
REFERENCES [dbo].[Donors] ([id])
GO
ALTER TABLE [dbo].[buy]  WITH CHECK ADD  CONSTRAINT [FK__buy__volunteerId__70DDC3D8] FOREIGN KEY([volunteerId])
REFERENCES [dbo].[volunteers] ([id])
GO
ALTER TABLE [dbo].[buy] CHECK CONSTRAINT [FK__buy__volunteerId__70DDC3D8]
GO
ALTER TABLE [dbo].[buy]  WITH CHECK ADD  CONSTRAINT [FK_buy_envelope] FOREIGN KEY([envelopeId])
REFERENCES [dbo].[envelope] ([id])
GO
ALTER TABLE [dbo].[buy] CHECK CONSTRAINT [FK_buy_envelope]
GO
ALTER TABLE [dbo].[buyDetails]  WITH CHECK ADD  CONSTRAINT [FK_buyDetails_buy] FOREIGN KEY([buyid])
REFERENCES [dbo].[buy] ([id])
GO
ALTER TABLE [dbo].[buyDetails] CHECK CONSTRAINT [FK_buyDetails_buy]
GO
ALTER TABLE [dbo].[buyDetails]  WITH CHECK ADD  CONSTRAINT [FK_buyDetails_cards] FOREIGN KEY([catdid])
REFERENCES [dbo].[cards] ([id])
GO
ALTER TABLE [dbo].[buyDetails] CHECK CONSTRAINT [FK_buyDetails_cards]
GO
ALTER TABLE [dbo].[head]  WITH CHECK ADD  CONSTRAINT [FK_head_area] FOREIGN KEY([areaId])
REFERENCES [dbo].[area] ([id])
GO
ALTER TABLE [dbo].[head] CHECK CONSTRAINT [FK_head_area]
GO
ALTER TABLE [dbo].[leader]  WITH CHECK ADD FOREIGN KEY([headId])
REFERENCES [dbo].[head] ([id])
GO
ALTER TABLE [dbo].[volunteers]  WITH CHECK ADD  CONSTRAINT [FK_volunteers_leader] FOREIGN KEY([leaderId])
REFERENCES [dbo].[leader] ([id])
GO
ALTER TABLE [dbo].[volunteers] CHECK CONSTRAINT [FK_volunteers_leader]
GO
