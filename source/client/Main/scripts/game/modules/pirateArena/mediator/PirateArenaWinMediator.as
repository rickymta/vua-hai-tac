package game.modules.pirateArena.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.pirateArena.proxy.PirateArenaProxy;
   import game.modules.pirateArena.view.PirateArenaWin;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PirateArenaWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.pirateArena.mediator.PirateArenaWinMediator";
      
      private var _pirateArenaWin:PirateArenaWin;
      
      public function PirateArenaWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._pirateArenaWin = param1 as PirateArenaWin;
         this._pirateArenaWin.addEventListener(ModuleEvent.modulePart_Show,this.moduleShowEvent);
      }
      
      private function moduleShowEvent(param1:ModuleEvent) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         if(!facade.hasProxy(PirateArenaProxy.NAME))
         {
            facade.registerProxy(new PirateArenaProxy());
         }
         var _loc1_:PirateArenaProxy = facade.retrieveProxy(PirateArenaProxy.NAME) as PirateArenaProxy;
         _loc1_.getInspireLevel();
         _loc1_.sendRankInFo();
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().closeGoldNoticeData];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               this._pirateArenaWin.updatePos();
               break;
            case NoticeConst.UPDATE_PIRATEARENA_POSBTN_STATE:
               this._pirateArenaWin.topUI.updateBtnState(param1.getBody() as Boolean);
               break;
            case NoticeConst.UPDATE_PIRATEARENA_OVERTIME:
               this._pirateArenaWin.timeUI.returnIsOverError(int(param1.getBody()));
               break;
            case NoticeConst.SC_PIRATE_ARENA_PLAYER_ATTACK:
               this._pirateArenaWin.stateUI.update(param1.getBody());
               this._pirateArenaWin.updateAutoTimer(false);
               break;
            case NoticeConst.PIRATEARENACD_OVER:
               this._pirateArenaWin.stateUI.clearCD();
               break;
            case NoticeConst.RETURN_INSPIRE:
               this._pirateArenaWin.inspireUI.returnInspire(param1.getBody());
               break;
            case NoticeConst.RE_FIGHTINGRANK_INIT:
               this._pirateArenaWin.rank.updateRankInFo();
               break;
            case NoticeConst.SC_PIRATE_ARENA_UPDATE_INFO:
               this._pirateArenaWin.stateUI.updateFightInfoCd();
               break;
            case NoticeConst.CS_PIRATE_ARENA_AUTO_TIMER:
               this._pirateArenaWin.updateAutoTimer(Boolean(_loc2_));
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.UPDATE_PIRATEARENA_POSBTN_STATE,NoticeConst.UPDATE_PIRATEARENA_OVERTIME,NoticeConst.SC_PIRATE_ARENA_PLAYER_ATTACK,NoticeConst.PIRATEARENACD_OVER,NoticeConst.RETURN_INSPIRE,NoticeConst.RE_FIGHTINGRANK_INIT,NoticeConst.CS_PIRATE_ARENA_AUTO_TIMER];
      }
   }
}

