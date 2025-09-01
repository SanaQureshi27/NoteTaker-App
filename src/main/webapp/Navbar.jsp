<nav class="navbar navbar-expand-lg navbar-dark purple">
 <div class="collapse navbar-collapse" id="navbarSupportedContent">
  <ul class="navbar-nav me-auto mb-2 mb-lg-0">
    <li class="nav-item">
      <a class="nav-link active" aria-current="page" href="index.jsp">Home</a>
    </li>
    <li class="nav-item">
      <a class="nav-link" href="AddNotes.jsp">Add Note</a>
    </li>
    <li class="nav-item">
      <a class="nav-link" href="All_notes.jsp">Show Notes</a>
    </li>
  </ul>

  <!-- Right side -->
  <ul class="navbar-nav ms-auto">
    <%
        com.entities.User currentUser = 
            (com.entities.User) session.getAttribute("current-user");
        if(currentUser == null) {
    %>
        <!-- Show Login/Register if no user -->
        <li class="nav-item">
          <a class="btn btn-outline-primary me-2" href="login.jsp">Login</a>
        </li>
        <li class="nav-item">
          <a class="btn btn-primary" href="Register.jsp">Register</a>
        </li>
    <%
        } else {
    %>
        <!-- Show Logout if user logged in -->
        <li class="nav-item">
          <span class="navbar-text me-2">Welcome, <%= currentUser.getName() %></span>
        </li>
        <li class="nav-item">
          <a class="btn btn-danger" href="LogoutServlet">Logout</a>
        </li>
    <%
        }
    %>
  </ul>
</div>


      <form class="d-flex" role="search">
        <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search"/>
        <button class="btn btn-outline-light" type="submit">Search</button>
      </form>
    </div>
  </div>
</nav>