package com.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.entities.Note;
import com.entities.User;
import com.helper.FactoryProvider;


public class DeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public DeleteServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            // 1. Get current logged-in user
            HttpSession httpSession = request.getSession();
            User currentUser = (User) httpSession.getAttribute("current-user");

            if (currentUser == null) {
                // Not logged in → redirect
                response.sendRedirect("login.jsp");
                return;
            }

            // 2. Get note ID from request
            int noteId = Integer.parseInt(request.getParameter("note_id").trim());

            Session s = FactoryProvider.getFactory().openSession();
            Transaction tx = s.beginTransaction();

            // 3. Fetch note from DB
            Note note = s.get(Note.class, noteId);

            if (note != null && note.getUser().getId() == currentUser.getId()) {
                // 4. Ownership confirmed → delete note
                s.delete(note);
                tx.commit();
                s.close();
                response.sendRedirect(request.getContextPath() + "/all_notes.jsp");
            } else {
                // 5. Not authorized
                tx.rollback();
                s.close();
                response.sendRedirect("All_notes.jsp"); 
            }

        } catch (Exception e) {
            e.printStackTrace();
     
        }
    }
}
