package com.exam.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

/**
 * 考试统计实体类
 * 对应数据库表：exam_statistics
 */
@Data
@TableName("exam_statistics")
public class ExamStatistics {
    
    @TableId(type = IdType.AUTO)
    private Long id;
    
    /**
     * 科目
     */
    private String subject;
    
    /**
     * 试卷名称
     */
    private String paper;
    
    /**
     * 题目
     */
    private String question;
    
    /**
     * 通过率
     */
    private String passRate;
    
    /**
     * 考试人数
     */
    private String examCount;
    
    /**
     * 创建时间
     */
    @TableField(value = "created_at", fill = FieldFill.INSERT)
    private LocalDateTime createdAt;
}
