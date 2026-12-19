// Week 1: the search form submits to the Java controller, which filters the sample catalog.
document.addEventListener("DOMContentLoaded", () => {
  const search = document.querySelector("#q");
  if (search) search.setAttribute("aria-label", "Search books by title, author, or genre");
});
