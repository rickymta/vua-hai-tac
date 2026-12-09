package copy.mediator
{
   import copy.proxy.AbstractCopyInfoProxy;
   import copy.proxy.CopyChooserProxy;
   import copy.proxy.CopyInfoProxy;
   import copy.view.CopyMapModule;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.copy.CopyInfo;
   import game.manager.ParaEvent;
   import game.manager.XmlManager;
   import game.modules.guide.view.GuideArrow;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.copy.Copy;
   import mmo.ui.control.copyList.CopySimpleList;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class CopyMapMediator extends AbstractCopyMapMediator
   {
      
      public static const NAME:String = "CopyMapMediator";
      
      public function CopyMapMediator(param1:Object = null)
      {
         super(NAME,param1);
         $ui.addEventListener("EnterCopyByList",this.onEnterCopyByList);
      }
      
      override protected function onShow() : void
      {
         super.onShow();
         this.$ui.stage.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      override protected function handleClickCommonEnemy(param1:int) : void
      {
         super.handleClickCommonEnemy(param1);
         ($ui as CopyMapModule).closeCopyList();
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = param1.target as DisplayObject;
         while(_loc2_.parent)
         {
            if(_loc2_ is CopySimpleList)
            {
               return;
            }
            _loc2_ = _loc2_.parent;
         }
         ($ui as CopyMapModule).closeCopyList();
      }
      
      protected function onEnterCopyByList(param1:ParaEvent) : void
      {
         ($ui as CopyMapModule).closeCopyList();
         var _loc2_:int = param1.para as int;
         if(_loc2_ == 0)
         {
            throw new Error("副本id不能为0");
         }
         sendNotification(NoticeConst.CS_ENTER_COPY,_loc2_);
      }
      
      override protected function dataSource() : Array
      {
         return super.dataSource().concat([MainData.getInstance().taskData]);
      }
      
      override public function listNotificationInterests() : Array
      {
         return super.listNotificationInterests().concat([NoticeConst.REFRESH_RPENEMY,NoticeConst.SEND_BATTLE_RESUALT,NoticeConst.STAGE_RESIZE]);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case NoticeConst.REFRESH_RPENEMY:
               this.refreshRpenemy(param1.getBody());
               break;
            case NoticeConst.SEND_BATTLE_RESUALT:
               this.handleTeamBattle(param1.getBody());
               this.refreshMap();
               break;
            case NoticeConst.STAGE_RESIZE:
               ($ui as CopyMapModule).initCopyListPosision();
         }
      }
      
      private function refreshRpenemy(param1:Object) : void
      {
      }
      
      private function handleTeamBattle(param1:Object) : void
      {
         var _loc2_:Boolean = Boolean(param1.battleResult);
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:int = int(param1.appraisal);
         var _loc4_:int = int(param1.armyId);
         var _loc5_:CopyInfoProxy = facade.retrieveProxy(CopyInfoProxy.NAME) as CopyInfoProxy;
         var _loc6_:CopyInfo = _loc5_.getData() as CopyInfo;
         var _loc7_:Copy = _loc5_.copy as Copy;
         if(_loc7_.corps == _loc4_.toString())
         {
            _loc6_.defeatArmy(_loc4_,_loc3_);
         }
      }
      
      override protected function onPrizeHandler(param1:MouseEvent) : void
      {
         var _loc2_:CopyInfoProxy = facade.retrieveProxy(CopyInfoProxy.NAME) as CopyInfoProxy;
         var _loc3_:CopyInfo = _loc2_.getData() as CopyInfo;
         super.onPrizeHandler(param1);
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_CopyPrize,ModuleParams.act_Open,{"copyId":_loc3_.copyID}));
      }
      
      override protected function refreshMap() : void
      {
         super.refreshMap();
         var _loc1_:Object = this.getProxy();
         $ui.setCopyEntranceStateByCopyOpenInfo(MainData.getInstance().copyData.getCanEnterCopyIDs());
         $ui.playBuriedCopyEffect(_loc1_.buriedCopyOpen);
         if(_loc1_.isCommonCopy())
         {
            $ui.navigator.copyNameBTN.text = _loc1_.copy.name;
         }
         else
         {
            $ui.navigator.copyNameBTN.text = Globalization.getString("copy.94");
         }
         if(MainData.getInstance().copyData.hasPrevCopy())
         {
            $ui.navigator.btn_prev.visible = true;
            $ui.navigator.btn_prev.mouseEnabled = true;
            $ui.navigator.btn_prev.addEventListener(MouseEvent.CLICK,this.clickNavigatorBTNHandler);
         }
         else
         {
            $ui.navigator.btn_prev.visible = false;
            $ui.navigator.btn_prev.mouseEnabled = false;
            $ui.navigator.btn_prev.removeEventListener(MouseEvent.CLICK,this.clickNavigatorBTNHandler);
         }
         if(MainData.getInstance().copyData.hasNextCopy())
         {
            $ui.navigator.btn_next.visible = true;
            $ui.navigator.btn_next.mouseEnabled = true;
            $ui.navigator.btn_next.addEventListener(MouseEvent.CLICK,this.clickNavigatorBTNHandler);
         }
         else
         {
            $ui.navigator.btn_next.visible = false;
            $ui.navigator.btn_next.mouseEnabled = false;
            $ui.navigator.btn_next.removeEventListener(MouseEvent.CLICK,this.clickNavigatorBTNHandler);
         }
      }
      
      private function clickNavigatorBTNHandler(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         var proxy:CopyInfoProxy = facade.retrieveProxy(CopyInfoProxy.NAME) as CopyInfoProxy;
         switch(e.currentTarget)
         {
            case $ui.navigator.btn_next:
               $ui.navigator.btn_next.mouseEnabled = false;
               sendNotification(NoticeConst.CS_ENTER_COPY,XmlManager.copyChainConf.elements().(@id == proxy.copyID)[0].@nextCopy);
               break;
            case $ui.navigator.btn_prev:
               $ui.navigator.btn_next.mouseEnabled = false;
               sendNotification(NoticeConst.CS_ENTER_COPY,XmlManager.copyChainConf.elements().(@id == proxy.copyID)[0].@prevCopy);
         }
      }
      
      override protected function handleCopyFirstPass(param1:Object) : void
      {
         super.handleCopyFirstPass(param1);
         if(param1.id == 1)
         {
            sendNotification(NoticeConst.GUIDE_OPENWINDOW,[39,false]);
         }
      }
      
      override protected function getProxy() : AbstractCopyInfoProxy
      {
         return facade.retrieveProxy(CopyInfoProxy.NAME) as CopyInfoProxy;
      }
      
      override protected function initNavigator() : void
      {
         super.initNavigator();
         $ui.navigator.copyPrize_btn.addEventListener(MouseEvent.CLICK,this.onPrizeHandler);
         $ui.navigator.copyNameBTN.addEventListener(MouseEvent.CLICK,this.onNameClickHandler);
      }
      
      override protected function onBornEffectsPlayOver(param1:Event) : void
      {
         var _loc3_:Point = null;
         super.onBornEffectsPlayOver(param1);
         var _loc2_:CopyInfoProxy = this.getProxy() as CopyInfoProxy;
         if(_loc2_.needGuide())
         {
            _loc3_ = $ui.getCurrentAttArmyPosition();
            sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.LEFT,$ui.map,Globalization.getString("copy.24"),[_loc3_.x + 25,_loc3_.y - 20]]);
         }
      }
      
      override protected function onNameClickHandler(param1:MouseEvent) : void
      {
         var _loc3_:CopyChooserProxy = null;
         var _loc4_:ModuleParams = null;
         if(($ui as CopyMapModule).ifCopylistOpen)
         {
            ($ui as CopyMapModule).closeCopyList();
         }
         else
         {
            ($ui as CopyMapModule).showCopyList();
         }
      }
   }
}

