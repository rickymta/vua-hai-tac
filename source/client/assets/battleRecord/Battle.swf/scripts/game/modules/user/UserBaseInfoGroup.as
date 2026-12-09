package game.modules.user
{
   import util.TwoWayDictionary;
   
   public class UserBaseInfoGroup
   {
      
      private static var _instance:UserBaseInfoGroup;
      
      private var twoDic:TwoWayDictionary;
      
      public function UserBaseInfoGroup()
      {
         super();
         this.twoDic = TwoWayDictionary.getInstance("userIDAndName");
      }
      
      public static function get instance() : UserBaseInfoGroup
      {
         _instance = _instance || new UserBaseInfoGroup();
         return _instance;
      }
      
      public function addUserBaseInfo(param1:int, param2:String) : void
      {
         this.twoDic.creat2WayLink(param1,param2);
      }
      
      public function getUNameByUID(param1:int) : String
      {
         var _loc2_:Object = this.twoDic.getObject(param1);
         return _loc2_ ? _loc2_.toString() : "";
      }
      
      public function getUIDByUName(param1:String) : int
      {
         return int(this.twoDic.getObject(param1)) || 0;
      }
   }
}

