package com.exam.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.exam.common.Result;
import com.exam.entity.News;
import com.exam.service.NewsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * 资讯管理控制器
 * 对应数据库表：exam_info
 */
@RestController
@RequestMapping("/api/news")
@CrossOrigin
public class NewsController {

    @Autowired
    private NewsService newsService;

    /**
     * 获取资讯列表（不分页）
     */
    @GetMapping("/list")
    public Result<Page<News>> list(@RequestParam(defaultValue = "1") Integer current,
                                    @RequestParam(defaultValue = "10") Integer size) {
        try {
            Page<News> page = new Page<>(current, size);
            LambdaQueryWrapper<News> wrapper = new LambdaQueryWrapper<>();
            wrapper.orderByDesc(News::getCreatedAt);
            Page<News> result = newsService.page(page, wrapper);
            return Result.success(result);
        } catch (Exception e) {
            e.printStackTrace();
            return Result.error("获取资讯列表失败：" + e.getMessage());
        }
    }

    /**
     * 分页查询资讯
     */
    @GetMapping("/page")
    public Result<Page<News>> page(@RequestParam(defaultValue = "1") Integer current,
                                    @RequestParam(defaultValue = "10") Integer size,
                                    @RequestParam(required = false) String title) {
        try {
            Page<News> page = new Page<>(current, size);
            LambdaQueryWrapper<News> wrapper = new LambdaQueryWrapper<>();
            
            // 标题模糊查询
            if (title != null && !title.trim().isEmpty()) {
                wrapper.like(News::getTitle, title.trim());
            }
            
            // 按创建时间倒序
            wrapper.orderByDesc(News::getCreatedAt);
            
            Page<News> result = newsService.page(page, wrapper);
            return Result.success(result);
        } catch (Exception e) {
            return Result.error("查询资讯失败：" + e.getMessage());
        }
    }

    /**
     * 根据ID获取资讯详情
     */
    @GetMapping("/{id}")
    public Result<News> getById(@PathVariable Long id) {
        try {
            News news = newsService.getById(id);
            if (news == null) {
                return Result.error("资讯不存在");
            }
            return Result.success(news);
        } catch (Exception e) {
            return Result.error("获取资讯详情失败：" + e.getMessage());
        }
    }

    /**
     * 新增资讯
     */
    @PostMapping
    public Result<News> save(@RequestBody News news) {
        try {
            // 验证必填字段
            if (news.getTitle() == null || news.getTitle().trim().isEmpty()) {
                return Result.error("标题不能为空");
            }
            if (news.getContent() == null || news.getContent().trim().isEmpty()) {
                return Result.error("内容不能为空");
            }
            
            boolean success = newsService.save(news);
            if (success) {
                return Result.success(news);
            } else {
                return Result.error("保存失败");
            }
        } catch (Exception e) {
            return Result.error("新增资讯失败：" + e.getMessage());
        }
    }

    /**
     * 删除资讯
     */
    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        try {
            // 验证资讯是否存在
            News news = newsService.getById(id);
            if (news == null) {
                return Result.error("资讯不存在");
            }

            boolean success = newsService.removeById(id);
            if (success) {
                return Result.success();
            } else {
                return Result.error("删除失败");
            }
        } catch (Exception e) {
            return Result.error("删除资讯失败：" + e.getMessage());
        }
    }

    /**
     * 更新资讯
     */
    @PutMapping
    public Result<News> update(@RequestBody News news) {
        try {
            if (news.getId() == null) {
                return Result.error("资讯ID不能为空");
            }
            
            // 验证资讯是否存在
            News existNews = newsService.getById(news.getId());
            if (existNews == null) {
                return Result.error("资讯不存在");
            }
            
            // 验证必填字段
            if (news.getTitle() == null || news.getTitle().trim().isEmpty()) {
                return Result.error("标题不能为空");
            }
            if (news.getContent() == null || news.getContent().trim().isEmpty()) {
                return Result.error("内容不能为空");
            }
            
            boolean success = newsService.updateById(news);
            if (success) {
                return Result.success(news);
            } else {
                return Result.error("更新失败");
            }
        } catch (Exception e) {
            return Result.error("更新资讯失败：" + e.getMessage());
        }
    }


}
