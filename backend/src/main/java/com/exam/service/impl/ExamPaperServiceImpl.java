package com.exam.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.exam.entity.ExamPaper;
import com.exam.mapper.ExamPaperMapper;
import com.exam.service.ExamPaperService;
import org.springframework.stereotype.Service;

@Service
public class ExamPaperServiceImpl extends ServiceImpl<ExamPaperMapper, ExamPaper> implements ExamPaperService {
}
