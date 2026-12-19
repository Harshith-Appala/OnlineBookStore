<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="_header.jsp"/>
<section class="hero"><div class="hero-copy"><p class="eyebrow">A bookstore for your next chapter</p><h1>Find a story<br>that <em>stays</em> with you.</h1><p class="hero-lede">Thoughtful reads for curious minds. Browse our little corner and find your next favourite.</p><a class="button button-light" href="catalog">Explore the shelves <span>↗</span></a></div>
    <div class="hero-art" aria-label="A stack of books"><div class="sun"></div><div class="stack stack-one">THE ART OF<br>SLOW LIVING</div><div class="stack stack-two">WILD<br>PLACES</div><div class="stack stack-three">little things</div><div class="sticker">READ<br>MORE ✦</div></div>
</section>
<section class="section-block"><div class="section-heading"><div><p class="eyebrow">The reading list</p><h2>Stories to start with</h2><p class="muted">A few favourites from the BookNest shelves.</p></div><a class="text-link" href="catalog">See all books ↗</a></div>
    <div class="book-grid"><c:forEach var="book" items="${featuredBooks}"><article class="book-card"><a class="book-art art-${book.genreClass}" href="catalog"><span><c:out value="${book.genre}"/></span><strong><c:out value="${book.title}"/></strong><small><c:out value="${book.author}"/></small></a><h3><c:out value="${book.title}"/></h3><p class="muted">₹<c:out value="${book.price}"/></p></article></c:forEach></div>
</section>
<jsp:include page="_footer.jsp"/>
