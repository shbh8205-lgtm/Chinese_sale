---------------------------הגרלה--------------------------
--שולחים לפונקציה את מספר הנרשמים לפרס והיא מחזירה מספר זוכה
--scalar function
create function [dbo].randPrise(@n smallint) returns smallint as
Begin
declare @x float
select  @x=myrand from RandView
return (@x)*(@n)+1
end
GO
--select dbo.randPrise(2)

--פונקציה של ההגרלה מספר זוכה לכל כרטיס
--table function
alter function dbo.raffale() returns table as
return
select dbo.randPrise(numCardsPerTicket) randNum,* from
(select count(*)as numCardsPerTicket,[cardid] from [dbo].[BuyDetails] group by [cardid])q1
--select * from dbo.raffale()

--ויו של רק פרטי זכיה
alter view winners as
select R,buyid ,q1.cardid,randnum,[desc],numCardsPerTicket from
(select ROW_NUMBER() over(partition by [cardid] order by [BuyDetails].[id]) R,[buyid],[cardid],[desc] from [dbo].[BuyDetails]join cards
on Cards.id=BuyDetails.cardid)q1 
right join
(select * from dbo.raffale())q2
on
q1.R=q2.randNum
and
q1.cardid=q2.[cardid]
go
select * from winners

--ויו של רק פרטי קונה
--כל ההגרלות של מי שזכתה
go
alter view winnerDetails as--29,30,39----בדרך כלל כולם זוכנם ולכן הוא מראה שלושים ותשע
--אבל אם לא הוא מראה לפי כמות הזוכים
--ובעצם אנחנו רוצות שהוא יראה לפי פרס
--כל פרס מי זכה בו
select donors.*,buys.id as buyid from [dbo].[Donors]  join Buys
on buys.donorid=[Donors].id--39
--where [Donors].id in
(select [donorId] from winners join [dbo].[Buys]
on buys.id=winners.buyid)--16
go
select * from winnerDetails
-----חיבור בין פרטי זוכה לפרטי זכיה
alter function finalRaffle() returns table as return
select winnerDetails.*,[desc],
cardid from winnerDetails join winners
on winners.buyid=winnerDetails.buyid

select * from finalRaffle()
