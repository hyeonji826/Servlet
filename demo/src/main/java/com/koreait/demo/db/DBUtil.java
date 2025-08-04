package com.koreait.demo.db;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBUtil {
    public static Connection getConnection() throws Exception{
        String url="jdbc:mysql://localhost:3306/java?serverTimezone=Asia/Seoul";
        String user="root";
        String password="1234";
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(url,user,password);
    }
}
