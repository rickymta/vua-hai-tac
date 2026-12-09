package WorldResBattleList.mediator
{
   import WorldResBattleList.command.CmdBattleFieldEnter;
   import WorldResBattleList.command.CmdGetWorldResBattleInfo;
   import WorldResBattleList.events.BattleFieldEvent;
   import WorldResBattleList.proxy.WRBLProxy;
   import WorldResBattleList.ui.WRBLWindow;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class WRBLMediator extends PirateMediator
   {
      
      private static const NAME:String = "WRBLMediator";
      
      private var vc:WRBLWindow = null;
      
      private var resId:int = -1;
      
      public function WRBLMediator(param1:WRBLWindow)
      {
         super(NAME,param1);
         this.vc = param1;
         this.vc.showHander = this.showWindow;
         this.vc.addEventListener(BattleFieldEvent.ENTER,this.onEnter);
      }
      
      private function onEnter(param1:BattleFieldEvent) : void
      {
         var _loc2_:WRBLProxy = null;
         if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.fubenguajitishi});
         }
         else
         {
            _loc2_ = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
            _loc2_.startReceive();
            this.resId = param1.resourceId;
            facade.sendNotification(NoticeConst.CS_BATTLEFIELD_ENTER,this.resId);
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new WRBLProxy());
         facade.registerCommand(NoticeConst.CS_GET_WORLDRES_BATTLE_INFO,CmdGetWorldResBattleInfo);
         facade.registerCommand(NoticeConst.CS_BATTLEFIELD_ENTER,CmdBattleFieldEnter);
      }
      
      private function showWindow(param1:Object) : void
      {
         checkDataAvialable(this.sendAndRefreshUI);
      }
      
      private function sendAndRefreshUI() : void
      {
         this.vc.startRealTimer();
         facade.sendNotification(NoticeConst.CS_GET_WORLDRES_BATTLE_INFO);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_WORLDRES_BATTLE_INFO,NoticeConst.SC_BATTLEFIELD_ENTER];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:WRBLProxy = facade.retrieveProxy(WRBLProxy.NAME) as WRBLProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_WORLDRES_BATTLE_INFO:
               this.vc.setContent(_loc2_.wmodels);
               break;
            case NoticeConst.SC_BATTLEFIELD_ENTER:
               if(param1.getBody() == "ok")
               {
                  this.vc.close();
               }
               if(param1.getBody() == "full")
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("worldResBattle.41")});
               }
               if(param1.getBody() == "not_found")
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("worldResBattle.42")});
               }
               break;
            default:
               throw new Error("错误的消息名称!");
         }
      }
   }
}

