package warena.model.toplist
{
   import game.modules.user.UserBaseInfoGroup;
   
   public class ArenaTopListModel
   {
      
      private var _data:Array;
      
      private var _toplist:Vector.<ArenaTopItemModel>;
      
      public function ArenaTopListModel()
      {
         super();
         this._toplist = new Vector.<ArenaTopItemModel>();
      }
      
      private function prase() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:ArenaTopItemModel = null;
         this._toplist.length = 0;
         if(this._data != null)
         {
            _loc1_ = int(this._data.length);
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               _loc3_ = new ArenaTopItemModel();
               _loc3_.data = this._data[_loc2_];
               if(_loc3_.uid > 0 && _loc3_.name != null && _loc3_.name != "")
               {
                  UserBaseInfoGroup.instance.addUserBaseInfo(_loc3_.uid,_loc3_.name);
               }
               this._toplist.push(_loc3_);
               _loc2_++;
            }
         }
      }
      
      public function get data() : Array
      {
         return this._data;
      }
      
      public function set data(param1:Array) : void
      {
         this._data = param1;
         this.prase();
      }
      
      public function get toplist() : Vector.<ArenaTopItemModel>
      {
         return this._toplist;
      }
   }
}

