package game.data.friend
{
   import game.data.BindableData;
   import game.data.MainData;
   import game.net.NetConst;
   
   public class FriendData extends BindableData
   {
      
      private var _friendList:Array;
      
      private var _blackList:Array;
      
      public function FriendData()
      {
         this.friendList = [];
         this.blackList = [];
         super();
      }
      
      public function get friendList() : Array
      {
         return this._friendList;
      }
      
      public function set friendList(param1:Array) : void
      {
         this._friendList = param1;
      }
      
      public function get blackList() : Array
      {
         return this._blackList;
      }
      
      public function set blackList(param1:Array) : void
      {
         this._blackList = param1;
      }
      
      public function inBlackList(param1:int) : Boolean
      {
         var _loc2_:* = undefined;
         for each(_loc2_ in this._blackList)
         {
            if(_loc2_.fuid == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_FRIENDLIST;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         MainData.getInstance().friendData.friendList = _loc2_;
         MainData.getInstance().friendData.blackList = _loc3_;
         var _loc4_:int = int(param1.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            if(param1[_loc5_].friend_type == 1)
            {
               _loc2_[_loc2_.length] = param1[_loc5_];
            }
            else
            {
               _loc3_[_loc3_.length] = param1[_loc5_];
            }
            _loc5_ += 1;
         }
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [8];
      }
   }
}

