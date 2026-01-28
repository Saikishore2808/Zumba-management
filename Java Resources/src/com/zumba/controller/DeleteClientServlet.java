package com.zumba.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.zumba.dao.ClientD;

@WebServlet("/deleteClient")
public class DeleteClientServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        ClientD dao = new ClientD();
        dao.deleteClient(id);

        response.sendRedirect("viewClients");
    }
}
