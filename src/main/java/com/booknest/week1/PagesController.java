package com.booknest.week1;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.math.BigDecimal;
import java.util.List;
import java.util.Locale;
import java.util.stream.Collectors;

@Controller
public class PagesController {
    private final List<BookPreview> books = List.of(
            new BookPreview(1, "The Alchemist", "Paulo Coelho", "Fiction", new BigDecimal("399.00")),
            new BookPreview(2, "Atomic Habits", "James Clear", "Self Growth", new BigDecimal("549.00")),
            new BookPreview(3, "Wings of Fire", "A. P. J. Abdul Kalam", "Biography", new BigDecimal("325.00")),
            new BookPreview(4, "The Hobbit", "J. R. R. Tolkien", "Fantasy", new BigDecimal("475.00")),
            new BookPreview(5, "The Psychology of Money", "Morgan Housel", "Money", new BigDecimal("499.00")),
            new BookPreview(6, "Rich Dad Poor Dad", "Robert T. Kiyosaki", "Money", new BigDecimal("399.00")),
            new BookPreview(7, "The Richest Man in Babylon", "George S. Clason", "Money", new BigDecimal("249.00")),
            new BookPreview(8, "Let's Talk Money", "Monika Halan", "Money", new BigDecimal("350.00")),
            new BookPreview(9, "Clean Code", "Robert C. Martin", "Programming", new BigDecimal("699.00")),
            new BookPreview(10, "Python Crash Course", "Eric Matthes", "Programming", new BigDecimal("649.00")),
            new BookPreview(11, "The Pragmatic Programmer", "David Thomas and Andrew Hunt", "Programming", new BigDecimal("799.00")),
            new BookPreview(12, "Effective Java", "Joshua Bloch", "Programming", new BigDecimal("749.00")),
            new BookPreview(13, "One Up on Wall Street", "Peter Lynch", "Stock Market", new BigDecimal("499.00")),
            new BookPreview(14, "The Intelligent Investor", "Benjamin Graham", "Stock Market", new BigDecimal("599.00")),
            new BookPreview(15, "A Random Walk Down Wall Street", "Burton G. Malkiel", "Stock Market", new BigDecimal("549.00")),
            new BookPreview(16, "The Little Book of Common Sense Investing", "John C. Bogle", "Stock Market", new BigDecimal("425.00"))
    );

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("featuredBooks", List.of(books.get(4), books.get(8), books.get(12)));
        return "home";
    }

    @GetMapping("/catalog")
    public String catalog(@RequestParam(defaultValue = "") String q, Model model) {
        String term = q.trim().toLowerCase(Locale.ROOT);
        List<BookPreview> results = books.stream()
                .filter(book -> term.isEmpty()
                        || book.getTitle().toLowerCase(Locale.ROOT).contains(term)
                        || book.getAuthor().toLowerCase(Locale.ROOT).contains(term)
                        || book.getGenre().toLowerCase(Locale.ROOT).contains(term))
                .collect(Collectors.toList());
        model.addAttribute("books", results);
        model.addAttribute("search", q);
        return "catalog";
    }
}
