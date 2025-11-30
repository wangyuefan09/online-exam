package com.exam.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("questions")
public class Question {
    @TableId(type = IdType.AUTO)
    private Long id;
    
    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    
    @TableField("paper_id")
    private Long paperId;
    
    @TableField("question_name")
    private String questionName;
    
    private String options;
    private Long score;
    private String answer;
    private String analysis;
    private Integer type;
    private Integer sequence;
}
