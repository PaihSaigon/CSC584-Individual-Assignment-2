
package controller;

import util.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/test-db")
public class TestDBServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain;charset=UTF-8");

        try (PrintWriter out = response.getWriter()) {

            try (Connection conn =
                    DBConnection.getConnection()) {

                out.println(
                    "DATABASE CONNECTION SUCCESSFUL!"
                );

            } catch (SQLException e) {

                out.println(
                    "DATABASE CONNECTION FAILED!"
                );
                e.printStackTrace(out);
            }
        }
    }
}
