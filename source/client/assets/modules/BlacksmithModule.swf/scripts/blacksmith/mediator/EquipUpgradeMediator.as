package blacksmith.mediator
{
   import blacksmith.command.EquipHammeringCommand;
   import blacksmith.proxy.BlacksmithProxy;
   import blacksmith.ui.EquipUpWin;
   import blacksmith.ui.HammeringDescWin;
   import blacksmith.ui.PreviewEqupmentWin;
   import blacksmith.ui.UnusedEquipmentList;
   import blacksmith.xmlParser.EquipUpgradeManager;
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.items.Equipment;
   import game.manager.AssetManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class EquipUpgradeMediator extends PirateMediator
   {
      
      public static const NAME:String = "blacksmith.mediator.EquipUpgradeMediator";
      
      private var selectEquip:Equipment;
      
      public function EquipUpgradeMediator(param1:Object = null)
      {
         super(NAME,param1);
         EquipUpWin(param1).showHander = this.showHandler;
         EquipUpWin(param1).ui.bagEquip.addEventListener(UnusedEquipmentList.SELECT_EQUIP,this.bagSelectEquipHandler);
         EquipUpWin(param1).ui.upSp.btn_make.addEventListener(MouseEvent.CLICK,this.makeEquipHandler);
         EquipUpWin(param1).ui.upSp.btn_look.addEventListener(MouseEvent.CLICK,this.lookEquipHandler);
         EquipUpWin(param1).ui.upSp.btn_help.addEventListener(MouseEvent.CLICK,this.helpEquipHandler);
         EquipUpWin(param1).glodUI.bagEquip.addEventListener(UnusedEquipmentList.SELECT_EQUIP,this.bagGoldSelectEquipHandler);
         EquipUpWin(param1).glodUI.upSp.btn_make.addEventListener(MouseEvent.CLICK,this.makeGoldEquipHandler);
         EquipUpWin(param1).glodUI.upSp.btn_look.addEventListener(MouseEvent.CLICK,this.lookEquipHandler);
         EquipUpWin(param1).glodUI.upSp.btn_help.addEventListener(MouseEvent.CLICK,this.helpEquipHandler);
      }
      
      private function helpEquipHandler(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp("HammeringDescWin",new HammeringDescWin(),true,true);
      }
      
      private function lookEquipHandler(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp("PreviewEqupmentWin",new PreviewEqupmentWin(),true,true);
      }
      
      private function showHandler(param1:Object) : void
      {
         EquipUpWin(viewComponent).ui.mouseChildren = true;
         EquipUpWin(viewComponent).glodUI.mouseChildren = true;
         var _loc2_:BlacksmithProxy = facade.retrieveProxy(BlacksmithProxy.NAME) as BlacksmithProxy;
         EquipUpWin(viewComponent).ui.bagEquip.setInfo(_loc2_.getCanUpEquipmentsFromUserBag(),true);
         EquipUpWin(viewComponent).glodUI.bagEquip.setInfo(_loc2_.getCanGoldUpEquipmentsFromUserBag(),true);
      }
      
      private function makeEquipHandler(param1:MouseEvent) : void
      {
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Array = null;
         var _loc2_:int = int(IEquipmentInterface(this.selectEquip.template).upID);
         var _loc3_:int = EquipUpgradeManager.instance.getAimItem(_loc2_);
         var _loc4_:IEquipmentInterface = ItemManager.getInstance().getItemTemplate(String(_loc3_)) as IEquipmentInterface;
         var _loc5_:int = int(_loc4_.lvLimit);
         var _loc6_:int = int(MainData.getInstance().groupData.roleModle.level);
         if(_loc6_ < _loc5_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipUpgrade.34"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(EquipUpgradeManager.instance.getUpNeedBelly(_loc2_) > MainData.getInstance().userData.belly_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipUpgrade.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(EquipUpgradeManager.instance.getUpNeedExperience(_loc2_) > MainData.getInstance().userData.experience_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipUpgrade.7"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(EquipUpgradeManager.instance.getUpNeedSoul(_loc2_) > MainData.getInstance().userData._purpleSoul)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipUpgrade.6"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         _loc7_ = EquipUpgradeManager.instance.getNeedItems(_loc2_);
         _loc8_ = int(_loc7_.length);
         _loc9_ = 0;
         while(_loc9_ < _loc8_)
         {
            if(_loc7_[_loc9_] != "")
            {
               _loc10_ = _loc7_[_loc9_].split("|");
               if(MainData.getInstance().bagData.userBag.numItems(_loc10_[0]) < _loc10_[1])
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("equipUpgrade.5"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
            }
            _loc9_++;
         }
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            sendNotification(NoticeConst.CS_HAMMERING_EQUIP,{
               "upID":_loc2_,
               "equipID":this.selectEquip.item_id,
               "isGold":false
            });
         }
      }
      
      public function makeGoldEquipHandler(param1:MouseEvent) : void
      {
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Array = null;
         var _loc2_:int = int(IEquipmentInterface(this.selectEquip.template).upID);
         var _loc3_:int = EquipUpgradeManager.instance.getAimItem(_loc2_);
         var _loc4_:IEquipmentInterface = ItemManager.getInstance().getItemTemplate(String(_loc3_)) as IEquipmentInterface;
         var _loc5_:int = int(_loc4_.lvLimit);
         var _loc6_:int = int(MainData.getInstance().groupData.roleModle.level);
         if(_loc6_ < _loc5_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipUpgrade.34"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(EquipUpgradeManager.instance.getUpNeedBelly(_loc2_) > MainData.getInstance().userData.belly_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipUpgrade.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(EquipUpgradeManager.instance.getUpNeedExperience(_loc2_) > MainData.getInstance().userData.experience_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipUpgrade.7"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(EquipUpgradeManager.instance.getUpNeedSoul(_loc2_) > MainData.getInstance().userData._purpleSoul)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipUpgrade.6"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         _loc7_ = EquipUpgradeManager.instance.getNeedItems(_loc2_);
         _loc8_ = int(_loc7_.length);
         _loc9_ = 0;
         while(_loc9_ < _loc8_)
         {
            if(_loc7_[_loc9_] != "")
            {
               _loc10_ = _loc7_[_loc9_].split("|");
               if(MainData.getInstance().bagData.userBag.numItems(_loc10_[0]) < _loc10_[1])
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("equipUpgrade.5"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
            }
            _loc9_++;
         }
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            sendNotification(NoticeConst.CS_HAMMERING_EQUIP,{
               "upID":_loc2_,
               "equipID":this.selectEquip.item_id,
               "isGold":true
            });
         }
      }
      
      private function bagGoldSelectEquipHandler(param1:DataEvent) : void
      {
         this.selectEquip = ItemManager.getInstance().getItemInstanceByID(int(param1.data)) as Equipment;
         var _loc2_:int = int(IEquipmentInterface(this.selectEquip.template).upID);
         EquipUpWin(viewComponent).glodUI.upSp.clearEquipInfo();
         if(_loc2_ == 0)
         {
            this.selectEquip = null;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipUpgrade.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         EquipUpWin(viewComponent).glodUI.upSp.setUpEquipInfo(this.selectEquip);
      }
      
      private function bagSelectEquipHandler(param1:DataEvent) : void
      {
         this.selectEquip = ItemManager.getInstance().getItemInstanceByID(int(param1.data)) as Equipment;
         var _loc2_:int = int(IEquipmentInterface(this.selectEquip.template).upID);
         EquipUpWin(viewComponent).ui.upSp.clearEquipInfo();
         if(_loc2_ == 0)
         {
            this.selectEquip = null;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipUpgrade.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         EquipUpWin(viewComponent).ui.upSp.setUpEquipInfo(this.selectEquip);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var aimItemID:int = 0;
         var isGold:Boolean = false;
         var mc1:MovieClip = null;
         var mc2:MovieClip = null;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case NoticeConst.SC_HAMMERING_EQUIP:
               EquipUpWin(viewComponent).ui.mouseChildren = false;
               EquipUpWin(viewComponent).glodUI.mouseChildren = false;
               aimItemID = EquipUpgradeManager.instance.getAimItem(int(notification.getBody()[0]));
               isGold = Boolean(notification.getBody()[1]);
               mc1 = AssetManager.getMc("EquipUpMC");
               mc2 = AssetManager.getMc("EquipUpMC");
               mc2.addFrameScript(mc2.totalFrames - 1,function playOver2():void
               {
                  mc2.stop();
                  mc2.parent && mc2.parent.removeChild(mc2);
                  mc2 = null;
               });
               mc1.addFrameScript(mc1.totalFrames - 1,function playOver():void
               {
                  playMakeMC(aimItemID,isGold);
                  mc1.stop();
                  mc1.parent && mc1.parent.removeChild(mc1);
                  mc1 = null;
               });
               mc1.x = 287.75;
               mc1.y = 50.75;
               mc2.x = 119.75;
               mc2.y = 50.75;
               if(isGold)
               {
                  EquipUpWin(viewComponent).glodUI.upSp.addChild(mc2);
                  EquipUpWin(viewComponent).glodUI.upSp.addChild(mc1);
               }
               else
               {
                  EquipUpWin(viewComponent).ui.upSp.addChild(mc2);
                  EquipUpWin(viewComponent).ui.upSp.addChild(mc1);
               }
         }
      }
      
      public function playMakeMC(param1:int, param2:Boolean) : void
      {
         var proxy:BlacksmithProxy = null;
         var mc:MovieClip = null;
         var aimItemID:int = param1;
         var isGold:Boolean = param2;
         if(!viewComponent)
         {
            return;
         }
         proxy = facade.retrieveProxy(BlacksmithProxy.NAME) as BlacksmithProxy;
         mc = AssetManager.getMc("MakeSuccessMC");
         mc.addFrameScript(mc.totalFrames - 1,function playOver():void
         {
            var _loc1_:String = StringUtil.substitute(Globalization.getString("equipUpgrade.19"),MessageReceive.getItemColorName(aimItemID));
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc1_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            EquipUpWin(viewComponent).ui.bagEquip.clearSelect();
            EquipUpWin(viewComponent).ui.bagEquip.setInfo(proxy.getCanUpEquipmentsFromUserBag(),true);
            EquipUpWin(viewComponent).ui.upSp.clearEquipInfo();
            EquipUpWin(viewComponent).ui.mouseChildren = true;
            EquipUpWin(viewComponent).glodUI.bagEquip.clearSelect();
            EquipUpWin(viewComponent).glodUI.bagEquip.setInfo(proxy.getCanGoldUpEquipmentsFromUserBag(),true);
            EquipUpWin(viewComponent).glodUI.upSp.clearEquipInfo();
            EquipUpWin(viewComponent).glodUI.mouseChildren = true;
            mc.stop();
            mc.parent && mc.parent.removeChild(mc);
            mc = null;
         });
         mc.x = 146;
         mc.y = 140;
         if(isGold)
         {
            viewComponent && EquipUpWin(viewComponent).glodUI.upSp.addChild(mc);
         }
         else
         {
            viewComponent && EquipUpWin(viewComponent).ui.upSp.addChild(mc);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_HAMMERING_EQUIP];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_HAMMERING_EQUIP,EquipHammeringCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_HAMMERING_EQUIP);
      }
   }
}

