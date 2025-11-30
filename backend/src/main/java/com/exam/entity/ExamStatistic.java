package com.exam.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("exam_statistics")
public class ExamStatistic {
    @TableId(type = IdType.AUTO)
    private Long id;
    
    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    
    private String subject;
    private String paper;
    private String question;
    
    @TableField("pass_rate")
    private String passRate;
    
    @TableField("exam_count")
    private String examCount;
}
