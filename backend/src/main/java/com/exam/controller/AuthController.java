package com.exam.controller;

import com.exam.common.Result;
import com.exam.entity.Admin;
import com.exam.entity.User;
import com.exam.service.AdminService;
import com.exam.service.UserService;
import com.exam.utils.JwtUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    @Autowired
    private UserService userService;

    @Autowired
    private AdminService adminService;

    @Autowired
    private JwtUtil jwtUtil;

    @PostMapping("/login")
    public Result<Map<String, Object>> login(@RequestBody Map<String, String> loginData) {
        String username = loginData.get("username");
        String password = loginData.get("password");
        String userType = loginData.get("userType"); // admin 或 student
        
        Map<String, Object> data = new HashMap<>();
        
        if ("admin".equals(userType)) {
            // 管理员登录
            Admin admin = adminService.login(username, password);
            if (admin == null) {
                return Result.error("用户名或密码错误");
            }
            String token = jwtUtil.generateToken(admin.getUserName(), admin.getRole());
            data.put("token", token);
            data.put("user", admin);
            data.put("userType", "admin");
        } else {
            // 学生登录
            User user = userService.login(username, password);
            if (user == null) {
                return Result.error("学号或密码错误");
            }
            String token = jwtUtil.generateToken(user.getStudentId(), "STUDENT");
            data.put("token", token);
            data.put("user", user);
            data.put("userType", "student");
        }
        
        return Result.success(data);
    }

    @PostMapping("/register")
    public Result<User> register(@RequestBody User user) {
        try {
            User newUser = userService.register(user);
            return Result.success(newUser);
        } catch (Exception e) {
            return Result.error("注册失败：" + e.getMessage());
        }
    }
}
