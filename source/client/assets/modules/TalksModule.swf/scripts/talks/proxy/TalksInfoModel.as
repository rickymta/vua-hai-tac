package talks.proxy
{
   public class TalksInfoModel
   {
      
      private static var _instance:TalksInfoModel = null;
      
      public var talkTimes:int = 0;
      
      public var refreshTimes:int = 0;
      
      public var openFreeMode:Boolean = false;
      
      public var talkEventMap:Object = new Object();
      
      public function TalksInfoModel()
      {
         super();
      }
      
      public static function get instance() : TalksInfoModel
      {
         return _instance = _instance || new TalksInfoModel();
      }
   }
}

