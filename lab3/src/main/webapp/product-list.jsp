<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.dhv.model.Product" %>

<%
    List<Product> productList =
            (List<Product>) request.getAttribute("productList");
%>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <title>Danh sách sản phẩm</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
        }

        .container {
            width: 1000px;
            margin: 40px auto;
            padding: 30px;
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.12);
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        h2 {
            margin: 0;
        }

        .button-row {
            display: flex;
            justify-content: space-between;
            margin: 25px 0;
        }

        .btn {
            display: inline-block;
            padding: 9px 15px;
            border-radius: 5px;
            color: white;
            text-decoration: none;
        }

        .btn-add {
            background-color: #2e7d32;
        }

        .btn-edit {
            background-color: #f9a825;
        }

        .btn-delete {
            background-color: #c62828;
        }

        .btn-logout {
            background-color: #555;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background-color: #1976d2;
            color: white;
        }

        th,
        td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .empty {
            padding: 25px;
            color: #777;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="header">

        <h2>DANH SÁCH SẢN PHẨM</h2>

        <div>
            Xin chào,
            <strong>
                <%= session.getAttribute("username") %>
            </strong>
        </div>

    </div>

    <div class="button-row">

        <a
            class="btn btn-add"
            href="<%= request.getContextPath() %>/products?action=add">

            + Thêm sản phẩm
        </a>

        <a
            class="btn btn-logout"
            href="<%= request.getContextPath() %>/logout">

            Đăng xuất
        </a>

    </div>

    <table>

        <thead>
        <tr>
            <th>Mã</th>
            <th>Tên sản phẩm</th>
            <th>Giá</th>
            <th>Số lượng</th>
            <th>Chức năng</th>
        </tr>
        </thead>

        <tbody>

        <% if (productList != null && !productList.isEmpty()) { %>

            <% for (Product product : productList) { %>

                <tr>

                    <td>
                        <%= product.getId() %>
                    </td>

                    <td>
                        <%= product.getName() %>
                    </td>

                    <td>
                        <%= String.format("%,.0f", product.getPrice()) %>
                        VNĐ
                    </td>

                    <td>
                        <%= product.getQuantity() %>
                    </td>

                    <td>

                        <a
                            class="btn btn-edit"
                            href="<%= request.getContextPath() %>/products?action=edit&id=<%= product.getId() %>">

                            Sửa
                        </a>

                        <a
                            class="btn btn-delete"
                            href="<%= request.getContextPath() %>/products?action=delete&id=<%= product.getId() %>"
                            onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này không?');">

                            Xóa
                        </a>

                    </td>

                </tr>

            <% } %>

        <% } else { %>

            <tr>
                <td colspan="5" class="empty">
                    Chưa có sản phẩm
                </td>
            </tr>

        <% } %>

        </tbody>

    </table>

</div>

</body>
</html>