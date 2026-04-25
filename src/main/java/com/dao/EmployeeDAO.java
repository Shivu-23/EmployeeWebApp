package com.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class EmployeeDAO {

    public static Connection getConnection() {

        Connection con = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://127.0.0.1:3306/employee_db?useSSL=false&serverTimezone=UTC",
                "root",
                "272306"
            );

            System.out.println("Database Connected Successfully");

        } catch (Exception e) {
            System.out.println(e);
        }

        return con;
    }
}