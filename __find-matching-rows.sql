/*
[DLU]
    20-Nov-2026
[NOTES]
    Finds matching data in different tables of the same database.
*/


SELECT

    [columnName] AS MatchingRows

FROM [tableA]

INTERSECT

SELECT

    [columnName] AS MatchingRows

FROM [tableB];


/*
OR
*/


SELECT

    DISTINCT

        tableA.columnName AS MatchingRows

FROM [tableA]

INNER JOIN [tableB] ON tableA.columnName = tableB.columnName;


/*
To get info for specific media files, enter the file name below

DO NOT put OR after the last file name
*/

-- WHERE (
--     ZFILENAME LIKE 'IMG 9007.JPG' OR
--     ZFILENAME LIKE 'IMG 9014.GIF' OR
--     ZFILENAME LIKE 'IMG 9037.JPG' OR
--     ZFILENAME LIKE 'IMG 9049.PNG' OR
--     ZFILENAME LIKE 'IMG 9058.JPG' OR
--     ZFILENAME LIKE 'IMG 9064.JPG' OR
--     ZFILENAME LIKE 'IMG 9092.JPG' OR
--     ZFILENAME LIKE 'IMG 9095.JPG' OR
--     ZFILENAME LIKE 'IMG 9123.PNG' OR
--     ZFILENAME LIKE 'IMG 9253.JPG'
--    )

/*
Use 'DESC' for decending order (most recent date on top)
Use 'ASC' for acending order (most recent date on bottom)
*/