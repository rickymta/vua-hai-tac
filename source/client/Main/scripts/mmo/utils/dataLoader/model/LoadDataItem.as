package mmo.utils.dataLoader.model
{
   public class LoadDataItem
   {
      
      public static var pri_veryLow:int = -100;
      
      public static var pri_low:int = -50;
      
      public static var pri_normal:int = 0;
      
      public static var pri_hight:int = 50;
      
      public static var pri_veryHight:int = 100;
      
      public var parameter:*;
      
      public var urlArr:Array;
      
      public var fnComplete:Function;
      
      public var fnLoading:Function;
      
      public var fnLoadError:Function;
      
      public var fnStartLoad:Function;
      
      public var priority:int;
      
      public var maxTry:int;
      
      public var maxConnect:int;
      
      public function LoadDataItem()
      {
         super();
      }
      
      public function clear() : *
      {
         this.urlArr = null;
         this.fnComplete = null;
         this.fnLoading = null;
         this.fnLoadError = null;
         this.fnStartLoad = null;
         this.parameter = null;
      }
   }
}

