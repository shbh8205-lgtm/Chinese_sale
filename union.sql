--union
--רוצים לתת פרס עידוד לכל הנאמנות, ראשות צוות, וקודקודיות
select [firstName],[lastName],
case [lastName]
when null then ''
else 'נאמנת'
end 'רמה'
from[dbo].[Volunteers]
union
select [firstName],[lastName],
case [lastName]
when null then ''
else 'ראש צוות'
end 'רמה'
from [dbo].[Leaders]
union
select [firstName],[lastName],
case [lastName]
when null then ''
else 'קודקודית'
end 'רמה'
from[dbo].[Heads]