package com.exam.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.exam.common.Result;
import com.exam.entity.ExamScore;
import com.exam.service.ExamScoreService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/score")
public class ExamScoreController {

    @Autowired
    private ExamScoreService examScoreService;

    @GetMapping("/page")
    public Result<Page<ExamScore>> page(@RequestParam(defaultValue = "1") Integer current,
                                         @RequestParam(defaultValue = "10") Integer size,
                                         @RequestParam(required = false) String studentId,
                                         @RequestParam(required = false) String subject) {
        Page<ExamScore> page = new Page<>(current, size);
        LambdaQueryWrapper<ExamScore> wrapper = new LambdaQueryWrapper<>();
        
        if (studentId != null && !studentId.isEmpty()) {
            wrapper.eq(ExamScore::getStudentId, studentId);
        }
        if (subject != null && !subject.isEmpty()) {
            wrapper.eq(ExamScore::getSubject, subject);
        }
        
        wrapper.orderByDesc(ExamScore::getCreatedAt);
        return Result.success(examScoreService.page(page, wrapper));
    }

    @GetMapping("/{id}")
    public Result<ExamScore> getById(@PathVariable Long id) {
        return Result.success(examScoreService.getById(id));
    }

    @PostMapping
    public Result<ExamScore> save(@RequestBody ExamScore score) {
        examScoreService.save(score);
        return Result.success(score);
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        examScoreService.removeById(id);
        return Result.success();
    }
}
