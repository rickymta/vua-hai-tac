package ordeal.mvc.data
{
   import game.manager.XmlManager;
   
   public class MonsterInfo
   {
      
      public var rewardList:Vector.<RewardData>;
      
      public var monsterList:Vector.<MonsterData>;
      
      public var index:int;
      
      public function MonsterInfo(param1:String, param2:int)
      {
         super();
         this.index = param2;
         this.resloveData(param1);
         this.resloveMonster();
      }
      
      private function resloveData(param1:String) : void
      {
         var _loc4_:RewardData = null;
         this.rewardList = new Vector.<RewardData>();
         var _loc2_:Array = param1.split(",");
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = new RewardData(_loc2_[_loc3_]);
            this.rewardList.push(_loc4_);
            _loc3_++;
         }
      }
      
      private function resloveMonster() : void
      {
         var _loc2_:XML = null;
         var _loc3_:MonsterData = null;
         this.monsterList = new Vector.<MonsterData>();
         var _loc1_:XMLList = XmlManager.pertner_team.mountain_second_team;
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_.@sort == this.index)
            {
               _loc3_ = new MonsterData(_loc2_);
               this.monsterList.push(_loc3_);
            }
         }
      }
   }
}

