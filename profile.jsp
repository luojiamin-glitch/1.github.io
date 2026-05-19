<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>个人资料 - 在线考试系统</title>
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
        .profile-section {
            margin-bottom: 30px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
        }
        .btn {
            display: inline-block;
            padding: 10px 20px;
            margin: 10px 5px 0 0;
            text-decoration: none;
            border-radius: 3px;
            font-size: 16px;
            cursor: pointer;
        }
        .btn-primary {
            background-color: #4CAF50;
            color: white;
        }
        .btn-warning {
            background-color: #ff9800;
            color: white;
        }
        .success-message {
            color: green;
            font-weight: bold;
            margin-bottom: 15px;
        }
        .error-message {
            color: red;
            font-weight: bold;
            margin-bottom: 15px;
        }
        .info-box {
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>个人资料</h2>
        
        <!-- 个人信息 -->
        <div class="info-box">
            <h3>基本信息</h3>
            <p><strong>用户名：</strong>zhangteacher</p>
            <p><strong>真实姓名：</strong>张明</p>
            <p><strong>角色：</strong>教师</p>
            <p><strong>联系电话：</strong>13800138001</p>
            <p><strong>创建时间：</strong>2026-04-16</p>
        </div>
        
        <!-- 修改密码 -->
        <div class="profile-section">
            <h3>修改密码</h3>
            <form>
                <div class="form-group">
                    <label for="oldPassword">原密码</label>
                    <input type="password" id="oldPassword" name="oldPassword" required>
                </div>
                <div class="form-group">
                    <label for="newPassword">新密码</label>
                    <input type="password" id="newPassword" name="newPassword" required>
                </div>
                <div class="form-group">
                    <label for="confirmPassword">确认新密码</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" required>
                </div>
                <button type="submit" class="btn btn-primary">修改密码</button>
            </form>
        </div>
        
        <!-- 修改个人信息 -->
        <div class="profile-section">
            <h3>修改个人信息</h3>
            <form>
                <div class="form-group">
                    <label for="realname">真实姓名</label>
                    <input type="text" id="realname" name="realname" value="张明" required>
                </div>
                <div class="form-group">
                    <label for="phone">联系电话</label>
                    <input type="text" id="phone" name="phone" value="13800138001">
                </div>
                <button type="submit" class="btn btn-warning">保存修改</button>
            </form>
        </div>
    </div>
    
    <script>
        // 表单验证
        document.querySelectorAll('form').forEach(form => {
            form.addEventListener('submit', function(e) {
                e.preventDefault();
                
                if (this.querySelector('#newPassword')) {
                    // 密码修改表单验证
                    const oldPassword = this.querySelector('#oldPassword').value;
                    const newPassword = this.querySelector('#newPassword').value;
                    const confirmPassword = this.querySelector('#confirmPassword').value;
                    
                    if (!oldPassword) {
                        alert('请输入原密码');
                        return;
                    }
                    
                    if (newPassword.length < 6) {
                        alert('新密码长度不能少于6位');
                        return;
                    }
                    
                    if (newPassword !== confirmPassword) {
                        alert('两次输入的新密码不一致');
                        return;
                    }
                    
                    // 模拟密码修改
                    alert('密码修改成功！');
                    this.reset();
                } else {
                    // 个人信息修改表单
                    const realname = this.querySelector('#realname').value;
                    const phone = this.querySelector('#phone').value;
                    
                    if (!realname) {
                        alert('请输入真实姓名');
                        return;
                    }
                    
                    // 模拟信息修改
                    alert('个人信息修改成功！');
                }
            });
        });
    </script>
</body>
</html>