create trigger sumAll
   on [dbo].[buy]
   after insert
   as 
begin
declare @m int
select @m=[envelopeId] from inserted
declare @v int
select @v=[volunteersId] from inserted
declare @l int
select @l=[leaderId] from [volunteers] where [dbo].[volunteers].[volunteersId] = @v
declare @h int
select @h=[headId] from [dbo].[leader] where [leader].[leaderId]=@l
declare @p int
select @p=[point] from [dbo].[envelope]join inserted
on [dbo].[envelope].[envelopeId]=@m
declare @c int
select @c=[price] from [dbo].[envelope]join inserted
on [dbo].[envelope].[envelopeId]=@m
--נאמנת
update [dbo].[volunteers]
set [amount]=[amount]+@p
where [volunteersId]=@v
--ראש צוות
update [leader]
set [amount]=[amount]+@p*0.2
where [leaderId]=@l
--קודקודית
update [head]
set sum=sum+@c
where [headerId]=@h
end
