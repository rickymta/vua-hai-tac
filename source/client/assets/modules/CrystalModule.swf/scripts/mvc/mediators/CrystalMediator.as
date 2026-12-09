package mvc.mediators
{
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.mvc.module.ModulePart;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mvc.commands.CrystalCommand;
   import mvc.module.Crystal;
   import mvc.module.UpgradeType;
   import mvc.proxys.CrystalProxy;
   import mvc.view.CrystalHelpWindow;
   import mvc.view.CrystalWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.openModule;
   
   public class CrystalMediator extends PirateMediator
   {
      
      public static const NAME:String = "CrystalMediator";
      
      private var _viewComponent:CrystalWindow;
      
      public function CrystalMediator(param1:CrystalWindow = null)
      {
         this._viewComponent = param1;
         super(NAME);
         this._viewComponent.exitBtn.addEventListener(MouseEvent.CLICK,this.onExitClickHandler);
         this._viewComponent.helpBtn.addEventListener(MouseEvent.CLICK,this.onHelpClickHandler);
         this._viewComponent.gildequipBtn.addEventListener(MouseEvent.CLICK,this.onGildQuipClickHandler);
         this._viewComponent.createBtn.addEventListener(MouseEvent.CLICK,this.onCreateBtnClickHandler);
         this._viewComponent.allYueliBtn.addEventListener(MouseEvent.CLICK,this.onallYueliBtnClickHandler);
         this._viewComponent.allGoldBtn.addEventListener(MouseEvent.CLICK,this.onallGoldBtnClickHandler);
         this._viewComponent.harvestBtn.addEventListener(MouseEvent.CLICK,this.onHarvestBtnClickHandler);
         this._viewComponent.upgradeBtn.addEventListener(MouseEvent.CLICK,this.onUpgradeClickHandler);
         this._viewComponent.upgradeByGoldBtn.addEventListener(MouseEvent.CLICK,this.onUpgradeByGoldClickHandler);
         this._viewComponent.upgradeToMaxBtn.addEventListener(MouseEvent.CLICK,this.onUpgradeToMaxClickHandler);
         this._viewComponent.bagBtn.addEventListener(MouseEvent.CLICK,this.onBagClickHandler);
         this._viewComponent.recastBtn.addEventListener(MouseEvent.CLICK,this.recastBtnClickHandler);
         this._viewComponent.formatBtn.addEventListener(MouseEvent.CLICK,this.onFormatClickHandler);
         this._viewComponent.partnerBtn.addEventListener(MouseEvent.CLICK,this.onPartnerClickHandler);
         this._viewComponent.showHandler = this.showHandler;
         this._viewComponent.closeHandler = this.closeHandler;
      }
      
      private function recastBtnClickHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.CRYSTALDONATEBAG,ModuleParams.act_Open,null,false,true));
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.CRYSTALRECAST_PANEL,ModuleParams.act_Open,null,false,false));
      }
      
      private function onFormatClickHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_Formation,true,null,true,true);
      }
      
      private function onPartnerClickHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_role_heroesPannel,true,null,true,true);
      }
      
      private function onUpgradeToMaxClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:ConfirmSwitchShowWindow = null;
         var _loc3_:int = int(this._viewComponent.upgradeToMaxTxt.name);
         if(int(this._viewComponent.upgradeToMaxTxt.name) > MainData.getInstance().userData.gold_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crystal.1"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "runTime":2
            });
         }
         else if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_CRYSTAL))
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_CRYSTAL_UPGRADE,[UpgradeType.goldToMax,int(this._viewComponent.upgradeToMaxTxt.name)]);
         }
         else
         {
            _loc2_ = PopUpCenter.getWinByName((this._viewComponent as ModulePart).name + "confirmSwitchShowWindow" + NoticeConst.CS_CRYSTAL_UPGRADE) as ConfirmSwitchShowWindow;
            if(_loc2_)
            {
               _loc2_.cbAlertAgain.isCheck = MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_CRYSTAL);
            }
            this._confirmPOP(StringUtil.substitute(Globalization.getString("crystal.25"),_loc3_),NoticeConst.CS_CRYSTAL_UPGRADE,CloseNoticeFuncNode.NODE_CRYSTAL,NoticeConst.CS_CRYSTAL_UPGRADE,[UpgradeType.goldToMax,int(this._viewComponent.upgradeToMaxTxt.name)]);
         }
      }
      
      private function onUpgradeByGoldClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:ConfirmSwitchShowWindow = null;
         var _loc3_:int = int(this._viewComponent.upgradeByGoldTxt.name);
         if(_loc3_ > MainData.getInstance().userData.gold_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crystal.1"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "runTime":2
            });
         }
         else if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_CRYSTAL))
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_CRYSTAL_UPGRADE,[UpgradeType.gold,int(this._viewComponent.upgradeByGoldTxt.name)]);
         }
         else
         {
            _loc2_ = PopUpCenter.getWinByName((this._viewComponent as ModulePart).name + "confirmSwitchShowWindow" + NoticeConst.CS_CRYSTAL_UPGRADE) as ConfirmSwitchShowWindow;
            if(_loc2_)
            {
               _loc2_.cbAlertAgain.isCheck = MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_CRYSTAL);
            }
            this._confirmPOP(StringUtil.substitute(Globalization.getString("crystal.25"),_loc3_),NoticeConst.CS_CRYSTAL_UPGRADE,CloseNoticeFuncNode.NODE_CRYSTAL,NoticeConst.CS_CRYSTAL_UPGRADE,[UpgradeType.gold,int(this._viewComponent.upgradeByGoldTxt.name)]);
         }
      }
      
      private function _confirmPOP(param1:String, param2:String, param3:int, param4:String, param5:Object) : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var _check:Function = null;
         var _confirmCallback:Function = null;
         var popTXT:String = param1;
         var note:String = param2;
         var node:int = param3;
         var onlyName:String = param4;
         var data:Object = param5;
         _check = function():void
         {
            dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
            sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
         };
         _confirmCallback = function():void
         {
            sendNotification(note,data);
         };
         pop = PopUpCenter.confirmSwitchShowWin(this._viewComponent as ModulePart,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
         (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
      }
      
      private function onUpgradeClickHandler(param1:MouseEvent) : void
      {
         if(int(this._viewComponent.upgradeTxt.name) <= MainData.getInstance().userData.experience_num)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_CRYSTAL_UPGRADE,[UpgradeType.experience,int(this._viewComponent.upgradeTxt.name)]);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crystal.2"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "runTime":2
            });
         }
      }
      
      private function onHarvestBtnClickHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_CRYSTAL_HARVEST);
      }
      
      private function onCreateBtnClickHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_CRYSTAL_CREATE);
      }
      
      private function onallYueliBtnClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(MainData.getInstance().userData.vip);
         var _loc3_:XML = XmlManager.vipConfing.children()[_loc2_];
         if(_loc2_ >= 3)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_ALLYUELI_CRYSTALLPROXY);
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("battleFight.4"),
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
      }
      
      private function onallGoldBtnClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(MainData.getInstance().userData.vip);
         var _loc3_:XML = XmlManager.vipConfing.children()[_loc2_];
         if(_loc2_ >= 8)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_ALLGOLD_CRYSTALLPROXY);
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("battleFight.5"),
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
      }
      
      private function onGildQuipClickHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.MODULE_GILDEQUIP,true,null,true,true);
      }
      
      private function showHandler(param1:Object = null) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_CRYSTAL_GETINFO);
         MainData.getInstance().bagData.bindSetter("currentGridItem",this.bagDataChangeHandler);
      }
      
      private function closeHandler() : void
      {
         MainData.getInstance().bagData.unBindSetter("currentGridItem",this.bagDataChangeHandler);
      }
      
      private function bagDataChangeHandler(param1:Object) : void
      {
         var _loc2_:int = int(String(XmlManager.crystal_rewardXML.crystal_reward[0].@item).split("|")[0]);
         this._viewComponent.crystalCountTxt.text = "x " + MainData.getInstance().bagData.getNumItemByItemTemplate(_loc2_);
      }
      
      private function onBagClickHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_backPack,true,null,true,true);
      }
      
      private function onExitClickHandler(param1:MouseEvent) : void
      {
         GameScene.closeScene(GameScene.MODULE_CRYSTAL);
      }
      
      private function onHelpClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:CrystalHelpWindow = new CrystalHelpWindow();
         PopUpCenter.addPopUp(CrystalHelpWindow.NAME,_loc2_,true,true);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.SC_CRYSTAL_SETINFO,NoticeConst.SC_CRYSTAL_SETCREATEINFO,NoticeConst.SC_CRYSTAL_UPGRADE,NoticeConst.SC_CRYSTAL_UPGRADE_FAIL];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               this._viewComponent.resize();
               break;
            case NoticeConst.SC_CRYSTAL_SETINFO:
               this._viewComponent.setInfo(_loc2_ as Crystal,false);
               break;
            case NoticeConst.SC_CRYSTAL_SETCREATEINFO:
               this._viewComponent.setCreateInfo(_loc2_);
               break;
            case NoticeConst.SC_CRYSTAL_UPGRADE:
               this._viewComponent.setUpgrade();
               break;
            case NoticeConst.SC_CRYSTAL_UPGRADE_FAIL:
               this._viewComponent.setUpgradeFail();
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(CrystalProxy.NAME))
         {
            facade.registerProxy(new CrystalProxy());
         }
         var _loc1_:CrystalProxy = facade.retrieveProxy(CrystalProxy.NAME) as CrystalProxy;
         facade.registerCommand(NoticeConst.CS_CRYSTAL_GETINFO,CrystalCommand);
         facade.registerCommand(NoticeConst.CS_CRYSTAL_CREATE,CrystalCommand);
         facade.registerCommand(NoticeConst.CS_CRYSTAL_UPGRADE,CrystalCommand);
         facade.registerCommand(NoticeConst.CS_CRYSTAL_HARVEST,CrystalCommand);
         facade.registerCommand(NoticeConst.CS_ALLYUELI_CRYSTALLPROXY,CrystalCommand);
         facade.registerCommand(NoticeConst.CS_ALLGOLD_CRYSTALLPROXY,CrystalCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_CRYSTAL_GETINFO);
         facade.removeCommand(NoticeConst.CS_CRYSTAL_CREATE);
         facade.removeCommand(NoticeConst.CS_CRYSTAL_UPGRADE);
         facade.removeCommand(NoticeConst.CS_CRYSTAL_HARVEST);
         facade.removeCommand(NoticeConst.CS_ALLYUELI_CRYSTALLPROXY);
         facade.removeCommand(NoticeConst.CS_ALLGOLD_CRYSTALLPROXY);
      }
   }
}

