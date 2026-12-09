package warena.model
{
   import game.modules.user.UserBaseInfoGroup;
   
   public class PlayerChallengeListOfArena
   {
      
      private var _protypedata:Array;
      
      private var _list:Vector.<ArenaFighterModel>;
      
      public function PlayerChallengeListOfArena()
      {
         super();
         this._list = new Vector.<ArenaFighterModel>();
      }
      
      public function set protypedata(param1:Array) : void
      {
         this._list.length = 0;
         this._protypedata = param1;
         this.prase();
      }
      
      private function prase() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:ArenaFighterModel = null;
         if(this._protypedata != null)
         {
            _loc1_ = int(this._protypedata.length);
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               _loc3_ = new ArenaFighterModel();
               _loc3_.protypedata = this._protypedata[_loc2_];
               UserBaseInfoGroup.instance.addUserBaseInfo(_loc3_.id,_loc3_.name);
               this._list.push(_loc3_);
               _loc2_++;
            }
            this._list.sort(this.sortFunction);
         }
      }
      
      public function sortFunction(param1:ArenaFighterModel, param2:ArenaFighterModel) : int
      {
         if(int(param1.position) > int(param2.position))
         {
            return -1;
         }
         return 1;
      }
      
      public function get list() : Vector.<ArenaFighterModel>
      {
         return this._list;
      }
   }
}

