-- -----------------------------
-- Indexes for Dim Tables
-- -----------------------------

-- Dim_Date
CREATE UNIQUE INDEX idx_dim_date_datekey ON dim_date(DateKey);
CREATE INDEX idx_dim_date_date ON dim_date(Date);

-- Dim_Item
CREATE UNIQUE INDEX idx_dim_item_itemkey ON dim_item(ItemKey);
CREATE INDEX idx_dim_item_itemid ON dim_item(ItemID);

-- Dim_Room
CREATE UNIQUE INDEX idx_dim_room_roomkey ON dim_room(RoomKey);
CREATE INDEX idx_dim_room_roomnumber ON dim_room(RoomNumber);

-- Dim_Student
CREATE UNIQUE INDEX idx_dim_student_studentkey ON dim_student(StudentKey);
CREATE INDEX idx_dim_student_studentid ON dim_student(StudentID);

-- -----------------------------
-- Indexes for Fact Table
-- -----------------------------

-- Fact Table Primary Key
CREATE UNIQUE INDEX idx_fact_libraryusage_factid ON fact_libraryusage(FactID);

-- Foreign Key Indexes (for star schema joins)
CREATE INDEX idx_fact_datekey ON fact_libraryusage(DateKey);
CREATE INDEX idx_fact_studentkey ON fact_libraryusage(StudentKey);
CREATE INDEX idx_fact_itemkey ON fact_libraryusage(ItemKey);
CREATE INDEX idx_fact_roomkey ON fact_libraryusage(RoomKey);

-- Optional: Composite Index for common queries
CREATE INDEX idx_fact_date_student ON fact_libraryusage(DateKey, StudentKey);
CREATE INDEX idx_fact_item_room ON fact_libraryusage(ItemKey, RoomKey);
