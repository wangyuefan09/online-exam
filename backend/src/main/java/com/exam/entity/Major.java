package com.exam.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("majors")
public class Major {
    @TableId(type = IdType.AUTO)
    private Long id;
    
    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    
    @TableField("major_name")
    private String majorName;
    
    @TableField("`describe`")
    private String describe;
    
    private String type;
}
