package teamchallengeentermodule.teamchallengeteamoperation.mvc.model.vo
{
   import game.data.AbyssCopysData;
   
   public class DataVO
   {
      
      public var singlePageShowMax:int;
      
      public var totalPages:int = 1;
      
      public var teams:Vector.<TeamVO>;
      
      public var myTeam:TeamVO;
      
      public var leader:Boolean;
      
      public var copyVO:AbyssCopysData;
      
      public var purchasedChallengeTimes:int;
      
      public var canBuyChallengeTimes:int;
      
      public var challengeRemainderTimes:int;
      
      public var exerciseRemainderTimes:int;
      
      public var exerciseTimes:int;
      
      public var buyChallengeTimesGold:int;
      
      public var challengeTimesLimit:int;
      
      public var wantJoinTeamID:int;
      
      public var linkViewUser:Array;
      
      public function DataVO()
      {
         super();
      }
   }
}

