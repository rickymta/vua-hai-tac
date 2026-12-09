package redpaper.friend
{
   public class PaperFriendList
   {
      
      private var _friendList:Array;
      
      public function PaperFriendList()
      {
         super();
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

