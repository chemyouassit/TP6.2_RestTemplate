<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employees List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 50px;
            background-color: #f4f4f4;
        }
        h1 {
            color: #333;
        }
        table {
            border-collapse: collapse;
            width: 70%;
            background-color: white;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        th {
            background-color: #007bff;
            color: white;
            padding: 12px;
            text-align: left;
        }
        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        a {
            color: #007bff;
            text-decoration: none;
            padding: 5px 10px;
        }
        a:hover {
            text-decoration: underline;
        }
        .delete-link {
            color: #dc3545;
        }
        .add-button {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .add-button:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>
    <h1>Employees List</h1>
    <table border="2" width="70%" cellpadding="2">
        <tr>
            <th>Id</th>
            <th>Name</th>
            <th>Salary</th>
            <th>Fonction</th>
            <th>Edit</th>
            <th>Delete</th>
        </tr>
        <c:forEach var="empVo" items="${list}">
            <tr>
                <td>${empVo.id}</td>
                <td>${empVo.firstName}</td>
                <td>${empVo.salaire}</td>
                <td>${empVo.fonction}</td>
                <td><a href="editemp/${empVo.id}">Edit</a></td>
                <td><a href="deleteemp/${empVo.id}" class="delete-link" onclick="return confirm('Are you sure you want to delete this employee?')">Delete</a></td>
            </tr>
        </c:forEach>
    </table>
    <br />
    <a href="empform" class="add-button">Add New Employee</a>
    <a href="/">Back to Home</a>
</body>
</html>