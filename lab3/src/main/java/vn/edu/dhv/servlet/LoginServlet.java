package vn.edu.dhv.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final String USERNAME = "admin";

    private static final String HASHED_PASSWORD =
            BCrypt.hashpw("123456", BCrypt.gensalt());

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session != null
                && session.getAttribute("username") != null) {

            response.setStatus(HttpServletResponse.SC_FOUND);
            response.setHeader(
                    "Location",
                    request.getContextPath() + "/products");
            return;
        }

        request.getRequestDispatcher("/login.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        boolean usernameCorrect =
                USERNAME.equals(username);

        boolean passwordCorrect =
                password != null
                && BCrypt.checkpw(
                        password,
                        HASHED_PASSWORD);

        if (usernameCorrect && passwordCorrect) {

            HttpSession oldSession =
                    request.getSession(false);

            if (oldSession != null) {
                oldSession.invalidate();
            }

            HttpSession newSession =
                    request.getSession(true);

            newSession.setAttribute(
                    "username",
                    username);

            response.setStatus(
                    HttpServletResponse.SC_FOUND);

            response.setHeader(
                    "Location",
                    request.getContextPath() + "/products");

        } else {

            request.setAttribute(
                    "error",
                    "Tên đăng nhập hoặc mật khẩu không đúng");

            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
        }
    }
}