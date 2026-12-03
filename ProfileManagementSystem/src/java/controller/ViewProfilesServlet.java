
package controller;

import model.ProfileBean;
import util.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ViewProfilesServlet")
public class ViewProfilesServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Receive search keyword
        String keyword = request.getParameter("keyword");

        if (keyword == null) {
            keyword = "";
        }

        keyword = keyword.trim();

        // 2. Create list to store profiles
        List<ProfileBean> profiles = new ArrayList<>();

        // 3. SQL search statement
        String sql = "SELECT * FROM APP.PROFILE "
                + "WHERE LOWER(studentID) LIKE LOWER(?) "
                + "OR LOWER(name) LIKE LOWER(?) "
                + "ORDER BY studentID";

        // 4. Connect to database
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            // 5. Set search values
            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");

            // 6. Execute search
            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    ProfileBean profile = new ProfileBean();

                    profile.setStudentID(
                        rs.getString("studentID"));

                    profile.setName(
                        rs.getString("name"));

                    profile.setProgramme(
                        rs.getString("programme"));

                    profile.setEmail(
                        rs.getString("email"));

                    profile.setHobbies(
                        rs.getString("hobbies"));

                    profile.setIntroduction(
                        rs.getString("introduction"));

                    profiles.add(profile);
                }
            }

        } catch (SQLException e) {

            log("Unable to search profiles", e);

            response.sendError(500,
                    "Unable to retrieve student profiles.");

            return;
        }

        // 7. Send results to JSP
        request.setAttribute("profiles", profiles);
        request.setAttribute("keyword", keyword);

        // 8. Display results
        request.getRequestDispatcher("/viewProfiles.jsp")
               .forward(request, response);
    }
}
