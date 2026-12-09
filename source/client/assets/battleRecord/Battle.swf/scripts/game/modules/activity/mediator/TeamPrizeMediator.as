package game.modules.activity.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.activity.command.ActivityPrizeCommand;
   import game.modules.activity.proxy.ActivityPrizeProxy;
   import game.modules.activity.view.win.prize.TeamChallengePrizeWin;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeamPrizeMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.activity.mediator.TeamPrizeMediator";
      
      private var _prizeWin:TeamChallengePrizeWin;
      
      private var _openType:int;
      
      public function TeamPrizeMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._prizeWin = param1 as TeamChallengePrizeWin;
         this._prizeWin.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this._openType = param1 as int;
         if(param1 == 1)
         {
            MainData.getInstance().teamChallengeData.resetAvailable();
         }
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         this._prizeWin.setTabIndex(this._openType);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().teamChallengeData];
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(ActivityPrizeProxy.NAME))
         {
            facade.registerProxy(new ActivityPrizeProxy());
         }
         facade.registerCommand(NoticeConst.CS_TEAM_CHALLENGE_GETPRIZE,ActivityPrizeCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_TEAM_CHALLENGE_GETPRIZE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ActivityPrizeProxy = facade.retrieveProxy(ActivityPrizeProxy.NAME) as ActivityPrizeProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_TEAM_CHALLENGE_GETPRIZE:
               this._prizeWin.updatePrizeBtn();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TEAM_CHALLENGE_GETPRIZE];
      }
   }
}

