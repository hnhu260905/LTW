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

    /*
     * Mật khẩu thật: 123456
     * Trong chương trình chỉ lưu mật khẩu đã băm BCrypt.
     */
    private static final String HASHED_PASSWORD =
            "$2a$10$PNsIoDHZCYtoZTvKrUhJLuGaAW72Lz8b9HYJcwpxa8h9HvUnw/Msq";

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session != null
                && session.getAttribute("username") != null) {

            redirect(request, response, "/products");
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

            redirect(request, response, "/products");

        } else {

            request.setAttribute(
                    "error",
                    "Tên đăng nhập hoặc mật khẩu không đúng");

            request.getRequestDispatcher("/login.jsp")
                    .forward(request, response);
        }
    }

    private void redirect(
            HttpServletRequest request,
            HttpServletResponse response,
            String path) {

        response.setStatus(HttpServletResponse.SC_FOUND);

        response.setHeader(
                "Location",
                request.getContextPath() + path);
    }
}