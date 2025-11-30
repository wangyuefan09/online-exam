package com.exam.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.exam.common.Result;
import com.exam.entity.ExamRecord;
import com.exam.service.ExamRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/record")
public class ExamRecordController {

    @Autowired
    private ExamRecordService examRecordService;

    @GetMapping("/page")
    public Result<Page<ExamRecord>> page(@RequestParam(defaultValue = "1") Integer current,
                                          @RequestParam(defaultValue = "10") Integer size,
                                          @RequestParam(required = false) Long userId,
                                          @RequestParam(required = false) Long paperId) {
        Page<ExamRecord> page = new Page<>(current, size);
        LambdaQueryWrapper<ExamRecord> wrapper = new LambdaQueryWrapper<>();
        
        if (userId != null) {
            wrapper.eq(ExamRecord::getUserId, userId);
        }
        if (paperId != null) {
            wrapper.eq(ExamRecord::getPaperId, paperId);
        }
        
        wrapper.orderByDesc(ExamRecord::getCreatedAt);
        return Result.success(examRecordService.page(page, wrapper));
    }

    @GetMapping("/{id}")
    public Result<ExamRecord> getById(@PathVariable Long id) {
        return Result.success(examRecordService.getById(id));
    }

    @PostMapping
    public Result<ExamRecord> save(@RequestBody ExamRecord record) {
        examRecordService.save(record);
        return Result.success(record);
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        examRecordService.removeById(id);
        return Result.success();
    }
}
