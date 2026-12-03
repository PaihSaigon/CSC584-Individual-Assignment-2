


import model.ProfileBean;
import util.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // 1. Receive data from HTML form
        String studentID = request.getParameter("studentID");
        if (studentID == null || studentID.trim().isEmpty()) {
            response.sendError(400, "Student ID is required.");
            return;
         }
        String name = request.getParameter("name");
        String programme = request.getParameter("programme");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        // 2. Create ProfileBean object
        ProfileBean profile = new ProfileBean();

        profile.setStudentID(studentID);
        profile.setName(name);
        profile.setProgramme(programme);
        profile.setEmail(email);
        profile.setHobbies(hobbies);
        profile.setIntroduction(introduction);

        // 3. Prepare SQL statement
        String sql = "INSERT INTO APP.PROFILE "
                + "(studentID, name, programme, email, "
                + "hobbies, introduction) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        // 4. Connect to database
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            // 5. Set SQL values
            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());

            // 6. Execute SQL INSERT
            int result = ps.executeUpdate();

            // 7. Check whether data is saved
            if (result > 0) {

                request.setAttribute("profile", profile);

                request.getRequestDispatcher("/profile.jsp")
                       .forward(request, response);

            } else {

                response.sendError(500, "Profile was not saved.");

            }

        } catch (SQLException e) {

            log("Unable to save profile", e);

            if ("23505".equals(e.getSQLState())) {
                response.sendError(409,
                        "Student ID already exists.");
            } else {
                response.sendError(500,
                        "Unable to save profile.");
            }
        }
    }
}
