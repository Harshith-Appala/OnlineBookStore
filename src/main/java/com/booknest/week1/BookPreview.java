package com.booknest.week1;

import java.math.BigDecimal;

public class BookPreview {
    private final long id;
    private final String title;
    private final String author;
    private final String genre;
    private final BigDecimal price;

    public BookPreview(long id, String title, String author, String genre, BigDecimal price) {
        this.id = id;
        this.title = title;
        this.author = author;
        this.genre = genre;
        this.price = price;
    }

    public long getId() { return id; }
    public String getTitle() { return title; }
    public String getAuthor() { return author; }
    public String getGenre() { return genre; }
    public String getGenreClass() { return genre.toLowerCase().replaceAll("[^a-z0-9]+", "-"); }
    public BigDecimal getPrice() { return price; }
}
