package copy.components
{
   import copy.events.CopyEvent;
   import copy.proxy.CopyChooserProxy;
   import copy.ui.CopyChooserUI;
   import copy.view.CopyChooserMap;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.task.TaskInfo;
   import game.data.task.enum.TaskState;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.task.model.TaskTools;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.copy.Copy;
   import game.xmlParsers.copyOnHook.CopyOnHookManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.facade.Facade;
   import util.Globalization;
   
   public class ChooseCopyComponent extends UISprite
   {
      
      public static const ENTER_COPY:String = "enterCopy";
      
      public static const PREV_COPY_CHOOSER:String = "prevCopyChooser";
      
      public static const NEXT_COPY_CHOOSER:String = "nextCopyChooser";
      
      private var _progressArr:Array;
      
      private var _chooserMap:CopyChooserMap;
      
      private var _ui:CopyChooserUI;
      
      private var _mapURL:String;
      
      public var hideAutoAtt:Boolean = false;
      
      private var _continueAttackCopyID:int;
      
      private var _useGuide:Boolean;
      
      private var _cid:int;
      
      private var isGc:Boolean = false;
      
      public function ChooseCopyComponent()
      {
         super();
         this.initUI();
         this.initMap();
      }
      
      public function setProgress(param1:Array) : void
      {
         if(this._chooserMap.uiReady)
         {
            this._chooserMap.refreshCopyProgress(param1);
         }
         else
         {
            this._progressArr = param1.slice();
         }
      }
      
      public function get ui() : CopyChooserUI
      {
         return this._ui;
      }
      
      private function initMap() : void
      {
         this._chooserMap = new CopyChooserMap();
         this._ui.addMap(this._chooserMap);
         this._chooserMap.addEventListener(CopyEvent.CHANGE_COPY,this.onCopyEventHandler);
         this._chooserMap.addEventListener(CopyEvent.ENTER_COPY,this.onCopyEventHandler);
      }
      
      private function onCopyEventHandler(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      private function initUI() : void
      {
         this._ui = new CopyChooserUI();
         addChild(this._ui);
         this.enableAllTextFields(this._ui);
         this.resetUI();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         (param1.currentTarget as Sprite).mouseChildren = false;
         (param1.currentTarget as Sprite).mouseEnabled = false;
         switch(param1.currentTarget)
         {
            case this._ui.btn_left:
               dispatchEvent(new Event(PREV_COPY_CHOOSER));
               this._chooserMap.uiReady = false;
               break;
            case this._ui.btn_right:
               dispatchEvent(new Event(NEXT_COPY_CHOOSER));
               this._chooserMap.uiReady = false;
               break;
            case this._ui.enterCopy_btn:
               dispatchEvent(new Event(ENTER_COPY));
         }
         param1.stopImmediatePropagation();
      }
      
      private function enableAllTextFields(param1:Sprite) : void
      {
         var _loc4_:TextField = null;
         var _loc2_:int = param1.numChildren;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1.getChildAt(_loc3_) as TextField;
            (_loc4_) && (_loc4_.mouseEnabled = false);
            _loc3_++;
         }
      }
      
      public function setCopy(param1:Copy) : void
      {
         var _loc3_:Array = null;
         var _loc4_:SlotTemplete = null;
         this._cid = param1.id;
         this._ui.label_1.text = param1.name;
         this._ui.label_2.text = StringUtil.substitute(Globalization.getString("copy.22"),param1.level);
         this._ui.label_6.text = param1.awardBeLi.toString();
         this._ui.label_7.text = param1.awardExperience.toString();
         this._ui.label_4.text = "LV." + param1.bossLevel;
         this._ui.label_11.text = param1.bossName;
         this._ui.label_12.text = param1.bossInfo;
         this._ui.addBossIcon(UrlManager.getHeroUrl(param1.bossIcon));
         this._ui.addCopyThum(UrlManager.getCopyThum(param1.thum));
         if(param1.awardItem == "")
         {
            this._ui.awardItemSlot.visible = false;
         }
         else
         {
            _loc3_ = param1.awardItem.split("|");
            _loc4_ = new SlotTemplete();
            _loc4_.tempID = int(_loc3_[0]);
            _loc4_.num = int(_loc3_[1]);
            if(_loc4_.num == 1)
            {
               _loc4_.num = 0;
            }
            this._ui.awardItemSlot.visible = true;
            this._ui.awardItemSlot.setItem(_loc4_,false,false,false,false);
         }
         var _loc2_:CopyChooserProxy = Facade.getInstance().retrieveProxy(CopyChooserProxy.NAME) as CopyChooserProxy;
         if(_loc2_.emptyChooser)
         {
            this.canEnterCopy(false);
            this.canAutoAtt(false);
         }
         else if(Boolean(CopyOnHookManager.instance.isCongigOnHook(this._cid)) && Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step15)))
         {
            this.canEnterCopy(true);
            this.canAutoAtt(true,param1.id);
         }
         else
         {
            this.canEnterCopy(true);
            this.canAutoAtt(false);
         }
      }
      
      private function canEnterCopy(param1:Boolean) : void
      {
         if(param1)
         {
            this._ui.enterCopy_btn.filters = [];
            this._ui.enterCopy_btn.enabled = true;
            this._ui.enterCopy_btn.addEventListener(MouseEvent.CLICK,this.onClick);
         }
         else
         {
            this._ui.enterCopy_btn.filters = [FilterLib.enbaleFilter];
            this._ui.enterCopy_btn.enabled = false;
            this._ui.enterCopy_btn.removeEventListener(MouseEvent.CLICK,this.onClick);
         }
      }
      
      private function canAutoAtt(param1:Boolean, param2:int = 0) : void
      {
         if(param1)
         {
            this._ui.continue_att_btn.visible = !this.hideAutoAtt;
            this._ui.continue_att_btn.addEventListener(MouseEvent.CLICK,this.onClickContinueAttHandler);
         }
         else
         {
            this._ui.continue_att_btn.visible = false;
            this._ui.continue_att_btn.removeEventListener(MouseEvent.CLICK,this.onClickContinueAttHandler);
         }
         this._continueAttackCopyID = param2;
      }
      
      private function onClickContinueAttHandler(param1:MouseEvent) : void
      {
         var _loc5_:XML = null;
         var _loc6_:TaskInfo = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         param1.currentTarget.removeEventListener(MouseEvent.CLICK,this.onClickContinueAttHandler);
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:CopyChooserProxy = AppFacade.instance.retrieveProxy(CopyChooserProxy.NAME) as CopyChooserProxy;
         if(this._continueAttackCopyID == _loc4_.getCurrentCopy().id && _loc4_.currentTaskId != 0)
         {
            _loc5_ = XmlManager.taskConf[_loc4_.currentTaskId];
            _loc6_ = MainData.getInstance().taskData.list[_loc4_.currentTaskId];
            _loc7_ = TaskTools.curCountArr(_loc6_);
            if(Boolean(_loc5_ && int(_loc5_.@mainType) == 5 && _loc6_ && _loc6_.taskState == TaskState.t_Execute) && Boolean(_loc7_) && _loc7_.length > 0)
            {
               _loc8_ = int(_loc5_.@count);
               _loc9_ = int(_loc7_[0]);
               _loc3_ = _loc8_ - _loc9_;
               _loc2_ = int(_loc5_.@key);
            }
         }
         Facade.getInstance().sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.COPY_HOOKON,ModuleParams.act_Open,{
            "copyId":this._continueAttackCopyID,
            "armyId":_loc2_,
            "count":_loc3_
         }));
      }
      
      public function setArrowBtnEnable(param1:Boolean, param2:Boolean) : void
      {
         if(param1)
         {
            this._ui.btn_left.visible = true;
            this._ui.btn_left.mouseChildren = true;
            this._ui.btn_left.mouseEnabled = true;
            this._ui.btn_left.addEventListener(MouseEvent.CLICK,this.onClick);
         }
         else
         {
            this._ui.btn_left.visible = false;
            this._ui.btn_left.mouseChildren = false;
            this._ui.btn_left.mouseEnabled = false;
            this._ui.btn_left.removeEventListener(MouseEvent.CLICK,this.onClick);
         }
         if(param2)
         {
            this._ui.btn_right.visible = true;
            this._ui.btn_right.mouseChildren = true;
            this._ui.btn_right.mouseEnabled = true;
            this._ui.btn_right.addEventListener(MouseEvent.CLICK,this.onClick);
         }
         else
         {
            this._ui.btn_right.visible = false;
            this._ui.btn_right.mouseChildren = false;
            this._ui.btn_right.mouseEnabled = false;
            this._ui.btn_right.removeEventListener(MouseEvent.CLICK,this.onClick);
         }
      }
      
      public function setChooseMap(param1:int, param2:Boolean = false) : void
      {
         this._useGuide = param2;
         this._mapURL = UrlManager.getCopyChooser(int(param1));
         if(Core.dataLib.getObject(this._mapURL))
         {
            this.complete_Handler();
         }
         else
         {
            Core.dataLib.load([this._mapURL],this.complete_Handler,this.progress_Handler);
            Facade.getInstance().sendNotification(NoticeConst.CONTROL_LOADING_START);
         }
      }
      
      private function progress_Handler() : void
      {
         if(this.isGc)
         {
            return;
         }
         Facade.getInstance().sendNotification(NoticeConst.CONTROL_LOADING_CONTEXT,[Core.dataLib.progress,Globalization.getString("copy.23")]);
      }
      
      private function complete_Handler() : void
      {
         Facade.getInstance().sendNotification(NoticeConst.CONTROL_LOADING_END);
         this._chooserMap.setUI(Core.dataLib.getObject(this._mapURL) as Sprite);
         if(this._progressArr)
         {
            this._chooserMap.refreshCopyProgress(this._progressArr);
            this._progressArr = null;
         }
         this._chooserMap.setCopyBtnSelected(this._cid);
         this._useGuide && this._chooserMap.showGuide(this._cid);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.isGc = true;
         Core.dataLib.disposeData(this._mapURL);
      }
      
      public function removeChooserUIAssets() : void
      {
         Core.dataLib.disposeData(this._mapURL);
         this._chooserMap.uiReady = false;
         this.resetUI();
         this._chooserMap.hideGuide();
      }
      
      public function resetUI() : void
      {
         this._ui.awardItemSlot.visible = false;
         this._ui.btn_left.visible = false;
         this._ui.btn_right.visible = false;
         this._ui.continue_att_btn.visible = false;
      }
   }
}

