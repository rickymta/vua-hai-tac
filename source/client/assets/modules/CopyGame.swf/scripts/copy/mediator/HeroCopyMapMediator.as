package copy.mediator
{
   import copy.config.CopyConfig;
   import copy.proxy.*;
   import copy.view.HeroCopyMapModule;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.copy.HeroCopyInfo;
   import game.manager.GlobalDataManager;
   import game.manager.UrlManager;
   import game.model.player.PlayerInfo;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.copy.HeroCopy;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class HeroCopyMapMediator extends AbstractCopyMapMediator
   {
      
      public static const NAME:String = "HeroCopyMapMediator";
      
      private var _isPass:Boolean;
      
      private var _reward:Object;
      
      public function HeroCopyMapMediator(param1:Object = null)
      {
         super(NAME,param1);
         HeroCopyMapModule($ui).heroCopyStatePanel.addNumBtn.addEventListener(MouseEvent.CLICK,this.addNumHandler);
         HeroCopyMapModule($ui).heroCopyStatePanel.againBtn.addEventListener(MouseEvent.CLICK,this.rechallengeHandler);
      }
      
      private function get proxy() : HeroCopyInfoProxy
      {
         return facade.retrieveProxy(HeroCopyInfoProxy.NAME) as HeroCopyInfoProxy;
      }
      
      private function get chooserProxy() : HeroCopyChooserProxy
      {
         return facade.retrieveProxy(HeroCopyChooserProxy.NAME) as HeroCopyChooserProxy;
      }
      
      override protected function getProxy() : AbstractCopyInfoProxy
      {
         return this.proxy as HeroCopyInfoProxy;
      }
      
      private function onConfirm(param1:Event) : void
      {
         PopUpCenter.removePopUp("eliteCopyPrize");
      }
      
      override protected function onBackTownHandler(param1:MouseEvent) : void
      {
         var exitOkFn:Function = null;
         var event:MouseEvent = param1;
         exitOkFn = function():void
         {
            fun(event);
         };
         var fun:Function = super.onBackTownHandler;
         PopUpCenter.confirmWin(Globalization.getString("copy.35"),exitOkFn,null,0,true);
      }
      
      private function rechallengeHandler(param1:Event) : void
      {
         var _loc2_:HeroCopy = HeroCopy(this.proxy.copy);
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("copy.32"),""),this.rechallengeOkfn,null,0,true);
      }
      
      private function rechallengeOkfn() : void
      {
         this.proxy.enterCopy(this.chooserProxy.currentHeroCopyID);
      }
      
      private function addNumHandler(param1:Event) : void
      {
         if(this.proxy.coins >= CopyConfig.ELITE_FAIL_NUM_MAX)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.33"),
               "textFormat":TextFormatLib.greenbig_12px
            });
         }
         else
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("copy.34"),this.proxy.getBuyCoinGold()),this.okFn,null,0,true);
         }
      }
      
      private function okFn() : void
      {
         this.proxy.addCoin(true);
      }
      
      override protected function onOnBackTown(param1:Event) : void
      {
         GameScene.loadSceneAndLeaveCheck(GameScene.TOWN,this.leaveToTownFun);
      }
      
      override protected function onOnConfiremed(param1:Event) : void
      {
         GameScene.loadSceneAndLeaveCheck(GameScene.HEROCOPY,this.leaveToTownFun);
      }
      
      override protected function refreshMap() : void
      {
         $ui.setCopyModelStateByDefeatInfo(this.proxy.getDefeatArmies());
         HeroCopyMapModule($ui).setCoin(this.proxy.coins);
         if((this.proxy.copyInfo as HeroCopyInfo).progress >= 100)
         {
            HeroCopyMapModule($ui).heroCopyStatePanel.mouseChildren = false;
            HeroCopyMapModule($ui).navigator.mouseChildren = false;
            this.proxy.copyInfo.isPassed = true;
         }
         super.refreshMap();
      }
      
      private function leaveToTownFun() : void
      {
         var _loc1_:Object = {};
         _loc1_.copy_id = (this.proxy.copyInfo as HeroCopyInfo).copyID;
         _loc1_.prized_num = 0;
         _loc1_.raid_times = 0;
         _loc1_.score = 0;
         _loc1_.status = 0;
         _loc1_.uid = 0;
         _loc1_.va_copy_info = {};
         _loc1_.va_copy_info.defeat_id_times = [];
         _loc1_.va_copy_info.id_appraisal = [];
         _loc1_.va_copy_info.prize_ids = [];
         _loc1_.va_copy_info.progress = [];
         _loc1_.va_copy_info.rpEnemies = [];
         var _loc2_:Object = {"copyInfo":_loc1_};
         var _loc3_:HeroCopyInfo = new HeroCopyInfo(_loc2_);
         _loc3_.isPassed = (this.proxy.copyInfo as HeroCopyInfo).isPassed;
         MainData.getInstance().heroCopyData.refreshCopyModelData(_loc3_);
         var _loc4_:PlayerInfo = GlobalDataManager.instance.heroInfo;
         GameScene.switchToScene(GameScene.TOWN,{
            "townId":_loc4_.mapid,
            "tx":_loc4_.tx,
            "ty":_loc4_.ty
         });
      }
      
      private function leaveToChooserFun() : void
      {
         this.leaveToTownFun();
         var _loc1_:ModuleParams = new ModuleParams(ModuleName.COPY_HeroChooseCopyWindow);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc1_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return super.listNotificationInterests().concat([NoticeConst.HEROCOPY_BY_COIN,NoticeConst.BATTLE_PLAY_END,NoticeConst.COPY_FIRST_PASS]);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:HeroCopy = null;
         var _loc5_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.HEROCOPY_BY_COIN:
               _loc2_ = int(HeroCopyMapModule($ui).heroCopyStatePanel.surplusNum.text);
               HeroCopyMapModule($ui).setCoin(++_loc2_);
               break;
            case NoticeConst.COPY_FIRST_PASS:
               _loc3_ = this.proxy.copy.name;
               _loc4_ = this.proxy.copy as HeroCopy;
               _loc5_ = {
                  "heroName":this.chooserProxy.heroName,
                  "heroCopyName":this.chooserProxy.copyName,
                  "heroFaceUrl":UrlManager.getHeroCopyFace(_loc4_.face)
               };
               showPassPanle(_loc5_);
               this.proxy.copyInfo.isPassed = true;
               break;
            case NoticeConst.BATTLE_PLAY_END:
               super.handleNotification(param1);
               break;
            case NoticeConst.NEW_COPY_PRIZE:
               return;
         }
      }
   }
}

