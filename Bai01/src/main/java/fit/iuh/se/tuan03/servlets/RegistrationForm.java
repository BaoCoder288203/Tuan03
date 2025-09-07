package fit.iuh.se.tuan03.servlets;

import fit.iuh.se.tuan03.entity.Student;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/registration-form")
public class RegistrationForm extends HttpServlet {
    private static final Long serialVersionUID = 1L;

    public RegistrationForm(){
        super();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.getWriter().append("Served at: ").append(req.getContextPath());

        String fname = req.getParameter("firstName");
        String lname = req.getParameter("lastName");
        String day = req.getParameter("day");
        String month = req.getParameter("month");
        String year = req.getParameter("year");
        String email = req.getParameter("email");
        String mobileNumber = req.getParameter("mobileNumber");
        String gender = req.getParameter("gender");
        String address = req.getParameter("address");
        String city = req.getParameter("city");
        String pinCode = req.getParameter("pinCode");
        String state = req.getParameter("state");
        String country = req.getParameter("country");
        String[] hobbies = req.getParameterValues("hobbies");
        String course = req.getParameter("courseApplied");
        String birthDate = day + "/" + month + "/" + year;

        Student student = new Student();
        student.setFirstName(fname);
        student.setLastName(lname);
        student.setEmail(email);
        student.setMobileNumber(mobileNumber);
        student.setGender(gender);
        student.setBirthDate(birthDate);
        student.setAddress(address);
        if (hobbies != null) {
            student.setHobbies(List.of(hobbies));
        }
        student.setCourseApplied(course);

        // Set Attribute to request Object
        req.setAttribute("student", student);

        // Forward the request to the JSP page
        RequestDispatcher rd = req.getRequestDispatcher("registration-result.jsp");
        rd.forward(req, resp);

    }
}
