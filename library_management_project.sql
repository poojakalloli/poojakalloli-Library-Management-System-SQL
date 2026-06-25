USE library_management;

-- Table: tbl_publisher
CREATE TABLE tbl_publisher (
    publisher_PublisherName VARCHAR(255) PRIMARY KEY,
    publisher_PublisherAddress TEXT,
    publisher_PublisherPhone VARCHAR(15)
);

-- Table: tbl_book
CREATE TABLE tbl_book (
    book_BookID INT PRIMARY KEY,
    book_Title VARCHAR(255),
    book_PublisherName VARCHAR(255),
    FOREIGN KEY (book_PublisherName)
        REFERENCES tbl_publisher(publisher_PublisherName)
);

-- Table: tbl_book_authors
CREATE TABLE tbl_book_authors (
    book_authors_AuthorID INT PRIMARY KEY AUTO_INCREMENT,
    book_authors_BookID INT,
    book_authors_AuthorName VARCHAR(255),
    FOREIGN KEY (book_authors_BookID)
        REFERENCES tbl_book(book_BookID)
);

-- Table: tbl_library_branch
CREATE TABLE tbl_library_branch (
    library_branch_BranchID INT PRIMARY KEY AUTO_INCREMENT,
    library_branch_BranchName VARCHAR(255),
    library_branch_BranchAddress TEXT
);

-- Table: tbl_book_copies
CREATE TABLE tbl_book_copies (
    book_copies_CopiesID INT PRIMARY KEY AUTO_INCREMENT,
    book_copies_BookID INT,
    book_copies_BranchID INT,
    book_copies_No_Of_Copies INT,
    FOREIGN KEY (book_copies_BookID)
        REFERENCES tbl_book(book_BookID),
    FOREIGN KEY (book_copies_BranchID)
        REFERENCES tbl_library_branch(library_branch_BranchID)
);

-- Table: tbl_borrower
CREATE TABLE tbl_borrower (
    borrower_CardNo INT PRIMARY KEY,
    borrower_BorrowerName VARCHAR(255),
    borrower_BorrowerAddress TEXT,
    borrower_BorrowerPhone VARCHAR(15)
);

-- Table: tbl_book_loans
CREATE TABLE tbl_book_loans (
    book_loans_LoansID INT PRIMARY KEY AUTO_INCREMENT,
    book_loans_BookID INT,
    book_loans_BranchID INT,
    book_loans_CardNo INT,
    book_loans_DateOut DATE,
    book_loans_DueDate DATE,
    FOREIGN KEY (book_loans_BookID)
        REFERENCES tbl_book(book_BookID),
    FOREIGN KEY (book_loans_BranchID)
        REFERENCES tbl_library_branch(library_branch_BranchID),
    FOREIGN KEY (book_loans_CardNo)
        REFERENCES tbl_borrower(borrower_CardNo)
);
INSERT INTO tbl_publisher VALUES
('DAW Books','375 Hudson Street, New York, NY 10014','212-366-2000'),
('Viking','375 Hudson Street, New York, NY 10014','212-366-2000'),
('Signet Books','375 Hudson Street, New York, NY 10014','212-366-2000'),
('Chilton Books','Not Available','Not Available'),
('George Allen & Unwin','83 Alexander Ln, Crows Nest NSW 2065, Australia','-8466');

INSERT INTO tbl_book VALUES
(1,'The Name of the Wind','DAW Books'),
(2,'It','Viking'),
(3,'The Green Mile','Signet Books'),
(4,'Dune','Chilton Books'),
(5,'The Hobbit','George Allen & Unwin');

INSERT INTO tbl_book_authors
(book_authors_BookID, book_authors_AuthorName)
VALUES
(1,'Patrick Rothfuss'),
(2,'Stephen King'),
(3,'Stephen King'),
(4,'Frank Herbert'),
(5,'J.R.R. Tolkien');

INSERT INTO tbl_borrower VALUES
(100,'Joe Smith','1321 4th Street, New York, NY 10014','212-312-1234'),
(101,'Jane Smith','1321 4th Street, New York, NY 10014','212-931-4124'),
(102,'Tom Li','981 Main Street, Ann Arbor, MI 48104','734-902-7455'),
(103,'Angela Thompson','2212 Green Avenue, Ann Arbor, MI 48104','313-591-2122');

INSERT INTO tbl_library_branch VALUES
(1,'Sharpstown','32 Corner Road, New York, NY'),
(2,'Central','491 3rd Street, New York, NY'),
(3,'Saline','40 State Street, Saline, MI'),
(4,'Ann Arbor','101 South University, Ann Arbor, MI');

