package game.modules.activity.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.activity.command.ActivityPrizeCommand;
   import game.modules.activity.proxy.ActivityPrizeProxy;
   import game.modules.activity.view.win.prize.WorldTreePrizeWin;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WorldTreePrizeMediator extends PirateMediator
   {
      
      public static const NAME:String = "activity.mediator.WorldTreePrizeMediator";
      
      private var _worldTreeWin:WorldTreePrizeWin;
      
      public function WorldTreePrizeMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._worldTreeWin = param1 as WorldTreePrizeWin;
         this._worldTreeWin.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         sendNotification(NoticeConst.CS_WORLD_PRIZE_INFO);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData];
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(ActivityPrizeProxy.NAME))
         {
            facade.registerProxy(new ActivityPrizeProxy());
         }
         facade.registerCommand(NoticeConst.CS_WORLD_PRIZE_INFO,ActivityPrizeCommand);
         facade.registerCommand(NoticeConst.CS_GET_WORLD_PRIZE,ActivityPrizeCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_WORLD_PRIZE_INFO);
         facade.removeCommand(NoticeConst.CS_GET_WORLD_PRIZE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ActivityPrizeProxy = facade.retrieveProxy(ActivityPrizeProxy.NAME) as ActivityPrizeProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_WORLD_PRIZE_INFO:
               this._worldTreeWin.setWorldPrizeData(_loc2_.treeGrown,_loc2_.myRank,_loc2_.myUnionRank,_loc2_.isGetMyRank,_loc2_.isGetMyUnionRank);
               break;
            case NoticeConst.SC_GET_WORLD_PRIZE:
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_WORLD_PRIZE_INFO,NoticeConst.SC_GET_WORLD_PRIZE];
      }
   }
}

