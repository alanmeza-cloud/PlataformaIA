package util;
import java.sql.*;

public class DB {
    public static Connection conectar(){
        try{
            Class.forName("com.mysql.jdbc.Driver");
            return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/ia_plataforma?useUnicode=true&characterEncoding=UTF-8",
                "root",
                ""
            );
        }catch(Exception e){
            System.out.println("Error: "+e);
            return null;
        }
    }
}