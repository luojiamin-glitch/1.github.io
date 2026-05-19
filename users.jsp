<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.exam.dao.UserDAO" %>
<%@ page import="com.exam.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.sql.Timestamp" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.ArrayList" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>用户管理 - 在线考试系统</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        .container {
            width: 90%;
            margin: 20px auto;
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h2 {
            color: #333;
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #f2f2f2;
            font-weight: bold;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .btn {
            display: inline-block;
            padding: 8px 16px;
            margin: 5px;
            text-decoration: none;
            border-radius: 3px;
            font-size: 14px;
        }
        .btn-primary {
            background-color: #4CAF50;
            color: white;
        }
        .btn-warning {
            background-color: #ff9800;
            color: white;
        }
        .btn-danger {
            background-color: #f44336;
            color: white;
        }
        .btn-info {
            background-color: #2196F3;
            color: white;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"], input[type="password"], select {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
        }
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.4);
        }
        .modal-content {
            background-color: #fefefe;
            margin: 15% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 80%;
            max-width: 500px;
            border-radius: 5px;
        }
        .close {
            color: #aaa;
            float: right;
            font-size: 28px;
            font-weight: bold;
        }
        .close:hover,
        .close:focus {
            color: black;
            text-decoration: none;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>用户管理</h2>
        
        <!-- 操作按钮 -->
        <div style="margin-bottom: 20px;">
            <a href="#" class="btn btn-primary" onclick="openAddModal()">添加用户</a>
            <a href="#" class="btn btn-info">导出数据</a>
        </div>
        
        <!-- 用户列表 -->
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>用户名</th>
                    <th>真实姓名</th>
                    <th>角色</th>
                    <th>联系电话</th>
                    <th>创建时间</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <!-- 动态生成用户列表 -->
                <% 
                    // 获取用户数据
                    UserDAO userDAO = new UserDAO();
                    List<User> users = userDAO.findAll();
                    
                    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                    
                    if (users != null && !users.isEmpty()) {
                        for (User user : users) {
                %>
                <tr>
                    <td><%= user.getId() %></td>
                    <td><%= user.getUsername() %></td>
                    <td><%= user.getRealname() %></td>
                    <td>
                        <% 
                            String roleName = "学生";
                            if ("admin".equals(user.getRole())) {
                                roleName = "管理员";
                            } else if ("teacher".equals(user.getRole())) {
                                roleName = "教师";
                            }
                        %>
                        <%= roleName %>
                    </td>
                    <td><%= user.getPhone() %></td>
                    <td><%= sdf.format(user.getCreateTime()) %></td>
                    <td>
                        <a href="#" class="btn btn-warning" onclick="openEditModal(<%= user.getId() %>, '<%= user.getUsername() %>', '<%= user.getRealname() %>', '<%= user.getRole() %>', '<%= user.getPhone() %>')">编辑</a>
                        <a href="#" class="btn btn-danger" onclick="deleteUser(<%= user.getId() %>)">删除</a>
                    </td>
                </tr>
                <% 
                        }
                    } else {
                %>
                <tr>
                    <td colspan="7" style="text-align: center;">暂无用户数据</td>
                </tr>
                <% 
                    }
                %>
            </tbody>
        </table>
    </div>
    
    <!-- 添加用户模态框 -->
    <div id="addModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeAddModal()">&times;</span>
            <h3>添加用户</h3>
            <form action="${pageContext.request.contextPath}/admin/users/add" method="post">
                <div class="form-group">
                    <label for="username">用户名</label>
                    <input type="text" id="username" name="username" required>
                </div>
                <div class="form-group">
                    <label for="password">密码</label>
                    <input type="password" id="password" name="password" required>
                </div>
                <div class="form-group">
                    <label for="realname">真实姓名</label>
                    <input type="text" id="realname" name="realname" required>
                </div>
                <div class="form-group">
                    <label for="role">角色</label>
                    <select id="role" name="role" required>
                        <option value="admin">管理员</option>
                        <option value="teacher">教师</option>
                        <option value="student">学生</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="phone">联系电话</label>
                    <input type="text" id="phone" name="phone">
                </div>
                <div style="text-align: right;">
                    <button type="button" class="btn btn-primary" onclick="closeAddModal()">取消</button>
                    <button type="submit" class="btn btn-primary">保存</button>
                </div>
            </form>
        </div>
    </div>
    
    <!-- 编辑用户模态框 -->
    <div id="editModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeEditModal()">&times;</span>
            <h3>编辑用户</h3>
            <form action="${pageContext.request.contextPath}/admin/users/edit" method="post">
                <input type="hidden" id="editId" name="id">
                <div class="form-group">
                    <label for="editUsername">用户名</label>
                    <input type="text" id="editUsername" name="username" required>
                </div>
                <div class="form-group">
                    <label for="editRealname">真实姓名</label>
                    <input type="text" id="editRealname" name="realname" required>
                </div>
                <div class="form-group">
                    <label for="editRole">角色</label>
                    <select id="editRole" name="role" required>
                        <option value="admin">管理员</option>
                        <option value="teacher">教师</option>
                        <option value="student">学生</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="editPhone">联系电话</label>
                    <input type="text" id="editPhone" name="phone">
                </div>
                <div style="text-align: right;">
                    <button type="button" class="btn btn-primary" onclick="closeEditModal()">取消</button>
                    <button type="submit" class="btn btn-primary">保存</button>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        function openAddModal() {
            document.getElementById('addModal').style.display = 'block';
        }
        
        function closeAddModal() {
            document.getElementById('addModal').style.display = 'none';
        }
        
        function openEditModal(id, username, realname, role, phone) {
            document.getElementById('editId').value = id;
            document.getElementById('editUsername').value = username;
            document.getElementById('editRealname').value = realname;
            document.getElementById('editRole').value = role;
            document.getElementById('editPhone').value = phone;
            document.getElementById('editModal').style.display = 'block';
        }
        
        function closeEditModal() {
            document.getElementById('editModal').style.display = 'none';
        }
        
        function deleteUser(id) {
            if (confirm('确定要删除用户ID为 ' + id + ' 的用户吗？')) {
                var form = document.createElement('form');
                form.action = '${pageContext.request.contextPath}/admin/users/delete';
                form.method = 'post';
                form.style.display = 'none';
                
                var input = document.createElement('input');
                input.type = 'hidden';
                input.name = 'id';
                input.value = id;
                form.appendChild(input);
                
                document.body.appendChild(form);
                form.submit();
            }
        }
        
        // 点击模态框外部关闭
        window.onclick = function(event) {
            var addModal = document.getElementById('addModal');
            var editModal = document.getElementById('editModal');
            if (event.target == addModal) {
                addModal.style.display = 'none';
            } else if (event.target == editModal) {
                editModal.style.display = 'none';
            }
        }
    </script>
</body>
</html>