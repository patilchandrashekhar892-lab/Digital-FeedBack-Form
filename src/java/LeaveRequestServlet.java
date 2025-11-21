
import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



    @WebServlet("/submitLeaveRequest")
public class LeaveRequestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database connection details
    private static final String DB_URL = "jdbc:mysql://localhost:3306/project";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "1234";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String employeeId = request.getParameter("employee_id");
        String email = request.getParameter("email");
        String leaveType = request.getParameter("leave_type");
        String startDate = request.getParameter("start_date");
        String endDate = request.getParameter("end_date");
        String reason = request.getParameter("reason");

        Connection conn = null;
        PreparedStatement pstmt = null;

        if (employeeId != null && email != null && leaveType != null && startDate != null && endDate != null && reason != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                String sql = "INSERT INTO leave_apply (employee_id, email, leave_type, start_date, end_date, reason) VALUES (?, ?, ?, ?, ?, ?)";
                pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, Integer.parseInt(employeeId));
                pstmt.setString(2, email);
                pstmt.setString(3, leaveType);
                pstmt.setDate(4, Date.valueOf(startDate));
                pstmt.setDate(5, Date.valueOf(endDate));
                pstmt.setString(6, reason);

                int row = pstmt.executeUpdate();

                if (row > 0) {
                    response.sendRedirect("userhome.jsp"); // Redirect to home page on success
                } else {
                    request.setAttribute("errorMessage", "Failed to submit leave request.");
                    request.getRequestDispatcher("Apply_leave.jsp").forward(request, response); // Forward back to the form page
                }

            } catch (SQLException | ClassNotFoundException e) {
                request.setAttribute("errorMessage", "Error: " + e.getMessage());
                request.getRequestDispatcher("Apply_leave.jsp").forward(request, response); // Forward back to the form page
            } finally {
                try {
                    if (pstmt != null) pstmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}


