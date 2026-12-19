<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="_header.jsp"/>
<section class="page-intro"><p class="eyebrow">Browse the shelves</p><h1>Books for every kind<br>of <em>curious.</em></h1><p class="muted">Search by title, author, or genre.</p></section>
<form class="search-form" action="catalog" method="get"><label class="sr-only" for="q">Search books</label><input id="q" name="q" value="<c:out value='${search}'/>" placeholder="Try “Fiction” or an author name"><button class="button" type="submit">Search</button></form>
<p class="result-count"><c:out value="${books.size()}"/> books found</p>
<div class="book-grid catalog-grid"><c:forEach var="book" items="${books}"><article class="book-card"><a class="book-art art-${book.genreClass}" href="catalog"><span><c:out value="${book.genre}"/></span><strong><c:out value="${book.title}"/></strong><small><c:out value="${book.author}"/></small></a><h3><c:out value="${book.title}"/></h3><p class="muted">by <c:out value="${book.author}"/></p><strong>₹<c:out value="${book.price}"/></strong></article></c:forEach></div>
<c:if test="${empty books}"><div class="empty-state"><h2>No books found</h2><p>Try another title, author, or genre.</p><a href="catalog">Show all books</a></div></c:if>
<jsp:include page="_footer.jsp"/>
