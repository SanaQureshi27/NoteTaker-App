<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Note Taker : Home page</title>
    <%@ include file="all_js_css.jsp" %>
  </head>
  <body>
    <div class="container-fluid p-0 m-0">
      <%@ include file="Navbar.jsp" %>    
    </div>
    
    <div class ="card py-5">
    <img alt="" class="img-fluid mx-auto" Style="max-width:400px;" src="img/stickynotes.png">
    <h1 class = "text-primary text-uppercase text-center mt-3">Start Taking Your Notes!</h1>
    <div class= "container text-center">
   <a href="AddNotes.jsp">
  <button class="btn btn-outline-primary text-center">Start Here</button>
</a>
    </div>
    </div>

    
  </body>
</html>
