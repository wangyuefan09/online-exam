package com.exam.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.exam.entity.ExamStatistics;
import org.apache.ibatis.annotations.Mapper;

/**
 * 考试统计Mapper接口
 */
@Mapper
public interface ExamStatisticsMapper extends BaseMapper<ExamStatistics> {
}
