package com.servlets;

import org.hibernate.Transaction;
import java.io.IOException;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;

import com.entities.Note;
import com.entities.User;
import com.helper.FactoryProvider;

@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UpdateServlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String title = request.getParameter("title");
            String content = request.getParameter("content");
            int id = Integer.parseInt(request.getParameter("noteId").trim());

            HttpSession httpSession = request.getSession();
            User currentUser = (User) httpSession.getAttribute("current-user");

            Session s = FactoryProvider.getFactory().openSession();
            Transaction tx = s.beginTransaction();

            Note note = s.get(Note.class, id);

            if (note != null && note.getUser().getId() == currentUser.getId()) {
                // ✅ Ownership confirmed → update note
                note.setTitle(title);
                note.setContent(content);
                note.setAddedDate(new Date());

                tx.commit();
                httpSession.setAttribute("message", "✅ Note updated successfully!");
            } else {
                // ❌ Not owner
            	 tx.rollback();
                 s.close();
                 response.sendRedirect("All_notes.jsp"); 
            }

            s.close();
            response.sendRedirect("all_notes.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
