package com.exam.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.exam.entity.Admin;

public interface AdminService extends IService<Admin> {
    Admin login(String userName, String password);
}
