package com.zumba.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.zumba.dao.ClientD;
import com.zumba.model.Client;

@WebServlet("/viewClients")
public class ViewClientServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ClientD dao = new ClientD();
        List<Client> list = dao.getAllClients();

        // Assign batch dynamically
        for (Client c : list) {
            if (c.getClientId() % 2 == 0) {
                c.setBatchId(2); // Evening Batch
            } else {
                c.setBatchId(1); // Morning Batch
            }
        }

        request.setAttribute("clients", list);

        RequestDispatcher rd = request.getRequestDispatcher("viewClients.jsp");
        rd.forward(request, response);
    }
}
