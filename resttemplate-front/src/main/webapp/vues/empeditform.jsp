<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Employee</title>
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
            background-color: white;
            padding: 20px;
            border-radius: 5px;
        }
        td {
            padding: 10px;
        }
        input[type="text"], input[type="number"] {
            width: 200px;
            padding: 5px;
            border: 1px solid #ddd;
            border-radius: 3px;
        }
        input[type="submit"] {
            background-color: #ffc107;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #e0a800;
        }
    </style>
</head>
<body>
    <h1>Edit Employee</h1>
    <form:form method="POST" action="/editsave" modelAttribute="empVo">
        <table>
            <tr>
                <td></td>
                <td><form:hidden path="id" /></td>
            </tr>
            <tr>
                <td>Name : </td>
                <td><form:input path="firstName" /></td>
            </tr>
            <tr>
                <td>Salary :</td>
                <td><form:input path="salaire" type="number" step="0.01" /></td>
            </tr>
            <tr>
                <td>Fonction :</td>
                <td><form:input path="fonction" /></td>
            </tr>
            <tr>
                <td></td>
                <td><input type="submit" value="Edit Save" /></td>
            </tr>
        </table>
    </form:form>
    <br/>
    <a href="/viewemp">Back to List</a>
</body>
</html>