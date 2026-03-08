package com.softicecream.security;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class JavaDataSequrModule {

	public static String getSHA256(String data) {
		try {
			// 1. 암호화 도구 구입
			MessageDigest md = MessageDigest.getInstance("SHA-256");
			// 2. 암호화 할 데이터 갱신
			md.update(data.getBytes());
			byte bytes[] = md.digest();
			
			StringBuffer sb = new StringBuffer();
			for(byte temp : bytes) {
				sb.append(String.format("%02x",temp));
			}
			return sb.toString();
		}catch(NoSuchAlgorithmException e) {
			e.printStackTrace();
			return null;
		}
	}
	
}
