<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="vn.edu.dhv.model.Product"%>

<%
Product product = (Product) request.getAttribute("product");
boolean editing = (product != null);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%= editing ? "Sửa sản phẩm" : "Thêm sản phẩm"%></title>

<style>

body{
    font-family:Arial;
    background:#f2f2f2;
}

.box{
    width:500px;
    margin:40px auto;
    background:white;
    padding:25px;
    border-radius:8px;
}

h2{
    text-align:center;
}

label{
    display:block;
    margin-top:15px;
}

input{
    width:100%;
    padding:10px;
}

button{
    margin-top:20px;
    padding:10px 20px;
    background:#1976d2;
    color:white;
    border:none;
    cursor:pointer;
}

a{
    text-decoration:none;
    margin-left:10px;
}

.error{
    color:red;
    margin-top:10px;
}

</style>

</head>

<body>

<div class="box">

<h2>
<%= editing ? "SỬA SẢN PHẨM" : "THÊM SẢN PHẨM" %>
</h2>

<% if(request.getAttribute("error")!=null){ %>

<div class="error">
<%= request.getAttribute("error") %>
</div>

<% } %>

<form action="<%=request.getContextPath()%>/products" method="post">

<% if(editing){ %>

<input type="hidden" name="action" value="update">

<input type="hidden"
       name="id"
       value="<%=product.getId()%>">

<% }else{ %>

<input type="hidden"
       name="action"
       value="add">

<% } %>

<label>Tên sản phẩm</label>

<input
type="text"
name="name"
value="<%= editing ? product.getName() : "" %>"
required>

<label>Giá</label>

<input
type="number"
name="price"
value="<%= editing ? product.getPrice() : "" %>"
required>

<label>Số lượng</label>

<input
type="number"
name="quantity"
value="<%= editing ? product.getQuantity() : "" %>"
required>

<button type="submit">

<%= editing ? "Cập nhật" : "Thêm" %>

</button>

<a href="<%=request.getContextPath()%>/products">

Quay lại

</a>

</form>

</div>

</body>
</html>