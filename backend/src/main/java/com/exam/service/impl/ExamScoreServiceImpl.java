package com.exam.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.exam.entity.ExamScore;
import com.exam.mapper.ExamScoreMapper;
import com.exam.service.ExamScoreService;
import org.springframework.stereotype.Service;

@Service
public class ExamScoreServiceImpl extends ServiceImpl<ExamScoreMapper, ExamScore> implements ExamScoreService {
}
