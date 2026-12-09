package kingPeak.mediator
{
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.serviceChallenge.PeakFightState;
   import game.modules.activity.view.win.help.BoatHelpWindow;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import kingPeak.command.KingPeakMainSenceCommand;
   import kingPeak.proxy.KingPeakMainSenceProxy;
   import kingPeak.view.KingPeakMainSecnceWin;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class KingPeakMediator extends PirateMediator
   {
      
      public static const NAME:String = "kingPeak.mediator.KingPeakMediator";
      
      public function KingPeakMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.kingpeakMainSence().showHandler = this.showHandler;
         this.kingpeakMainSence().eastFightBtn.addEventListener(MouseEvent.CLICK,this.eastFightHandler);
         this.kingpeakMainSence().westFightBtn.addEventListener(MouseEvent.CLICK,this.westFightHandler);
         this.kingpeakMainSence().southFightBtn.addEventListener(MouseEvent.CLICK,this.southFightHandler);
         this.kingpeakMainSence().northFightBtn.addEventListener(MouseEvent.CLICK,this.northFightHandler);
         this.kingpeakMainSence().finalFightBtn.addEventListener(MouseEvent.CLICK,this.finalFightBtnHandler);
         this.kingpeakMainSence().backBtn.addEventListener(MouseEvent.CLICK,this.backPeakHandler);
         this.kingpeakMainSence().bagBtn.addEventListener(MouseEvent.CLICK,this.bagHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
      }
      
      public function kingpeakMainSence() : KingPeakMainSecnceWin
      {
         return this.viewComponent as KingPeakMainSecnceWin;
      }
      
      private function eastFightHandler(param1:MouseEvent) : void
      {
         GameScene.enterScene(GameScene.KINGPEAKSERVICE,1);
      }
      
      private function westFightHandler(param1:MouseEvent) : void
      {
         GameScene.enterScene(GameScene.KINGPEAKSERVICE,2);
      }
      
      private function southFightHandler(param1:MouseEvent) : void
      {
         GameScene.enterScene(GameScene.KINGPEAKSERVICE,3);
      }
      
      private function northFightHandler(param1:MouseEvent) : void
      {
         GameScene.enterScene(GameScene.KINGPEAKSERVICE,4);
      }
      
      private function finalFightBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(MainData.getInstance().peakFightData.id);
         var _loc3_:String = PeakFightState.getCurWholeProgressState(_loc2_);
         if(_loc3_ == PeakFightState.STATE_PROMOTION$FINAL_WINNER_GAP || _loc3_ == PeakFightState.STATE_ACTIVITY_OVER || _loc3_ == PeakFightState.STATE_GET_PRIZE || _loc3_ == PeakFightState.STATE_FINAL_WINNER || _loc3_ == PeakFightState.STATE_ALL_2 || _loc3_ == PeakFightState.STATE_ALL_1)
         {
            GameScene.enterScene(GameScene.KINGPEAKSERVICE,5);
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("peakKingFight.14"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      private function bagHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(MainData.getInstance().peakFightData.id);
         var _loc3_:String = PeakFightState.getCurWholeProgressState(_loc2_);
         if(_loc2_ == 1)
         {
            if(_loc3_ != PeakFightState.STATE_ACTIVITY_OVER)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("PeakFightActivity.31"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).close();
            GameScene.closeScene(GameScene.KINGPEAKMAINSENCE);
            GameScene.enterScene(GameScene.HALLOFFAMEMAINSENCE);
         }
         else
         {
            BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).close();
            GameScene.closeScene(GameScene.KINGPEAKMAINSENCE);
            GameScene.enterScene(GameScene.HALLOFFAMEMAINSENCE);
         }
      }
      
      private function backPeakHandler(param1:MouseEvent) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).close();
         GameScene.closeScene(GameScene.KINGPEAKMAINSENCE);
      }
      
      private function helpPeakHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(BoatHelpWindow.NAME))
         {
            PopUpCenter.removePopUp(BoatHelpWindow.NAME);
         }
         PopUpCenter.addPopUp(BoatHelpWindow.NAME,new BoatHelpWindow(),true,true);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               this.kingpeakMainSence().stageResize();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GET_ELEMENTSYSTEM_INFO,KingPeakMainSenceCommand);
         facade.registerProxy(new KingPeakMainSenceProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(KingPeakMainSenceProxy.NAME);
         facade.removeCommand(NoticeConst.CS_GET_ELEMENTSYSTEM_INFO);
         super.onRemove();
      }
   }
}

