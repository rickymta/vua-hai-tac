package warena.model.toplist
{
   import game.modules.user.UserBaseInfoGroup;
   
   public class ArenaLuckListModel
   {
      
      private var _currentList:Vector.<ArenaLuckListItemModel>;
      
      private var _lastList:Vector.<ArenaLuckListItemModel>;
      
      private var _data:Object;
      
      private const TAG_CURRENT:String = "current";
      
      private const TAG_LAST:String = "last";
      
      public function ArenaLuckListModel()
      {
         super();
         this._currentList = new Vector.<ArenaLuckListItemModel>();
         this._lastList = new Vector.<ArenaLuckListItemModel>();
      }
      
      private function prase() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         var _loc5_:ArenaLuckListItemModel = null;
         var _loc6_:ArenaLuckListItemModel = null;
         this._currentList.length = 0;
         this._lastList.length = 0;
         if(this._data != null)
         {
            _loc1_ = this._data[this.TAG_CURRENT] as Array;
            _loc2_ = this._data[this.TAG_LAST] as Array;
            _loc3_ = 0;
            _loc4_ = int(_loc1_.length);
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               _loc5_ = new ArenaLuckListItemModel();
               _loc5_.data = _loc1_[_loc3_];
               if(_loc5_.uid > 0 && _loc5_.nameOfPlayer != null && _loc5_.nameOfPlayer != "")
               {
                  UserBaseInfoGroup.instance.addUserBaseInfo(_loc5_.uid,_loc5_.nameOfPlayer);
               }
               this._currentList.push(_loc5_);
               _loc3_++;
            }
            _loc4_ = int(_loc2_.length);
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               _loc6_ = new ArenaLuckListItemModel();
               _loc6_.data = _loc2_[_loc3_];
               this._lastList.push(_loc6_);
               _loc3_++;
            }
            this._currentList.sort(this.sortFunction);
            this._lastList.sort(this.sortFunction);
         }
      }
      
      public function isluckPostion(param1:uint) : Boolean
      {
         var _loc2_:int = int(this._currentList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(uint(this._currentList[_loc3_].position) == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      private function sortFunction(param1:ArenaLuckListItemModel, param2:ArenaLuckListItemModel) : int
      {
         var _loc3_:uint = uint(param1.gold) * 10000 + 10000 - uint(param1.position);
         var _loc4_:uint = uint(param2.gold) * 10000 + 10000 - uint(param2.position);
         if(_loc3_ > _loc4_)
         {
            return -1;
         }
         return 1;
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function set data(param1:Object) : void
      {
         this._data = param1;
         this.prase();
      }
      
      public function get currentList() : Vector.<ArenaLuckListItemModel>
      {
         return this._currentList;
      }
      
      public function get lastList() : Vector.<ArenaLuckListItemModel>
      {
         return this._lastList;
      }
   }
}

