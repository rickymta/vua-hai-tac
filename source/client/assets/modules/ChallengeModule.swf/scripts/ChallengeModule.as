package
{
   import challenge.mvc.command.ChallengeBattleCommand;
   import challenge.mvc.proxy.ChallengeProxy;
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class ChallengeModule extends Sprite implements IModule
   {
      
      public function ChallengeModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerMultiCommand(ChallengeBattleCommand,NoticeConst.CS_CHALLENGE_GETFIGHTINFO,NoticeConst.CS_CHALLENGE_ENTER,NoticeConst.CS_CHALLENGE_LEAVE,NoticeConst.CS_CHALLENGE_CLEARCD,NoticeConst.CS_CHALLENGE_SIGNUP,NoticeConst.CS_CHALLENGE_CHALLENGE,NoticeConst.CS_CHALLENGE_CHEER,NoticeConst.CS_CHALLENGE_GETUSEROLYMPICINFO);
         AppFacade.instance.registerProxy(new ChallengeProxy());
      }
      
      public function dispose() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_CHALLENGE_GETFIGHTINFO,NoticeConst.CS_CHALLENGE_ENTER,NoticeConst.CS_CHALLENGE_LEAVE,NoticeConst.CS_CHALLENGE_CLEARCD,NoticeConst.CS_CHALLENGE_SIGNUP,NoticeConst.CS_CHALLENGE_CHALLENGE,NoticeConst.CS_CHALLENGE_CHEER,NoticeConst.CS_CHALLENGE_GETUSEROLYMPICINFO);
         AppFacade.instance.removeProxy(ChallengeProxy.NAME);
      }
   }
}

