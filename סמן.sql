--סמן שמכניס לכל ראש צוות את הקודקודית המתאימה לה לפי האיזור 
DECLARE @areaid1 smallint
DECLARE crs1  CURSOR
FOR SELECT areaid from Leaders
Open crs1
Fetch next from crs1 Into @areaid1
While @@fetch_status=0
Begin
exec setHead @areaid1
Fetch next from crs1 into @areaid1
End
Close crs1
Deallocate crs1
