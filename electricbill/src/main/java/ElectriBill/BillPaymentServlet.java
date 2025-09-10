package ElectriBill;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/BillPaymentServlet")
public class BillPaymentServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	String consumerId = request.getParameter("consumerId");
        int billUnits = Integer.parseInt(request.getParameter("billUnits"));
        int billAmount = Integer.parseInt(request.getParameter("billAmount"));
        String paymentMethod = request.getParameter("paymentMethod");
        String upiId = request.getParameter("upiId");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection connection = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/electricBill", "root", "Biswajit@8000"
            );

            // Check if consumer exists or not
            String consumerIdCheck = "SELECT * FROM billuserName WHERE consumerId = ?";
            PreparedStatement checkStmt = connection.prepareStatement(consumerIdCheck);
            checkStmt.setString(1, consumerId);
            ResultSet consumerResult = checkStmt.executeQuery();

            if (!consumerResult.next()) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Consumer ID not found.");
                return;
            }

            String sql = "INSERT INTO bill_payments (consumer_id, bill_units, bill_amount, payment_method, upi_id) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement statement = connection.prepareStatement(sql);
            statement.setString(1, consumerId);
            statement.setInt(2, billUnits);
            statement.setDouble(3, billAmount);
            statement.setString(4, paymentMethod);
            statement.setString(5, upiId);
            statement.executeUpdate();

            // Redirect to bill details page with parameters
            response.sendRedirect("billDetails.jsp? &consumerId=" + consumerId 
                + "&billUnits=" + billUnits 
                + "&billAmount=" + billAmount 
                + "&paymentMethod=" + paymentMethod 
                + "&upiId=" + upiId);
            
//            request.setAttribute("consumerId", consumerId);
//            RequestDispatcher dispatcher = request.getRequestDispatcher("billDetails.jsp");
//            dispatcher.forward(request, response);


        } catch (Exception e) {
            e.printStackTrace();
            // Handle any exceptions
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error");
        }
    }
}

