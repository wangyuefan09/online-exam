package com.exam.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.exam.common.Result;
import com.exam.entity.Major;
import com.exam.service.MajorService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/major")
public class MajorController {

    @Autowired
    private MajorService majorService;

    @GetMapping("/list")
    public Result<List<Major>> list() {
        return Result.success(majorService.list());
    }

    @GetMapping("/page")
    public Result<Page<Major>> page(@RequestParam(defaultValue = "1") Integer current,
                                     @RequestParam(defaultValue = "10") Integer size,
                                     @RequestParam(required = false) String majorName) {
        Page<Major> page = new Page<>(current, size);
        LambdaQueryWrapper<Major> wrapper = new LambdaQueryWrapper<>();
        
        if (majorName != null && !majorName.isEmpty()) {
            wrapper.like(Major::getMajorName, majorName);
        }
        
        wrapper.orderByDesc(Major::getCreatedAt);
        return Result.success(majorService.page(page, wrapper));
    }

    @PostMapping
    public Result<Major> save(@RequestBody Major major) {
        majorService.save(major);
        return Result.success(major);
    }

    @PutMapping
    public Result<Major> update(@RequestBody Major major) {
        majorService.updateById(major);
        return Result.success(major);
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        majorService.removeById(id);
        return Result.success();
    }
}
