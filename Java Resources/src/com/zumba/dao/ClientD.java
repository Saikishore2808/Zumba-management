package com.zumba.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.zumba.model.Client;
import com.zumba.util.DBUtil;

public class ClientD {

    
    public void addClient(Client c) {

        try {
            Connection con = DBUtil.getConnection();

            String sql = "INSERT INTO clients(name, email, phonenumber,batch_id) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, c.getName());
            ps.setString(2, c.getEmail());
            ps.setString(3, c.getPhone());
            ps.setInt(4, c.getBatchId());


            ps.executeUpdate();

            System.out.println("✅ Client inserted successfully");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Client> getAllClients() {

        List<Client> list = new ArrayList<>();

        try {
            Connection con = DBUtil.getConnection();

            String sql = "SELECT * FROM clients";
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Client c = new Client();

                int id = rs.getInt("id");
                c.setClientId(id);
                c.setName(rs.getString("name"));
                c.setEmail(rs.getString("email"));
                c.setPhone(rs.getString("phonenumber"));
                if (id % 2 == 0) {
                    c.setBatchId(1);
                } else {
                    c.setBatchId(2);
                } 

                list.add(c);
                System.out.println("Fetched client: " + c.getName() + ", " + c.getEmail() + ", " + c.getPhone()+","+ c.getBatchId());

            }

            System.out.println("✅ Clients fetched: " + list.size());

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    public void deleteClient(int id) {
        try {
            Connection con = DBUtil.getConnection();
            String sql = "DELETE FROM clients WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
