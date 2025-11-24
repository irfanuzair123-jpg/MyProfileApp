package com.profile.controller;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// Annotation configuration (replaces web.xml mapping)
@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Handle the HTTP POST request from the form 
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Retrieve parameters from the request [cite: 3913]
        String name = request.getParameter("fullName");
        String id = request.getParameter("studentId");
        String program = request.getParameter("program");
        String email = request.getParameter("email");
        String intro = request.getParameter("intro");
        
        // Retrieve multiple values for checkboxes
        String[] hobbies = request.getParameterValues("hobbies");
        
        // 2. Process data (simple formatting for hobbies)
        String hobbyList = "None selected";
        if (hobbies != null) {
            hobbyList = String.join(", ", hobbies);
        }

        // 3. Prepare data for the View component [cite: 3739]
        // We store the processed data into the Request scope
        request.setAttribute("rName", name);
        request.setAttribute("rId", id);
        request.setAttribute("rProgram", program);
        request.setAttribute("rEmail", email);
        request.setAttribute("rIntro", intro);
        request.setAttribute("rHobbies", hobbyList);

        // 4. Dispatch to the JSP Page (View) 
        RequestDispatcher dispatcher = request.getRequestDispatcher("profile_view.jsp");
        dispatcher.forward(request, response);
    }
}