package ordeal.mvc.data
{
   import game.manager.XmlManager;
   
   public class LevelInfo
   {
      
      private static var _instance:LevelInfo;
      
      public static const BELLYFLAG:int = 444000441;
      
      public static const TRIALFLAG:int = 444000442;
      
      public static const MAX_BELLY:Number = 20000000000;
      
      public var levelList:Vector.<MonsterInfo>;
      
      public var level:int = 0;
      
      public var bossStarRewards:Array;
      
      public var pertnerData:PertnerInfo;
      
      public var resetTime:int;
      
      public var totalNum:int;
      
      public function LevelInfo()
      {
         super();
      }
      
      public static function getInstance() : LevelInfo
      {
         if(_instance == null)
         {
            _instance = new LevelInfo();
         }
         return _instance;
      }
      
      public function openLimit() : int
      {
         return XmlManager.pertner_challenge.mountain_second_challenge.@openLimit;
      }
      
      public function tollgate() : int
      {
         return XmlManager.pertner_challenge.mountain_second_challenge.@tollgate;
      }
      
      public function helpInfo() : String
      {
         return XmlManager.pertner_challenge.mountain_second_challenge.@helpInfo;
      }
      
      public function rewardList() : void
      {
         var _loc7_:String = null;
         var _loc8_:MonsterInfo = null;
         var _loc1_:int = this.tollgate();
         this.levelList = new Vector.<MonsterInfo>();
         var _loc2_:XMLList = XmlManager.pertner_challenge.mountain_second_challenge;
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            _loc7_ = _loc2_[0].attribute("stardReward" + (_loc3_ + 1)).toString();
            _loc8_ = new MonsterInfo(_loc7_,_loc3_ + 1);
            this.levelList.push(_loc8_);
            _loc3_++;
         }
         this.bossStarRewards = [];
         var _loc4_:String = XmlManager.pertner_challenge.mountain_second_challenge.@bossStarReward;
         var _loc5_:Array = _loc4_.split(",");
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_.length)
         {
            this.bossStarRewards.push(new RewardData(_loc5_[_loc6_]));
            _loc6_++;
         }
         this.resetTime = XmlManager.pertner_challenge.mountain_second_challenge.@resetTime;
         this.totalNum = XmlManager.pertner_challenge.mountain_second_challenge.@totalNum;
      }
   }
}

