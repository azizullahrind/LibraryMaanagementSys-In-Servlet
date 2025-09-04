package com.user;

public class Book {
    private int bookId;
    private String bookName;
    private String bookAuthor;
    private int bookQuantity;
    private String bookPdf;
    private String shelfNumber;

    public Book(int bookId, String bookName, String bookAuthor, int bookQuantity, String bookPdf, String shelfNumber) {
        this.bookId = bookId;
        this.bookName = bookName;
        this.bookAuthor = bookAuthor;
        this.bookQuantity = bookQuantity;
        this.bookPdf = bookPdf;
        this.shelfNumber = shelfNumber;
    }

    public int getBookId() { return bookId; }
    public String getBookName() { return bookName; }
    public String getBookAuthor() { return bookAuthor; }
    public int getBookQuantity() { return bookQuantity; }
    public String getBookPdf() { return bookPdf; }
    public String getShelfNumber() { return shelfNumber; }
}
