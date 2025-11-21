package kr.or.ddit.pharmacist.pharmPoint.service;

import kr.or.ddit.vo.PharmPointVO;

public interface IPharmPointService {
    public PharmPointVO confirmAndSave(PharmPointVO req, int bcncNo);
    public PharmPointVO callTossConfirm(PharmPointVO vo);
	int getCurrentPoint(int userNo);
}
