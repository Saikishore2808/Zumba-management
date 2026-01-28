package com.zumba.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.zumba.dao.ClientD;
import com.zumba.model.Client;

@WebServlet("/addClient")
public class AddClientServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Client c = new Client();
        c.setName(request.getParameter("name"));
        c.setEmail(request.getParameter("email"));
        c.setPhone(request.getParameter("phone"));

   
        c.setBatchId(1);

        ClientD dao = new ClientD();
        dao.addClient(c);

        
        response.sendRedirect(request.getContextPath() + "/viewClients");
    }
}
