package com.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;
import org.hibernate.query.Query;

import com.entities.User;
import com.helper.FactoryProvider;

public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
        throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Session session = FactoryProvider.getFactory().openSession();
        Query<User> q = session.createQuery("from User where email = :e and password = :p", User.class);
        q.setParameter("e", email);
        q.setParameter("p", password);
        
        User user = q.uniqueResult();
        session.close();

        if (user != null) {
            HttpSession httpSession = request.getSession();
            httpSession.setAttribute("current-user", user);
            response.sendRedirect("index.jsp");
        } else {
            response.sendRedirect("login.jsp?error=Invalid credentials");
        }
    }
}

