package copy.mediator
{
   import copy.config.CopyConfig;
   import copy.proxy.AbstractCopyInfoProxy;
   import copy.proxy.EliteCopyChooserProxy;
   import copy.proxy.EliteCopyInfoProxy;
   import copy.ui.copyGroup.GroupPassUI;
   import copy.view.EliteCopyMapModule;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.AssetManager;
   import game.manager.GlobalDataManager;
   import game.model.player.PlayerInfo;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.copy.AbstractCopy;
   import game.xmlParsers.copy.EliteCopy;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class EliteCopyMapMediator extends AbstractCopyMapMediator
   {
      
      public static const NAME:String = "EliteCopyMapMediator";
      
      private var _groupPassUI:GroupPassUI;
      
      private var _isPass:Boolean;
      
      private var _reward:Object;
      
      public function EliteCopyMapMediator(param1:Object = null)
      {
         super(NAME,param1);
         EliteCopyMapModule($ui).copyMainUI.addEventListener("addCoin",this.onAddCoin);
         EliteCopyMapModule($ui).copyMainUI.addEventListener("rechallenge",this.onRechallenge);
      }
      
      private function onRechallenge(param1:Event) : void
      {
         var _loc2_:EliteCopyInfoProxy = this.getProxy() as EliteCopyInfoProxy;
         var _loc3_:AbstractCopy = _loc2_.copy;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("copy.32"),_loc3_.name),this.rechallengeOkfn,null,0,true);
      }
      
      private function rechallengeOkfn() : void
      {
         var _loc1_:EliteCopyInfoProxy = this.getProxy() as EliteCopyInfoProxy;
         _loc1_.rechallenge();
      }
      
      private function onAddCoin(param1:Event) : void
      {
         var _loc3_:EliteCopyChooserProxy = null;
         var _loc2_:EliteCopyInfoProxy = this.getProxy() as EliteCopyInfoProxy;
         if(_loc2_.coins >= CopyConfig.ELITE_FAIL_NUM_MAX)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.33"),
               "textFormat":TextFormatLib.greenbig_12px
            });
         }
         else
         {
            _loc3_ = facade.retrieveProxy(EliteCopyChooserProxy.NAME) as EliteCopyChooserProxy;
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("copy.34"),_loc3_.getBuyCoinGold()),this.okFn,null,0,true);
         }
      }
      
      private function okFn() : void
      {
         var _loc1_:EliteCopyInfoProxy = this.getProxy() as EliteCopyInfoProxy;
         _loc1_.addCoin();
      }
      
      override protected function getProxy() : AbstractCopyInfoProxy
      {
         return facade.retrieveProxy(EliteCopyInfoProxy.NAME) as EliteCopyInfoProxy;
      }
      
      override protected function refreshMap() : void
      {
         super.refreshMap();
         var _loc1_:EliteCopyInfoProxy = this.getProxy() as EliteCopyInfoProxy;
         $ui.setCopyModelStateByDefeatInfo(_loc1_.getDefeatArmies());
         EliteCopyMapModule($ui).setCoin(_loc1_.coins);
      }
      
      override protected function onPrizeHandler(param1:MouseEvent) : void
      {
         var _loc2_:PopUpWindow = null;
         super.onPrizeHandler(param1);
         _loc2_ = new PopUpWindow(357,234);
         _loc2_.isLive = true;
         _loc2_.setTitleImageData(AssetManager.getImgData("tilte_eliteCopyPrize"));
         _loc2_.showHander = this.showPrize;
         _loc2_.addToPane(this.groupPassUI);
         this.groupPassUI.addEventListener("confirm",this.onConfirm);
         PopUpCenter.addPopUp("eliteCopyPrize",_loc2_,true,true,facade.retrieveProxy(EliteCopyChooserProxy.NAME));
      }
      
      private function onConfirm(param1:Event) : void
      {
         PopUpCenter.removePopUp("eliteCopyPrize");
      }
      
      private function get groupPassUI() : GroupPassUI
      {
         return this._groupPassUI = this._groupPassUI || new GroupPassUI();
      }
      
      private function showPrize(param1:Object) : void
      {
         var _loc2_:EliteCopyChooserProxy = param1 as EliteCopyChooserProxy;
         var _loc3_:EliteCopy = _loc2_.getCurrentEliteCopy();
         this.groupPassUI.updateData(_loc3_.awards,_loc3_.items);
      }
      
      override public function listNotificationInterests() : Array
      {
         return super.listNotificationInterests().concat([NoticeConst.ELITECOPY_BY_COIN,NoticeConst.ELITE_COPY_PASS,NoticeConst.ELITECOPY_RESET]);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case NoticeConst.ELITECOPY_BY_COIN:
               _loc2_ = int(EliteCopyMapModule($ui).copyMainUI.surplusNum.text);
               EliteCopyMapModule($ui).setCoin(++_loc2_);
               break;
            case NoticeConst.ELITECOPY_RESET:
               this.refreshMap();
               break;
            case NoticeConst.ELITE_COPY_PASS:
               this._isPass = true;
               this._reward = param1.getBody();
         }
      }
      
      override protected function onBornEffectsPlayOver(param1:Event) : void
      {
         var _loc2_:EliteCopyChooserProxy = null;
         var _loc3_:EliteCopy = null;
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc6_:Object = null;
         var _loc7_:Item = null;
         if(this._isPass)
         {
            _loc2_ = facade.retrieveProxy(EliteCopyChooserProxy.NAME) as EliteCopyChooserProxy;
            _loc3_ = _loc2_.getCurrentEliteCopy();
            _loc4_ = [];
            for(_loc5_ in this._reward)
            {
               _loc7_ = ItemFactory.creatItem(this._reward[_loc5_],false,false);
               _loc4_.push(_loc7_);
            }
            _loc6_ = {};
            _loc6_.awards = _loc3_.awards;
            _loc6_.items = _loc4_;
            handleCopyFirstPass(_loc6_);
            this._isPass = false;
            this._reward = null;
         }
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
      
      override protected function onOnBackTown(param1:Event) : void
      {
         GameScene.loadSceneAndLeaveCheck(GameScene.TOWN,this.leaveToTownFun);
      }
      
      override protected function onOnConfiremed(param1:Event) : void
      {
         GameScene.loadSceneAndLeaveCheck(GameScene.ELITECOPY,this.leaveToChooserFun);
      }
      
      private function leaveToTownFun() : void
      {
         var _loc1_:PlayerInfo = GlobalDataManager.instance.heroInfo;
         GameScene.switchToScene(GameScene.TOWN,{
            "townId":_loc1_.mapid,
            "tx":_loc1_.tx,
            "ty":_loc1_.ty
         });
      }
      
      private function leaveToChooserFun() : void
      {
         this.leaveToTownFun();
         var _loc1_:ModuleParams = new ModuleParams(ModuleName.COPY_EliteChooseCopyWindow);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc1_);
      }
   }
}

