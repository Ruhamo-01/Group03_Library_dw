-- 1. Total downloads and total duration per resource type
SELECT 
    i.ItemType,
    SUM(f.DownloadCount) AS TotalDownloads,
    SUM(f.Duration_Minutes) AS TotalDurationMinutes
FROM fact_libraryusage f
JOIN dim_item i ON f.ItemKey = i.ItemKey
GROUP BY i.ItemType
ORDER BY TotalDownloads DESC;

-- 2. Total books borrowed per department
SELECT 
    s.Department,
    COUNT(*) AS TotalBooksBorrowed
FROM fact_libraryusage f
JOIN dim_student s ON f.StudentKey = s.StudentKey
JOIN dim_item i ON f.ItemKey = i.ItemKey
WHERE i.ItemType = 'Book'
GROUP BY s.Department
ORDER BY TotalBooksBorrowed DESC;

-- 3. Average daily downloads for digital resources
SELECT 
    d.Date,
    AVG(f.DownloadCount) AS AvgDailyDownloads
FROM fact_libraryusage f
JOIN dim_date d ON f.DateKey = d.DateKey
JOIN dim_item i ON f.ItemKey = i.ItemKey
WHERE i.ItemType = 'Digital'
GROUP BY d.Date
ORDER BY d.Date;

-- 4. Maximum book checkout duration per student
SELECT 
    s.StudentID,
    MAX(TIMESTAMPDIFF(DAY, b.CheckoutDate, b.ReturnDate)) AS MaxBorrowDays
FROM book_transactions_stg b
JOIN dim_student s ON b.StudentID = s.StudentID
GROUP BY s.StudentID
ORDER BY MaxBorrowDays DESC;

-- 5. Daily room booking hours per room
SELECT 
    r.RoomNumber,
    d.Date,
    SUM(f.BookingDurationHours) AS TotalRoomHours
FROM fact_libraryusage f
JOIN dim_room r ON f.RoomKey = r.RoomKey
JOIN dim_date d ON f.DateKey = d.DateKey
GROUP BY r.RoomNumber, d.Date
ORDER BY r.RoomNumber, d.Date;

-- 6. Top 5 departments by digital downloads
SELECT 
    s.Department,
    SUM(f.DownloadCount) AS TotalDownloads
FROM fact_libraryusage f
JOIN dim_student s ON f.StudentKey = s.StudentKey
JOIN dim_item i ON f.ItemKey = i.ItemKey
WHERE i.ItemType = 'Digital'
GROUP BY s.Department
ORDER BY TotalDownloads DESC
LIMIT 5;

-- 7. Monthly aggregation of downloads by item type
SELECT 
    d.Year, d.Month, i.ItemType,
    SUM(f.DownloadCount) AS TotalDownloads
FROM fact_libraryusage f
JOIN dim_date d ON f.DateKey = d.DateKey
JOIN dim_item i ON f.ItemKey = i.ItemKey
GROUP BY d.Year, d.Month, i.ItemType
ORDER BY d.Year, d.Month, i.ItemType;

-- 8. Ranking students by total books borrowed
SELECT 
    s.StudentID,
    COUNT(*) AS BooksBorrowed,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS RankBooks
FROM fact_libraryusage f
JOIN dim_student s ON f.StudentKey = s.StudentKey
JOIN dim_item i ON f.ItemKey = i.ItemKey
WHERE i.ItemType = 'Book'
GROUP BY s.StudentID
ORDER BY RankBooks;

-- 9. Cross-department comparison of digital downloads (matrix style)
SELECT 
    i.ItemType,
    s.Department,
    SUM(f.DownloadCount) AS TotalDownloads
FROM fact_libraryusage f
JOIN dim_student s ON f.StudentKey = s.StudentKey
JOIN dim_item i ON f.ItemKey = i.ItemKey
WHERE i.ItemType = 'Digital'
GROUP BY i.ItemType, s.Department
ORDER BY i.ItemType, s.Department;

-- 10. Yearly trend of total downloads and room booking hours
SELECT 
    d.Year,
    SUM(f.DownloadCount) AS TotalDownloads,
    SUM(f.BookingDurationHours) AS TotalRoomHours
FROM fact_libraryusage f
JOIN dim_date d ON f.DateKey = d.DateKey
GROUP BY d.Year
ORDER BY d.Year;

-- 11. Students who borrow books and download digital resources (correlation insight)
SELECT 
    s.StudentID,
    SUM(CASE WHEN i.ItemType='Book' THEN 1 ELSE 0 END) AS TotalBooks,
    SUM(CASE WHEN i.ItemType='Digital' THEN f.DownloadCount ELSE 0 END) AS TotalDownloads
FROM fact_libraryusage f
JOIN dim_student s ON f.StudentKey = s.StudentKey
JOIN dim_item i ON f.ItemKey = i.ItemKey
GROUP BY s.StudentID
ORDER BY TotalBooks DESC;

-- 12. Peak room usage per day of week
SELECT 
    d.Weekday,
    r.RoomNumber,
    SUM(f.BookingDurationHours) AS TotalHours
FROM fact_libraryusage f
JOIN dim_room r ON f.RoomKey = r.RoomKey
JOIN dim_date d ON f.DateKey = d.DateKey
GROUP BY d.Weekday, r.RoomNumber
ORDER BY d.Weekday, TotalHours DESC;

