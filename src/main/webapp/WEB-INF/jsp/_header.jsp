<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
    <title><c:out value="${pageTitle}" default="BookNest"/> · BookNest</title>
    <base href="${pageContext.request.contextPath}/">
    <link rel="stylesheet" href="css/styles.css"><link rel="stylesheet" href="css/book-categories.css"><script defer src="js/app.js"></script>
</head>
<body>
<div class="announcement">Advanced Server Side Program project by HARSHITH <span>✦</span> Free delivery over ₹999</div>
<header class="site-header"><a class="brand" href=""><span class="brand-mark">b.</span>booknest</a>
    <nav><a href="catalog">Browse books</a></nav><a class="button button-small button-outline" href="catalog">Explore shelves</a>
</header>
<main class="page-shell">
