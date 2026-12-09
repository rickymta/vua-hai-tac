package warena.model.history
{
   import game.data.MainData;
   import game.modules.user.UserBaseInfoGroup;
   import warena.ArenaBaseControler;
   
   public class PlayerArenaChallengeHistoryListModel extends ArenaBaseControler
   {
      
      private var _data:Array;
      
      private var _historyList:Vector.<OneBattleHistoryModel>;
      
      private const TAG_ATTACK_NAME:String = "attack_name";
      
      private const TAG_ATTACK_POSITION:String = "attack_position";
      
      private const TAG_ATTACK_REPLAY:String = "attack_name";
      
      private const TAG_ATTACK_RES:String = "attack_res";
      
      private const TAG_ATTACK_TIME:String = "attack_time";
      
      private const TAG_ATTACK_UID:String = "attack_uid";
      
      private const TAG_DEFEND_NAME:String = "defend_name";
      
      private const TAG_DEFEND_POSITION:String = "defend_position";
      
      private const TAG_DEFEND_UID:String = "defend_uid";
      
      public function PlayerArenaChallengeHistoryListModel()
      {
         super();
         this._historyList = new Vector.<OneBattleHistoryModel>();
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
      
      public function addHistory(param1:Object) : void
      {
         if(this._data == null)
         {
            this._data = [];
         }
         var _loc2_:OneBattleHistoryModel = new OneBattleHistoryModel();
         _loc2_.data = param1;
         this._historyList.push(_loc2_);
         this._historyList.sort(this.sortFunction);
      }
      
      private function sortFunction(param1:OneBattleHistoryModel, param2:OneBattleHistoryModel) : int
      {
         if(param1.time > param2.time)
         {
            return -1;
         }
         return 1;
      }
      
      private function prase() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:OneBattleHistoryModel = null;
         this._historyList.length = 0;
         if(this._data)
         {
            _loc1_ = int(this._data.length);
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               _loc3_ = new OneBattleHistoryModel();
               _loc3_.data = this._data[_loc2_];
               if(_loc3_.attackid != MainData.getInstance().groupData.roleModle.hid && _loc3_.attackid > 0 && _loc3_.attackName != null && _loc3_.attackName != "")
               {
                  UserBaseInfoGroup.instance.addUserBaseInfo(_loc3_.attackid,_loc3_.attackName);
               }
               if(_loc3_.defendid != MainData.getInstance().groupData.roleModle.hid && _loc3_.defendid > 0 && _loc3_.defendName != null && _loc3_.defendName != "")
               {
                  UserBaseInfoGroup.instance.addUserBaseInfo(_loc3_.defendid,_loc3_.defendName);
               }
               this._historyList.push(_loc3_);
               _loc2_++;
            }
            this._historyList.sort(this.sortFunction);
         }
      }
      
      public function get historyList() : Vector.<OneBattleHistoryModel>
      {
         return this._historyList;
      }
   }
}