INSERT INTO tbl_book_copies
(book_copies_BookID,book_copies_BranchID,book_copies_No_Of_Copies)
VALUES
(1,1,5),
(1,2,3),
(2,1,2),
(2,2,4),
(3,3,6),
(4,4,7),
(5,2,5);

INSERT INTO tbl_book_loans
(book_loans_BookID,book_loans_BranchID,book_loans_CardNo ,book_loans_DateOut ,book_loans_DueDate)
VALUES
(1,1,100,'2026-06-01','2026-06-15'),
(2,1,101,'2026-06-02','2026-06-16'),
(3,3,102,'2026-06-03','2026-06-17'),
(4,4,103,'2026-06-04','2026-06-18'),
(5,2,100,'2026-06-05','2026-06-19');
USE library_mangment;
show tables;
SELECT * FROM tbl_publisher;
SELECT * FROM tbl_book;
SELECT * FROM tbl_book_authors;
SELECT * FROM tbl_library_branch;
SELECT * FROM tbl_book_copies;
SELECT * FROM tbl_borrower;
SELECT * FROM tbl_book_loans;

# 1. How many copies of "The Lost Tribe" are owned by the "Sharpstown" branch?
SELECT bc.book_copies_No_Of_Copies
FROM tbl_book_copies bc
JOIN tbl_book b
ON bc.book_copies_BookID = b.book_BookID
JOIN tbl_library_branch lb
ON bc.book_copies_BranchID = lb.library_branch_BranchID
WHERE b.book_Title = 'The Lost Tribe'
AND lb.library_branch_BranchName = 'Sharpstown';
# 2. How many copies of "The Lost Tribe" are owned by each library branch?
SELECT lb.library_branch_BranchName,
       bc.book_copies_No_Of_Copies
FROM tbl_book_copies bc
JOIN tbl_book b
ON bc.book_copies_BookID = b.book_BookID
JOIN tbl_library_branch lb
ON bc.book_copies_BranchID = lb.library_branch_BranchID
WHERE b.book_Title = 'The Lost Tribe';
# 3. Retrieve the names of all borrowers who do not have any books checked out.
SELECT borrower_BorrowerName
FROM tbl_borrower br
LEFT JOIN tbl_book_loans bl
ON br.borrower_CardNo = bl.book_loans_CardNo
WHERE bl.book_loans_CardNo IS NULL;
# 4. For each book loaned from "Sharpstown" branch and due on 2018-02-03
SELECT b.book_Title,
       br.borrower_BorrowerName,
       br.borrower_BorrowerAddress
FROM tbl_book_loans bl
JOIN tbl_book b
ON bl.book_loans_BookID = b.book_BookID
JOIN tbl_borrower br
ON bl.book_loans_CardNo = br.borrower_CardNo
JOIN tbl_library_branch lb
ON bl.book_loans_BranchID = lb.library_branch_BranchID
WHERE bl.book_loans_DueDate = '2026-06-15';
#5. For each library branch, retrieve the branch name and total number of books loaned out.
SELECT lb.library_branch_BranchName,
       COUNT(*) AS Total_Books_Loaned
FROM tbl_book_loans bl
JOIN tbl_library_branch lb
ON bl.book_loans_BranchID = lb.library_branch_BranchID
GROUP BY lb.library_branch_BranchName;
#6. Retrieve borrowers with more than five books checked out.
SELECT br.borrower_BorrowerName,
       br.borrower_BorrowerAddress,
       COUNT(*) AS Books_Checked_Out
FROM tbl_borrower br
JOIN tbl_book_loans bl
ON br.borrower_CardNo = bl.book_loans_CardNo
GROUP BY br.borrower_CardNo,
         br.borrower_BorrowerName,
         br.borrower_BorrowerAddress
HAVING COUNT(*) > 5;
#7. For each book authored by Stephen King, retrieve the title and number of copies owned by the "Central" branch.
SELECT b.book_Title,
       bc.book_copies_No_Of_Copies
FROM tbl_book b
JOIN tbl_book_authors ba
ON b.book_BookID = ba.book_authors_BookID
JOIN tbl_book_copies bc
ON b.book_BookID = bc.book_copies_BookID
JOIN tbl_library_branch lb
ON bc.book_copies_BranchID = lb.library_branch_BranchID
WHERE ba.book_authors_AuthorName = 'Stephen King'
AND lb.library_branch_BranchName = 'Central';


