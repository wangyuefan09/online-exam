package com.exam.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("exam_records")
public class ExamRecord {
    @TableId(type = IdType.AUTO)
    private Long id;
    
    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
    
    @TableField("user_id")
    private Long userId;
    
    @TableField("user_name")
    private String userName;
    
    @TableField("paper_id")
    private Long paperId;
    
    @TableField("question_id")
    private Long questionId;
    
    private String options;
    private Long score;
    private String answer;
    private String analysis;
    
    @TableField("my_score")
    private Integer myScore;
    
    @TableField("my_answer")
    private String myAnswer;
}
