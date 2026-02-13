package controller;

import model.Registration;
import dao.RegisterDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/RegistrationServlet")
public class RegistrationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private RegisterDAO regDAO;

    public void init() {
        regDAO = new RegisterDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // get form parameters
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String retypePassword = request.getParameter("retypePassword");
        String mobile = request.getParameter("mobile");
        String email = request.getParameter("email");

        // create model object and populate
        Registration registration = new Registration();
        registration.setUsername(username);
        registration.setPassword(password);
        registration.setRetypePassword(retypePassword);
        registration.setMobile(mobile);
        registration.setEmail(email);

        // insert into database using DAO
        try {
            regDAO.insertRegistration(registration);
        } catch (Exception e) {
            e.printStackTrace();
        }

        // forward to success JSP
        request.setAttribute("registration", registration);
        request.getRequestDispatcher("RegistrationSuccess.jsp").forward(request, response);
    }
}
