package com.exam.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.exam.entity.ExamStatistics;
import com.exam.mapper.ExamStatisticsMapper;
import com.exam.service.ExamStatisticsService;
import org.springframework.stereotype.Service;

/**
 * 考试统计服务实现类
 */
@Service
public class ExamStatisticsServiceImpl extends ServiceImpl<ExamStatisticsMapper, ExamStatistics> 
        implements ExamStatisticsService {
}
