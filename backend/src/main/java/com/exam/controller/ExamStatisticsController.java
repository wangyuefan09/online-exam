package com.exam.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.exam.common.Result;
import com.exam.entity.ExamStatistics;
import com.exam.service.ExamStatisticsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 考试统计控制器
 * 对应数据库表：exam_statistics
 */
@RestController
@RequestMapping("/api/statistics")
@CrossOrigin
public class ExamStatisticsController {

    @Autowired
    private ExamStatisticsService examStatisticsService;

    /**
     * 分页查询考试统计
     */
    @GetMapping("/page")
    public Result<Page<ExamStatistics>> page(
            @RequestParam(defaultValue = "1") Integer current,
            @RequestParam(defaultValue = "10") Integer size,
            @RequestParam(required = false) String subject,
            @RequestParam(required = false) String paper) {
        try {
            Page<ExamStatistics> page = new Page<>(current, size);
            LambdaQueryWrapper<ExamStatistics> wrapper = new LambdaQueryWrapper<>();
            
            // 科目模糊查询
            if (subject != null && !subject.trim().isEmpty()) {
                wrapper.like(ExamStatistics::getSubject, subject.trim());
            }
            
            // 试卷模糊查询
            if (paper != null && !paper.trim().isEmpty()) {
                wrapper.like(ExamStatistics::getPaper, paper.trim());
            }
            
            // 按创建时间倒序
            wrapper.orderByDesc(ExamStatistics::getCreatedAt);
            
            Page<ExamStatistics> result = examStatisticsService.page(page, wrapper);
            return Result.success(result);
        } catch (Exception e) {
            return Result.error("查询考试统计失败：" + e.getMessage());
        }
    }

    /**
     * 更新统计数据
     */
    @PutMapping
    public Result<ExamStatistics> update(@RequestBody ExamStatistics statistics) {
        try {
            if (statistics.getId() == null) {
                return Result.error("统计ID不能为空");
            }

            // 验证统计数据是否存在
            ExamStatistics existStatistics = examStatisticsService.getById(statistics.getId());
            if (existStatistics == null) {
                return Result.error("统计数据不存在");
            }

            // 验证必填字段
            if (statistics.getSubject() == null || statistics.getSubject().trim().isEmpty()) {
                return Result.error("科目不能为空");
            }
            if (statistics.getPaper() == null || statistics.getPaper().trim().isEmpty()) {
                return Result.error("试卷名称不能为空");
            }

            boolean success = examStatisticsService.updateById(statistics);
            if (success) {
                return Result.success(statistics);
            } else {
                return Result.error("更新失败");
            }
        } catch (Exception e) {

            return Result.error("更新统计数据失败：" + e.getMessage());
        }
    }


    /**
     * 新增统计数据
     */
    @PostMapping
    public Result<ExamStatistics> save(@RequestBody ExamStatistics statistics) {
        try {
            // 验证必填字段
            if (statistics.getSubject() == null || statistics.getSubject().trim().isEmpty()) {
                return Result.error("科目不能为空");
            }
            if (statistics.getPaper() == null || statistics.getPaper().trim().isEmpty()) {
                return Result.error("试卷名称不能为空");
            }
            if (statistics.getQuestion() == null || statistics.getQuestion().trim().isEmpty()) {
                return Result.error("题目不能为空");
            }

            boolean success = examStatisticsService.save(statistics);
            if (success) {
                return Result.success(statistics);
            } else {
                return Result.error("保存失败");
            }
        } catch (Exception e) {

            return Result.error("新增统计数据失败：" + e.getMessage());
        }
    }

    /**
     * 删除统计数据
     */
    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        try {
            // 验证统计数据是否存在
            ExamStatistics statistics = examStatisticsService.getById(id);
            if (statistics == null) {
                return Result.error("统计数据不存在");
            }

            boolean success = examStatisticsService.removeById(id);
            if (success) {
                return Result.success();
            } else {
                return Result.error("删除失败");
            }
        } catch (Exception e) {

            return Result.error("删除统计数据失败：" + e.getMessage());
        }
    }

    /**
     * 获取所有统计数据（不分页）
     */
    @GetMapping("/list")
    public Result<List<ExamStatistics>> list(
            @RequestParam(required = false) String subject,
            @RequestParam(required = false) String paper) {
        try {
            LambdaQueryWrapper<ExamStatistics> wrapper = new LambdaQueryWrapper<>();
            
            if (subject != null && !subject.trim().isEmpty()) {
                wrapper.like(ExamStatistics::getSubject, subject.trim());
            }
            
            if (paper != null && !paper.trim().isEmpty()) {
                wrapper.like(ExamStatistics::getPaper, paper.trim());
            }
            
            wrapper.orderByDesc(ExamStatistics::getCreatedAt);
            
            List<ExamStatistics> list = examStatisticsService.list(wrapper);
            return Result.success(list);
        } catch (Exception e) {
            return Result.error("获取统计列表失败：" + e.getMessage());
        }
    }

    /**
     * 根据ID获取统计详情
     */
    @GetMapping("/{id}")
    public Result<ExamStatistics> getById(@PathVariable Long id) {
        try {
            ExamStatistics statistics = examStatisticsService.getById(id);
            if (statistics == null) {
                return Result.error("统计数据不存在");
            }
            return Result.success(statistics);
        } catch (Exception e) {
            return Result.error("获取统计详情失败：" + e.getMessage());
        }
    }


    /**
     * 按科目统计
     */
    @GetMapping("/by-subject")
    public Result<List<ExamStatistics>> getBySubject(@RequestParam String subject) {
        try {
            LambdaQueryWrapper<ExamStatistics> wrapper = new LambdaQueryWrapper<>();
            wrapper.eq(ExamStatistics::getSubject, subject);
            wrapper.orderByDesc(ExamStatistics::getCreatedAt);
            
            List<ExamStatistics> list = examStatisticsService.list(wrapper);
            return Result.success(list);
        } catch (Exception e) {

            return Result.error("按科目统计失败：" + e.getMessage());
        }
    }

    /**
     * 按试卷统计
     */
    @GetMapping("/by-paper")
    public Result<List<ExamStatistics>> getByPaper(@RequestParam String paper) {
        try {
            LambdaQueryWrapper<ExamStatistics> wrapper = new LambdaQueryWrapper<>();
            wrapper.eq(ExamStatistics::getPaper, paper);
            wrapper.orderByDesc(ExamStatistics::getCreatedAt);
            
            List<ExamStatistics> list = examStatisticsService.list(wrapper);
            return Result.success(list);
        } catch (Exception e) {

            return Result.error("按试卷统计失败：" + e.getMessage());
        }
    }

    /**
     * 批量删除
     */
    @DeleteMapping("/batch")
    public Result<Void> deleteBatch(@RequestBody List<Long> ids) {
        try {
            if (ids == null || ids.isEmpty()) {
                return Result.error("请选择要删除的数据");
            }
            
            boolean success = examStatisticsService.removeByIds(ids);
            if (success) {
                return Result.success();
            } else {
                return Result.error("批量删除失败");
            }
        } catch (Exception e) {

            return Result.error("批量删除失败：" + e.getMessage());
        }
    }
}
