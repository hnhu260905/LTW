package vn.edu.dhv.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import vn.edu.dhv.dao.ProductDAO;
import vn.edu.dhv.model.Product;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "add":
                showAddForm(request, response);
                break;

            case "edit":
                showEditForm(request, response);
                break;

            case "delete":
                deleteProduct(request, response);
                break;

            default:
                showProductList(request, response);
                break;
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addProduct(request, response);

        } else if ("update".equals(action)) {
            updateProduct(request, response);

        } else {
            redirect(request, response, "/products");
        }
    }

    private void showProductList(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            List<Product> productList =
                    productDAO.getAllProducts();

            request.setAttribute(
                    "productList",
                    productList);

            request.getRequestDispatcher("/product-list.jsp")
                    .forward(request, response);

        } catch (RuntimeException e) {
            throw new ServletException(
                    "Không thể tải danh sách sản phẩm",
                    e);
        }
    }

    private void showAddForm(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/product-form.jsp")
                .forward(request, response);
    }

    private void showEditForm(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(
                    request.getParameter("id"));

            Product product =
                    productDAO.getProductById(id);

            if (product == null) {
                redirect(request, response, "/products");
                return;
            }

            request.setAttribute("product", product);

            request.getRequestDispatcher("/product-form.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {
            redirect(request, response, "/products");

        } catch (RuntimeException e) {
            throw new ServletException(
                    "Không thể mở thông tin sản phẩm",
                    e);
        }
    }

    private void addProduct(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String name = request.getParameter("name");

            double price = Double.parseDouble(
                    request.getParameter("price"));

            int quantity = Integer.parseInt(
                    request.getParameter("quantity"));

            if (name == null
                    || name.trim().isEmpty()
                    || price < 0
                    || quantity < 0) {

                request.setAttribute(
                        "error",
                        "Thông tin sản phẩm không hợp lệ");

                request.getRequestDispatcher("/product-form.jsp")
                        .forward(request, response);
                return;
            }

            Product product = new Product(
                    0,
                    name.trim(),
                    price,
                    quantity);

            productDAO.addProduct(product);

            redirect(request, response, "/products");

        } catch (NumberFormatException e) {
            request.setAttribute(
                    "error",
                    "Giá và số lượng phải là số hợp lệ");

            request.getRequestDispatcher("/product-form.jsp")
                    .forward(request, response);

        } catch (RuntimeException e) {
            throw new ServletException(
                    "Không thể thêm sản phẩm",
                    e);
        }
    }

    private void updateProduct(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(
                    request.getParameter("id"));

            String name = request.getParameter("name");

            double price = Double.parseDouble(
                    request.getParameter("price"));

            int quantity = Integer.parseInt(
                    request.getParameter("quantity"));

            if (name == null
                    || name.trim().isEmpty()
                    || price < 0
                    || quantity < 0) {

                Product product =
                        productDAO.getProductById(id);

                request.setAttribute(
                        "error",
                        "Thông tin sản phẩm không hợp lệ");

                request.setAttribute("product", product);

                request.getRequestDispatcher("/product-form.jsp")
                        .forward(request, response);
                return;
            }

            Product product = new Product(
                    id,
                    name.trim(),
                    price,
                    quantity);

            productDAO.updateProduct(product);

            redirect(request, response, "/products");

        } catch (NumberFormatException e) {
            request.setAttribute(
                    "error",
                    "Dữ liệu nhập không hợp lệ");

            request.getRequestDispatcher("/product-form.jsp")
                    .forward(request, response);

        } catch (RuntimeException e) {
            throw new ServletException(
                    "Không thể cập nhật sản phẩm",
                    e);
        }
    }

    private void deleteProduct(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(
                    request.getParameter("id"));

            productDAO.deleteProduct(id);

            redirect(request, response, "/products");

        } catch (NumberFormatException e) {
            redirect(request, response, "/products");

        } catch (RuntimeException e) {
            throw new ServletException(
                    "Không thể xóa sản phẩm",
                    e);
        }
    }

    private void redirect(
            HttpServletRequest request,
            HttpServletResponse response,
            String path) {

        response.setStatus(
                HttpServletResponse.SC_FOUND);

        response.setHeader(
                "Location",
                request.getContextPath() + path);
    }
}