alter procedure setHead(@areaid smallint)
as
begin
update [dbo].[Leaders] set [headId] = (select [dbo].[Heads].[id] from [dbo].[Heads] join [dbo].[Leaders]
on [dbo].[Leaders].[areaId]=[dbo].Heads.[areaId]
where [dbo].[Leaders].[areaId]=@areaid)
where [dbo].[Leaders].[areaId]=@areaid
end