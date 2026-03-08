package com.softicecream.mail;

import java.io.*;

public class DriveSize {
   private long totalSize;
   private long useSize;
   private long freeSize;
   public DriveSize() {
      totalSize=1024*1024*1024*1; // 전체용량
   }
   
   public long getTotalSize() {
      return totalSize;
   }

   public void setTotalSize(long totalSize) {
      this.totalSize = totalSize;
   }

   public long getUseSize() {
      return useSize;
   }

   public void setUseSize(long useSize) {
      this.useSize = useSize;
   }

   public long getFreeSize() {
      return freeSize;
   }

   public void setFreeSize(long freeSize) {
      this.freeSize = freeSize;
   }
   public void userFolderExist(File f) {
      if (!f.exists()) {
         f.mkdir();
      }
      useSize = 0;
      DriveSizeOfuseSize(f);
      freeSize = totalSize - useSize;
   }
   /** 사용 용량 계산 메서드**/
   public long DriveSizeOfuseSize(File f) {
      File[] files = f.listFiles();
      
      for(int i=0; i<files.length; i++) {
         if(files[i].isFile()) {
            useSize += files[i].length();
         }
         else {
            DriveSizeOfuseSize(files[i]);
         }
      }
      return useSize;
   }
}
