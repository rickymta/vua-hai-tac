package bloodybattlepreparemodule.bloodybattleprepareteam.mvc.model.vo
{
   import bloodybattlepreparemodule.vo.TeamVO;
   
   public class DataVO
   {
      
      public var teams:Vector.<TeamVO>;
      
      public var myTeam:TeamVO;
      
      public var leader:Boolean;
      
      public var wantJoinTeamID:int;
      
      public var teamLimit:Array;
      
      public var maxPlayerNum:int;
      
      public var teamPlayerNumLimit:Vector.<int>;
      
      public var teamPlayerNumLimitTxt:String;
      
      public var teamPlayerNumLimitTip:String;
      
      public var singlePageShowMax:int = 4;
      
      public var totalPages:int = 1;
      
      public var linkViewUser:Array;
      
      public var copyID:int;
      
      public var copyName:String;
      
      public var info:String;
      
      public var clearanceAndStars:String;
      
      public var nowStars:int;
      
      public var receiveMaxTimes:int;
      
      public var receiveAddTimes:String;
      
      public var receiveRemainderTimes:int;
      
      public var receiveTimesBought:int;
      
      public var receiveTimesBuyGold:Vector.<int>;
      
      public var receiveTimesBuyMax:int;
      
      public var receiveTimesCanBuy:int;
      
      public var hidsSingle:Array;
      
      public var hidsMutil:Array;
      
      public function DataVO()
      {
         super();
      }
   }
}

