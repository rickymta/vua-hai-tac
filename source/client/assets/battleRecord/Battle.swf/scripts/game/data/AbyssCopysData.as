package game.data
{
   public class AbyssCopysData
   {
      
      public var id:int;
      
      public var name:String;
      
      public var level:int;
      
      public var iconURL:String;
      
      public var bossName:String;
      
      public var bossLevel:String;
      
      public var bossIconURL:String;
      
      public var bossInfo:String;
      
      public var rewardGoods:Vector.<Vector.<int>>;
      
      public var rewardExperience:int;
      
      public var rewardBelly:int;
      
      public var dropGoods:Array;
      
      public var state:int;
      
      public var tip:String;
      
      public var teamLimit:Array;
      
      public var maxPlayerNum:int;
      
      public var townID:int;
      
      public function AbyssCopysData()
      {
         super();
      }
   }
}

