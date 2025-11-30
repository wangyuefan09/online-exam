package com.exam.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("users")
public class User {
    @TableId(type = IdType.AUTO)
    private Long id;
    
    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    
    @TableField("student_id")
    private String studentId;
    
    private String password;
    private String name;
    private Integer gender;
    private String college;
    private String major;
    private String classs;
    
    @TableField("phone_number")
    private String phoneNumber;
    
    @TableField("id_card")
    private String idCard;
    
    private String avator;
}
