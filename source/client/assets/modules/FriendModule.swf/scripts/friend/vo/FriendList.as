package friend.vo
{
   public class FriendList
   {
      
      private var _friendList:Array;
      
      private var _blackList:Array;
      
      public function FriendList()
      {
         super();
      }
      
      public function get blackList() : Array
      {
         return this._blackList;
      }
      
      public function set blackList(param1:Array) : void
      {
         this._blackList = param1;
         this._blackList.sortOn(["status","fuid"],Array.NUMERIC);
      }
      
      public function get friendList() : Array
      {
         return this._friendList;
      }
      
      public function set friendList(param1:Array) : void
      {
         this._friendList = param1;
         this._friendList.sortOn(["status","fuid"],Array.NUMERIC);
      }
   }
}

