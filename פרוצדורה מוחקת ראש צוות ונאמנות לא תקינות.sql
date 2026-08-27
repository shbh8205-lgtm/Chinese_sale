--פרוצדורה
--מוחק ראש צוות ונאמנות כאשר אין לראש הצוות מספיק נאמנות

--ויו של ראשי צוות תקינות
alter view PLeader as
select [leaderId]from(
select countV,[leaderId],[firstName],[lastName] from(
select [leaderId],count(*)as countV from [dbo].[volunteers]
group by [leaderId])q
join [dbo].[leaders] on q.leaderId=[dbo].[leaders].id 
where countV > (select [countVolunteers] from [dbo].[Rules])
)qq
go

--פרוצדורה שמוחקת כנל
alter PROCEDURE ProperLeader
AS
begin
delete [dbo].[leaders] where id not in
(select [leaderId] from PLeader)
delete [dbo].[volunteers] where leaderId not in
(select [leaderId] from PLeader)
end
exec  ProperLeader


