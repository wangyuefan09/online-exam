package com.exam.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("exam_info")
public class News {
    @TableId(type = IdType.AUTO)
    private Long id;
    
    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    
    private String title;
    private String introduction;
    private String image;
    private String content;
}
