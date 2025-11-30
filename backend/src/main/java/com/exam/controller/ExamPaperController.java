package com.exam.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.exam.common.Result;
import com.exam.entity.ExamPaper;
import com.exam.service.ExamPaperService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/paper")
public class ExamPaperController {

    @Autowired
    private ExamPaperService examPaperService;

    @GetMapping("/page")
    public Result<Page<ExamPaper>> page(@RequestParam(defaultValue = "1") Integer current,
                                         @RequestParam(defaultValue = "10") Integer size,
                                         @RequestParam(required = false) String name,
                                         @RequestParam(required = false) Integer status) {
        Page<ExamPaper> page = new Page<>(current, size);
        LambdaQueryWrapper<ExamPaper> wrapper = new LambdaQueryWrapper<>();
        
        if (name != null && !name.isEmpty()) {
            wrapper.like(ExamPaper::getName, name);
        }
        if (status != null) {
            wrapper.eq(ExamPaper::getStatus, status);
        }
        
        wrapper.orderByDesc(ExamPaper::getCreatedAt);
        return Result.success(examPaperService.page(page, wrapper));
    }

    @GetMapping("/{id}")
    public Result<ExamPaper> getById(@PathVariable Long id) {
        return Result.success(examPaperService.getById(id));
    }

    @PostMapping
    public Result<ExamPaper> save(@RequestBody ExamPaper paper) {
        examPaperService.save(paper);
        return Result.success(paper);
    }

    @PutMapping
    public Result<ExamPaper> update(@RequestBody ExamPaper paper) {
        examPaperService.updateById(paper);
        return Result.success(paper);
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        examPaperService.removeById(id);
        return Result.success();
    }

    @PutMapping("/{id}/status")
    public Result<Void> updateStatus(@PathVariable Long id, @RequestParam Integer status) {
        ExamPaper paper = new ExamPaper();
        paper.setId(id);
        paper.setStatus(status);
        examPaperService.updateById(paper);
        return Result.success();
    }
}
