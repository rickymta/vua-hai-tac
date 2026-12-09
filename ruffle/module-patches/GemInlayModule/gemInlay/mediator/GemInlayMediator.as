package gemInlay.mediator
{
   import flash.events.MouseEvent;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.mvc.NoticeConst;
   import gemInlay.command.GemInlayCommand;
   import gemInlay.config.GemInlayManager;
   import gemInlay.event.BuyExpEvent;
   import gemInlay.proxy.GemInlayProxy;
   import gemInlay.view.GemInlayWindow;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class GemInlayMediator extends PirateMediator
   {
      
      public static const NAME:String = "GemInlayMediator";
      
      private var _window:GemInlayWindow;
      
      public function GemInlayMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._window = param1 as GemInlayWindow;
         this._window.showHander = this.showHandler;
         this._window.closeHander = this.closeHandler;
         this._window.addEventListener(BuyExpEvent.BUY_GEM_EXP,this.onBuyExpHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         this._window.heropanel.setData(MainData.getInstance().groupData.list);
         if(Boolean(param1))
         {
            this._window.tansuoBtn.filters = [FilterLib.enbaleFilter];
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._window.tansuoBtn,MouseEvent.CLICK,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_DOWN);
         }
         else
         {
            this._window.tansuoBtn.filters = [];
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this._window.tansuoBtn);
         }
         this._window.gemIntegralBtn.visible = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step49);
         sendNotification(NoticeConst.CS_PORT_GETCURPORT);
         this.checkData();
         this.changeLevelHandler(0);
      }
      
      private function closeHandler() : void
      {
      }
      
      private function onBuyExpHandler(param1:BuyExpEvent) : void
      {
         var _loc2_:int = param1.gradeId;
         var _loc3_:Number = Number(MainData.getInstance().userData.gold_num);
         var _loc4_:int = int(GemInlayManager.getBuyExpInfo(_loc2_)[4]);
         var _loc5_:int = int(GemInlayManager.getBuyExpInfo(_loc2_)[3]);
         if(_loc3_ < _loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.29"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_BUY_GEM_EXP,{
            "gradeId":_loc2_,
            "needGold":_loc4_,
            "getExp":_loc5_
         });
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ENCHASE,NoticeConst.SC_GEMINLAY_FUSE,NoticeConst.SC_GEM_AUTO_POUR,NoticeConst.SC_BUY_GEM_EXP];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_ENCHASE:
               this._window.playGemMovie(_loc2_ as Array);
               break;
            case NoticeConst.SC_GEMINLAY_FUSE:
               this._window.updateBag();
               try
               {
                  this._window.updatePour(MainData.getInstance().userData.gem_exp,false);
               }
               catch(e:Error)
               {
               }
               break;
            case NoticeConst.SC_GEM_AUTO_POUR:
               this._window.updatePour(MainData.getInstance().userData.gem_exp,true);
               break;
            case NoticeConst.SC_BUY_GEM_EXP:
               this._window.buyExpWin.updateExp();
               this._window.updatePour(MainData.getInstance().userData.gem_exp,false);
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(GemInlayProxy.NAME))
         {
            facade.registerProxy(new GemInlayProxy());
         }
         facade.registerCommand(NoticeConst.GEM_FUSE_ALL,GemInlayCommand);
         facade.registerCommand(NoticeConst.GEM_FUSE,GemInlayCommand);
         facade.registerCommand(NoticeConst.GEM_SPLIT,GemInlayCommand);
         facade.registerCommand(NoticeConst.GEM_ENCHASE,GemInlayCommand);
         facade.registerCommand(NoticeConst.GEM_REPLACE,GemInlayCommand);
         facade.registerCommand(NoticeConst.CS_GEM_AUTO_POUR,GemInlayCommand);
         facade.registerCommand(NoticeConst.CS_BUY_GEM_EXP,GemInlayCommand);
         facade.registerCommand(NoticeConst.CS_GEM_ALLEXCHANGE,GemInlayCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.GEM_FUSE_ALL);
         facade.removeCommand(NoticeConst.GEM_FUSE);
         facade.removeCommand(NoticeConst.GEM_SPLIT);
         facade.removeCommand(NoticeConst.GEM_ENCHASE);
         facade.removeCommand(NoticeConst.GEM_REPLACE);
         facade.removeCommand(NoticeConst.CS_GEM_AUTO_POUR);
         facade.removeCommand(NoticeConst.CS_BUY_GEM_EXP);
         facade.removeCommand(NoticeConst.CS_GEM_ALLEXCHANGE);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().groupData];
      }
      
      private function checkData(param1:Object = null) : void
      {
         this.checkDataAvialable(this.onDataComplete);
      }
      
      private function onDataComplete() : void
      {
         this._window.setData();
      }
      
      private function changeLevelHandler(param1:int) : void
      {
         var _loc2_:int = int(MainData.getInstance().groupData.roleModle.level);
         if(_loc2_ >= GemInlayManager.OPEN_POUR_LEVEL)
         {
            this._window.setPourBtn(true);
         }
         else
         {
            this._window.setPourBtn(false);
         }
      }
   }
}

