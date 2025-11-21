package kr.or.ddit.pharmacist.pharmHome.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.pharmacist.pharmHome.mapper.IPharmHomeMapper;
import kr.or.ddit.vo.BcncVO;

@Service
public class PharmHomeServiceImpl implements IPharmHomeService{
	
	@Autowired
	private IPharmHomeMapper iPharmHomeMapper;

	@Override
	public BcncVO getBcncVO(int userNo) {
		return iPharmHomeMapper.getBcncVO(userNo);
	}
	
	
}
