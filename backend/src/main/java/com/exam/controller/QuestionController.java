package com.exam.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.exam.common.Result;
import com.exam.entity.Question;
import com.exam.service.QuestionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/question")
public class QuestionController {

    @Autowired
    private QuestionService questionService;

    @GetMapping("/page")
    public Result<Page<Question>> page(@RequestParam(defaultValue = "1") Integer current,
                                        @RequestParam(defaultValue = "10") Integer size,
                                        @RequestParam(required = false) Integer type,
                                        @RequestParam(required = false) Long paperId) {
        Page<Question> page = new Page<>(current, size);
        LambdaQueryWrapper<Question> wrapper = new LambdaQueryWrapper<>();
        
        if (type != null) {
            wrapper.eq(Question::getType, type);
        }
        if (paperId != null) {
            wrapper.eq(Question::getPaperId, paperId);
        }
        
        wrapper.orderByDesc(Question::getSequence)
               .orderByDesc(Question::getCreatedAt);
        return Result.success(questionService.page(page, wrapper));
    }

    @PostMapping
    public Result<Question> save(@RequestBody Question question) {
        questionService.save(question);
        return Result.success(question);
    }

    @PutMapping
    public Result<Question> update(@RequestBody Question question) {
        questionService.updateById(question);
        return Result.success(question);
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        questionService.removeById(id);
        return Result.success();
    }

    @GetMapping("/{id}")
    public Result<Question> getById(@PathVariable Long id) {
        return Result.success(questionService.getById(id));
    }
    
    @GetMapping("/paper/{paperId}")
    public Result<java.util.List<Question>> getByPaperId(@PathVariable Long paperId) {
        LambdaQueryWrapper<Question> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(Question::getPaperId, paperId)
               .orderByDesc(Question::getSequence);
        return Result.success(questionService.list(wrapper));
    }
}
