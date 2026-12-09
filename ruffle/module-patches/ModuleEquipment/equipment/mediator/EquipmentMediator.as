package equipment.mediator
{
   import equipment.command.EquipmentCommand;
   import equipment.data.SmeltManager;
   import equipment.event.EquipmentEvent;
   import equipment.proxy.EquipmentProxy;
   import equipment.view.EquipmentWindow;
   import equipment.view.ui.EquipmentMainUI;
   import flash.events.Event;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class EquipmentMediator extends PirateMediator
   {
      
      public static const NAME:String = "EquipmentMediator";
      
      private var _equipmentWindow:EquipmentWindow;
      
      private var _ringQuality:int = 0;
      
      private var _ringItemName:String = "";
      
      private var _ringItemColor:String = "";
      
      private var _magicQuality:int = 0;
      
      private var _magicItemName:String = "";
      
      private var _magicItemColor:String = "";
      
      private var _ringSlotCompleteFlag:Boolean = false;
      
      private var _magicSlotCompleteFlag:Boolean = false;
      
      public function EquipmentMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._equipmentWindow = param1 as EquipmentWindow;
         this._equipmentWindow.showHandler = this.showHandler;
         this._equipmentWindow.addEventListener(EquipmentEvent.SMELTING,this.smeltingHandler);
         this._equipmentWindow.addEventListener(EquipmentEvent.PRODUCT,this.productHandler);
         this._equipmentWindow.addEventListener(EquipmentEvent.QUICK_PRODUCT,this.quickProHandler);
         this._equipmentWindow.addEventListener(EquipmentEvent.ARTISON_EXPIRE,this.expireHandler);
         this._equipmentWindow.addEventListener(EquipmentEvent.CLEAR_CDTIME,this.clearCdTimeHandler);
         this._equipmentWindow.addEventListener(EquipmentEvent.OPEN_ARTISON,this.openArtisonHandler);
         this._equipmentWindow.addEventListener(EquipmentEvent.OPEN_BAG,this.openBagHandler);
         this._equipmentWindow.addEventListener(EquipmentEvent.PLAY_COMPLETE,this.playCompleteHandler);
         this._equipmentWindow.addEventListener(EquipmentEvent.SLOT_PLAY_COMPLETE,this.slotPlayCompleteHandler);
         this._equipmentWindow._equipmentMainUI.addEventListener(EquipmentMainUI.EVENT_STOP_TIMER,this.stopTimer);
      }
      
      private function stopTimer(param1:Event) : void
      {
         var _loc2_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         _loc2_.stopTime();
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var _loc1_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         sendNotification(NoticeConst.CS_ENTER_EQUIPMENT_PRODUCT);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData,MainData.getInstance().groupData];
      }
      
      private function levelChangeHandler(param1:int) : void
      {
         var _loc2_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         this._equipmentWindow.levelChangeUpdate(_loc2_.level);
         _loc2_.setSmeltCommonData();
         this._equipmentWindow.refreshCommonPanel(_loc2_.smeltCommonData);
      }
      
      private function setSmeltInfo() : void
      {
         var _loc1_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         this._equipmentWindow.setSmeltPanel(_loc1_.ringSmeltData,_loc1_.magicSmeltData,_loc1_.smeltCommonData,_loc1_.level,_loc1_.artisanOpenInfo,_loc1_.ringPrevQuality,_loc1_.magicPrevQuality);
      }
      
      private function refreshSmeltInfo(param1:int, param2:int) : void
      {
         var _loc3_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         if(param1 == 1)
         {
            this._equipmentWindow.refreshSmeltPanel(_loc3_.ringSmeltData,param1,_loc3_.ringPrevQuality,_loc3_.level);
            this._equipmentWindow.ringGrain.setGrain(this._equipmentWindow.startPoint,this._equipmentWindow.targetPoint);
         }
         else if(param1 == 2)
         {
            this._equipmentWindow.refreshSmeltPanel(_loc3_.magicSmeltData,param1,_loc3_.magicPrevQuality,_loc3_.level);
            this._equipmentWindow.magicGrain.setGrain(this._equipmentWindow.startPoint,this._equipmentWindow.targetPoint);
         }
         this._equipmentWindow.updateArtisan(_loc3_.artisanOpenInfo,param2);
         this._equipmentWindow.refreshCommonPanel(_loc3_.smeltCommonData);
         this._equipmentWindow.forbidBtn(param1);
      }
      
      private function refreshSmeltBtnStatus(param1:int) : void
      {
         var _loc2_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         if(param1 == 1)
         {
            this._equipmentWindow.refreshSmeltBtn(_loc2_.ringSmeltData.smeltTimes,param1);
         }
         else if(param1 == 2)
         {
            this._equipmentWindow.refreshSmeltBtn(_loc2_.magicSmeltData.smeltTimes,param1);
         }
      }
      
      private function refreshCommonInfo() : void
      {
         var _loc1_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         this._equipmentWindow.refreshCommonPanel(_loc1_.smeltCommonData);
      }
      
      public function refreshArtisan(param1:int) : void
      {
         var _loc2_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         this._equipmentWindow.updateArtisan(_loc2_.artisanOpenInfo,param1);
      }
      
      private function playCompleteHandler(param1:EquipmentEvent) : void
      {
         var _loc2_:Point = null;
         var _loc4_:String = null;
         var _loc7_:String = null;
         var _loc8_:int = 0;
         var _loc3_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         if(param1.smeltPos == 1)
         {
            this._equipmentWindow.refreshSmeltPanel(_loc3_.ringSmeltData,1,_loc3_.ringPrevQuality,_loc3_.level);
            _loc2_ = this._equipmentWindow.ringGlobalPoint;
            _loc4_ = StringUtil.substitute(Globalization.ronglianhuodewupin,this._ringQuality,this._ringItemName,this._ringItemColor,"\'#ecff1e\'");
         }
         else if(param1.smeltPos == 2)
         {
            this._equipmentWindow.refreshSmeltPanel(_loc3_.magicSmeltData,2,_loc3_.magicPrevQuality,_loc3_.level);
            _loc2_ = this._equipmentWindow.magicGlobalPoint;
            _loc4_ = StringUtil.substitute(Globalization.ronglianhuodewupin,this._magicQuality,this._magicItemName,this._magicItemColor,"\'#ecff1e\'");
         }
         this._equipmentWindow.refreshCommonPanel(_loc3_.smeltCommonData);
         var _loc5_:Array = _loc4_.match(/\<.+?\>/g);
         var _loc6_:String = _loc4_;
         for each(_loc7_ in _loc5_)
         {
            _loc6_ = _loc6_.replace(_loc7_,"");
         }
         _loc8_ = _loc6_.length * 14;
         _loc2_.x -= _loc8_ - 44 >> 1;
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc4_,
            "textFormat":TextFormatLib.format_0x00FF00_14px,
            "point":_loc2_
         });
         this._equipmentWindow.getItemBack("toBag",param1.smeltPos);
      }
      
      private function quickRefreshNum(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         if(param1 == 1)
         {
            this._equipmentWindow.lastNumRefresh(_loc4_.ringSmeltData,param1,param2,param3);
         }
         else if(param1 == 2)
         {
            this._equipmentWindow.lastNumRefresh(_loc4_.magicSmeltData,param1,param2,param3);
         }
      }
      
      private function quickCompleteHandler(param1:int, param2:int, param3:int) : void
      {
         var _loc5_:Point = null;
         var _loc6_:String = null;
         var _loc9_:String = null;
         var _loc10_:int = 0;
         var _loc4_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         if(param1 == 1)
         {
            if(this._equipmentWindow.startPoint == null || this._equipmentWindow.targetPoint == null)
            {
               return;
            }
            this._equipmentWindow.ringGrain.setGrain(this._equipmentWindow.startPoint,this._equipmentWindow.targetPoint);
         }
         else if(param1 == 2)
         {
            if(this._equipmentWindow.startPoint == null || this._equipmentWindow.targetPoint == null)
            {
               return;
            }
            this._equipmentWindow.magicGrain.setGrain(this._equipmentWindow.startPoint,this._equipmentWindow.targetPoint);
         }
         this._equipmentWindow.forbidBtn(param1);
         if(param1 == 1)
         {
            _loc5_ = this._equipmentWindow.ringGlobalPoint;
            this._equipmentWindow.refreshQuickSmelt(_loc4_.ringSmeltData,param1,_loc4_.level,param2,param3);
            _loc6_ = StringUtil.substitute(Globalization.yijianronglianhuode,this._ringItemName,this._ringItemColor);
         }
         else if(param1 == 2)
         {
            _loc5_ = this._equipmentWindow.magicGlobalPoint;
            this._equipmentWindow.refreshQuickSmelt(_loc4_.magicSmeltData,param1,_loc4_.level,param2,param3);
            _loc6_ = StringUtil.substitute(Globalization.yijianronglianhuode,this._magicItemName,this._magicItemColor);
         }
         this._equipmentWindow.refreshCommonPanel(_loc4_.smeltCommonData);
         var _loc7_:Array = _loc6_.match(/\<.+?\>/g);
         var _loc8_:String = _loc6_;
         for each(_loc9_ in _loc7_)
         {
            _loc8_ = _loc8_.replace(_loc9_,"");
         }
         _loc10_ = _loc8_.length * 14;
         if(_loc5_ != null)
         {
            _loc5_.y = _loc10_ + 80;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc6_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "point":_loc5_
            });
            this._equipmentWindow.getItemBack("toBag",param1);
         }
      }
      
      private function playBurstSwf(param1:int, param2:int) : void
      {
         this._equipmentWindow.playGradSwf(param1,param2);
      }
      
      private function smeltingHandler(param1:EquipmentEvent) : void
      {
         var _loc2_:int = param1.smeltType;
         var _loc3_:int = param1.smeltPos;
         var _loc4_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         var _loc5_:int = _loc4_.surplusSmeltNum;
         var _loc6_:Number = Number(MainData.getInstance().userData.belly_num);
         var _loc7_:int = SmeltManager.getSmeltBelly(_loc4_.level);
         var _loc8_:Number = Number(MainData.getInstance().userData.gold_num);
         var _loc9_:int = SmeltManager.getSmeltNeedGold(_loc2_);
         var _loc10_:Point = _loc3_ == 1 ? this._equipmentWindow.ringGlobalPoint : this._equipmentWindow.magicGlobalPoint;
         if(_loc4_.cdTime > 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.ronglianshijianlengque,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(_loc5_ <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.rongliancishuyongwan,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(_loc2_ == 0 && _loc6_ < _loc7_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.ronglianbeilibuzu,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(_loc2_ > 0 && _loc8_ < _loc9_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.ronglianjinbibuzu,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_START_SMELT,[_loc2_,_loc3_,_loc10_]);
      }
      
      private function quickProHandler(param1:EquipmentEvent) : void
      {
         var _confirmPOP:Function;
         var smeltType:int = 0;
         var smeltPos:int = 0;
         var surplusNum:int = 0;
         var needBelly:int = 0;
         var needGold:int = 0;
         var luckGold:int = 0;
         var _ringSmletNum:int = 0;
         var _magicSmletNum:int = 0;
         var point:Point = null;
         var e:EquipmentEvent = param1;
         smeltType = e.smeltType;
         smeltPos = e.smeltPos;
         var proxy:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         surplusNum = proxy.surplusSmeltNum;
         var userBelly:Number = Number(MainData.getInstance().userData.belly_num);
         needBelly = SmeltManager.getSmeltBelly(proxy.level) * surplusNum;
         var userGold:Number = Number(MainData.getInstance().userData.gold_num);
         needGold = SmeltManager.getSmeltNeedGold(smeltType) * surplusNum;
         luckGold = SmeltManager.getSmeltNeedGold(smeltType);
         _ringSmletNum = proxy.ringSmeltData.smeltTimes;
         _magicSmletNum = proxy.magicSmeltData.smeltTimes;
         point = smeltPos == 1 ? this._equipmentWindow.ringGlobalPoint : this._equipmentWindow.magicGlobalPoint;
         if(proxy.cdTime > 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.ronglianshijianlengque,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(surplusNum <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.rongliancishuyongwan,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(smeltType == 0 && userBelly < needBelly)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.ronglianbeilibuzu,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(smeltType > 0 && userGold < needGold)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.ronglianjinbibuzu,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(smeltType > 0 && userGold > needGold)
         {
            _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
            {
               var pop:ConfirmSwitchShowWindow = null;
               var dt:Array = null;
               var _check:Function = null;
               var _confirmCallback:Function = null;
               var popTXT:String = param1;
               var note:String = param2;
               var node:int = param3;
               var onlyName:String = param4;
               _check = function():void
               {
                  dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                  sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
               };
               _confirmCallback = function():void
               {
                  sendNotification(note,[smeltType,smeltPos,point,needBelly,needGold,luckGold,surplusNum,_ringSmletNum,_magicSmletNum]);
               };
               pop = PopUpCenter.confirmSwitchShowWin(getViewComponent() as UISprite,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
            };
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_QUICK_SMELT_EQUIP))
            {
               sendNotification(NoticeConst.CS_QUICK_SMELT,[smeltType,smeltPos,point,needBelly,needGold,luckGold,surplusNum,_ringSmletNum,_magicSmletNum]);
               return;
            }
            _confirmPOP(StringUtil.substitute(Globalization.yijianjinbitishi,needGold,surplusNum),NoticeConst.CS_QUICK_SMELT,CloseNoticeFuncNode.NODE_QUICK_SMELT_EQUIP,NoticeConst.CS_QUICK_SMELT);
         }
         else
         {
            sendNotification(NoticeConst.CS_QUICK_SMELT,[smeltType,smeltPos,point,needBelly,needGold,luckGold,surplusNum,_ringSmletNum,_magicSmletNum]);
         }
      }
      
      private function slotPlayCompleteHandler(param1:EquipmentEvent) : void
      {
         if(param1.smeltPos == 1)
         {
            this._ringSlotCompleteFlag = true;
         }
         else if(param1.smeltPos == 2)
         {
            this._magicSlotCompleteFlag = true;
         }
         sendNotification(NoticeConst.SC_SMELT_PLAY_COMPLETE);
      }
      
      private function productHandler(param1:EquipmentEvent) : void
      {
         var _loc2_:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         var _loc3_:int = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(_loc2_.cdTime > 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.ronglianshijianlengque,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(_loc3_ == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.beibaoyiman,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_START_PRODUCT,[param1.smeltPos]);
      }
      
      private function expireHandler(param1:EquipmentEvent) : void
      {
         sendNotification(NoticeConst.CS_REFRESH_ARTISON);
      }
      
      private function clearCdTimeHandler(param1:EquipmentEvent) : void
      {
         var userGold:Number = 0;
         var needGold:int = 0;
         var event:EquipmentEvent = param1;
         var proxy:EquipmentProxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         userGold = Number(MainData.getInstance().userData.gold_num);
         needGold = proxy.clearCdTimeGold;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.xiaochulengque,needGold),function():void
         {
            if(userGold >= needGold)
            {
               sendNotification(NoticeConst.CS_CLEAR_CDTIME);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.xiaochujinbibuzu,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         },null,0,true);
      }
      
      private function openArtisonHandler(param1:EquipmentEvent) : void
      {
         var proxy:EquipmentProxy = null;
         var userGold:Number = 0;
         var needGold:int = 0;
         var event:EquipmentEvent = param1;
         proxy = facade.retrieveProxy(EquipmentProxy.NAME) as EquipmentProxy;
         userGold = Number(MainData.getInstance().userData.gold_num);
         needGold = int(proxy.getOpenArtisonInfo()[1]);
         if(proxy.surGoldOpenArtisonNum <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.kaiqicishubuzu,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.kaiqigongjiangqueren,proxy.surGoldOpenArtisonNum,needGold),function():void
         {
            if(proxy.surGoldOpenArtisonNum <= 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.kaiqicishubuzu,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            if(userGold < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.kaiqijinbibuzu,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_OPEN_ARTISON);
         },null,0,true);
      }
      
      private function openBagHandler(param1:EquipmentEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         if(PopUpCenter.containsWin(ModuleName.module_backPack))
         {
            _loc2_.action = ModuleParams.act_Close;
         }
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new EquipmentProxy());
         facade.registerCommand(NoticeConst.CS_ENTER_EQUIPMENT_PRODUCT,EquipmentCommand);
         facade.registerCommand(NoticeConst.CS_LEVEL_CHANGE_PRODUCT,EquipmentCommand);
         facade.registerCommand(NoticeConst.CS_START_SMELT,EquipmentCommand);
         facade.registerCommand(NoticeConst.CS_START_PRODUCT,EquipmentCommand);
         facade.registerCommand(NoticeConst.CS_CLEAR_CDTIME,EquipmentCommand);
         facade.registerCommand(NoticeConst.CS_REFRESH_ARTISON,EquipmentCommand);
         facade.registerCommand(NoticeConst.CS_OPEN_ARTISON,EquipmentCommand);
         facade.registerCommand(NoticeConst.CS_QUICK_SMELT,EquipmentCommand);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         facade.removeProxy(EquipmentProxy.NAME);
         facade.removeCommand(NoticeConst.CS_ENTER_EQUIPMENT_PRODUCT);
         facade.removeCommand(NoticeConst.CS_LEVEL_CHANGE_PRODUCT);
         facade.removeCommand(NoticeConst.CS_START_SMELT);
         facade.removeCommand(NoticeConst.CS_START_PRODUCT);
         facade.removeCommand(NoticeConst.CS_CLEAR_CDTIME);
         facade.removeCommand(NoticeConst.CS_REFRESH_ARTISON);
         facade.removeCommand(NoticeConst.CS_OPEN_ARTISON);
         facade.removeCommand(NoticeConst.CS_QUICK_SMELT);
         MainData.getInstance().groupData.roleModle.unBindSetter("level",this.levelChangeHandler);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.SC_ENTER_EQUIPMENT_PRODUCT:
               MainData.getInstance().groupData.roleModle.bindSetter("level",this.levelChangeHandler);
               this.setSmeltInfo();
               break;
            case NoticeConst.SC_SMELT:
               this.refreshSmeltInfo(param1.getBody()[0],param1.getBody()[1]);
               break;
            case NoticeConst.SC_START_PRODUCT:
               _loc2_ = int(param1.getBody()[3]);
               this._equipmentWindow.getItemBack("play",param1.getBody()[3]);
               if(_loc2_ == 1)
               {
                  this._ringQuality = param1.getBody()[1];
                  this._ringItemName = param1.getBody()[2];
                  this._ringItemColor = param1.getBody()[4];
               }
               else if(_loc2_ == 2)
               {
                  this._magicQuality = param1.getBody()[1];
                  this._magicItemName = param1.getBody()[2];
                  this._magicItemColor = param1.getBody()[4];
               }
               break;
            case NoticeConst.SC_CLEAR_CDTIME:
               this.refreshCommonInfo();
               break;
            case NoticeConst.SC_REFRESH_ARTISON:
               this.refreshCommonInfo();
               this.refreshArtisan(0);
               break;
            case NoticeConst.SC_OPEN_ARTISON:
               this.refreshArtisan(param1.getBody()[0]);
               break;
            case NoticeConst.STAGE_RESIZE:
               this._equipmentWindow.setEquipmentUIPoint();
               break;
            case NoticeConst.SC_SMELT_PLAY_COMPLETE:
               if(this._ringSlotCompleteFlag)
               {
                  this.refreshSmeltBtnStatus(1);
                  this._ringSlotCompleteFlag = false;
               }
               if(this._magicSlotCompleteFlag)
               {
                  this.refreshSmeltBtnStatus(2);
                  this._magicSlotCompleteFlag = false;
               }
               break;
            case NoticeConst.SC_QUICK_SEMLT:
               _loc2_ = int(param1.getBody()[3]);
               _loc3_ = int(param1.getBody()[5]);
               _loc4_ = int(param1.getBody()[6]);
               if(_loc2_ == 1)
               {
                  this._ringQuality = param1.getBody()[1];
                  this._ringItemName = param1.getBody()[2];
                  this._ringItemColor = param1.getBody()[4];
               }
               else if(_loc2_ == 2)
               {
                  this._magicQuality = param1.getBody()[1];
                  this._magicItemName = param1.getBody()[2];
                  this._magicItemColor = param1.getBody()[4];
               }
               this.quickCompleteHandler(_loc2_,_loc3_,_loc4_);
               break;
            case NoticeConst.SC_QUICK_BURST:
               _loc4_ = int(param1.getBody()[0]);
               _loc5_ = int(param1.getBody()[1]);
               this.playBurstSwf(_loc4_,_loc5_);
               break;
            case NoticeConst.SC_LAST_NUM_REFRESH:
               _loc6_ = int(param1.getBody()[0]);
               _loc4_ = int(param1.getBody()[1]);
               _loc7_ = int(param1.getBody()[2]);
               this.quickRefreshNum(_loc6_,_loc4_,_loc7_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ENTER_EQUIPMENT_PRODUCT,NoticeConst.SC_START_PRODUCT,NoticeConst.SC_CLEAR_CDTIME,NoticeConst.SC_REFRESH_ARTISON,NoticeConst.SC_OPEN_ARTISON,NoticeConst.STAGE_RESIZE,NoticeConst.SC_LEVEL_CHANGE_PRODUCT,NoticeConst.SC_SMELT_PLAY_COMPLETE,NoticeConst.SC_SMELT,NoticeConst.SC_QUICK_SEMLT,NoticeConst.SC_QUICK_BURST,NoticeConst.SC_LAST_NUM_REFRESH];
      }
   }
}

