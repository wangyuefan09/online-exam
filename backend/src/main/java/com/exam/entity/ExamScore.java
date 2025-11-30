package com.exam.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("exam_scores")
public class ExamScore {
    @TableId(type = IdType.AUTO)
    private Long id;
    
    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    
    private String subject;
    private String paper;
    private Integer score;
    
    @TableField("student_id")
    private String studentId;
    
    @TableField("student_name")
    private String studentName;
    
    @TableField("student_class")
    private String studentClass;
}
