package strengthen.mvc.view
{
   import flash.display.DisplayObject;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.items.Equipment;
   import game.items.framework.templates.Template_Equipment;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.strengthen.StrengthenManager;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.tab.TabButton;
   import mmo.ui.control.window.VIPPopWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import strengthen.events.HeritageEquipEvent;
   import strengthen.mvc.view.mc.HeritageEquipSlot;
   import util.Globalization;
   
   public class HeritagePanel extends UISprite
   {
      
      public static const EQUIP_CHUANCHENG:String = "equipChuancheng";
      
      private var srcSlot:HeritageEquipSlot;
      
      private var targSlot:HeritageEquipSlot;
      
      private var aimSrcSlot:HeritageEquipSlot;
      
      private var aimTargSlot:HeritageEquipSlot;
      
      private var srcItem:SlotItem;
      
      private var targItem:SlotItem;
      
      public var txt_cost:Label;
      
      private var btn_select:TabButton;
      
      public var btn_explain:Button;
      
      public var btn_chuancheng:DisplayObject;
      
      public var arm_enchanse:Object;
      
      public var reforge_lv:int;
      
      public function HeritagePanel()
      {
         super();
         this.initMC();
         this.btn_explain.addEventListener(MouseEvent.CLICK,this.openExplainHandler);
         this.btn_chuancheng.addEventListener(MouseEvent.CLICK,this.chuanchengHandler);
         this.btn_select.addEventListener(MouseEvent.CLICK,this.selectSuccess_Handler,false,100);
      }
      
      public function setData(param1:int) : void
      {
         this.txt_cost.text = param1 == 0 ? Globalization.getString("Strengthen.81") : param1 + Globalization.jinbi;
      }
      
      public function updateItemHandler(param1:Equipment) : void
      {
         if(Boolean(this.srcItem) && this.srcItem.item.item_id == param1.item_id)
         {
            this.srcItem.item = param1;
            this.setSrcEquipHandler(new HeritageEquipEvent(HeritageEquipEvent.SET_HERITAGE_QUEIP,this.srcItem));
         }
         else if(Boolean(this.targItem) && this.targItem.item.item_id == param1.item_id)
         {
            this.targItem.item = param1;
            this.setTargEquipHandler(new HeritageEquipEvent(HeritageEquipEvent.SET_HERITAGE_QUEIP,this.targItem));
         }
      }
      
      public function clearTransfer() : void
      {
         this.srcItem = null;
         this.targItem = null;
         this.srcSlot.clearInfo();
         this.targSlot.clearInfo();
      }
      
      public function clearInfo() : void
      {
         this.clearTransfer();
         this.aimSrcSlot.clearInfo();
         this.aimTargSlot.clearInfo();
      }
      
      private function selectSuccess_Handler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         param1.stopImmediatePropagation();
         if(this.btn_select.isCheck)
         {
            this.btn_select.isCheck = false;
            if(Boolean(this.srcItem) && Boolean(this.targItem))
            {
               Equipment(SlotItem(this.aimSrcSlot.slotItem).item).setTransferEnchanse(Equipment(this.srcItem.item).arm_enchanse);
               Equipment(SlotItem(this.aimTargSlot.slotItem).item).setTransferEnchanse(Equipment(this.targItem.item).arm_enchanse);
            }
         }
         else
         {
            this.btn_select.isCheck = true;
            if(Boolean(this.srcItem) && Boolean(this.targItem))
            {
               _loc2_ = Equipment(this.srcItem.item).arm_enchanse.length + Equipment(this.targItem.item).arm_enchanse.length;
               if(Equipment(this.targItem.item).getCurrentMaxSlotNum() >= _loc2_)
               {
                  Equipment(SlotItem(this.aimSrcSlot.slotItem).item).setTransferEnchanse(null);
                  Equipment(SlotItem(this.aimTargSlot.slotItem).item).setTransferEnchanse(Equipment(this.targItem.item).arm_enchanse.concat(Equipment(this.srcItem.item).arm_enchanse));
               }
            }
         }
      }
      
      private function chuanchengHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:VIPPopWindow = null;
         var _loc4_:int = 0;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            if(!VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getTransferVIP())
            {
               _loc3_ = new VIPPopWindow(Globalization.getString("Strengthen.82"),null);
               PopUpCenter.addPopUp(Guid.getUID(),_loc3_,true,true);
               return;
            }
            if(this.srcItem == null || this.targItem == null)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.83"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(Equipment(this.srcItem.item).reinforce_level < Equipment(this.targItem.item).reinforce_level)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.84"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(this.btn_select.isCheck)
            {
               _loc4_ = Equipment(this.srcItem.item).arm_enchanse.length + Equipment(this.targItem.item).arm_enchanse.length;
               if(Equipment(this.targItem.item).getCurrentMaxSlotNum() < _loc4_)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("Strengthen.85"),this.targItem.item.name),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
            }
            _loc2_ = Boolean(this.btn_select.isCheck);
            dispatchEvent(new DataEvent(EQUIP_CHUANCHENG,false,false,this.srcItem.item.item_id + "_" + this.targItem.item.item_id + "_" + int(this.btn_select.isCheck)));
         }
      }
      
      private function openExplainHandler(param1:MouseEvent) : void
      {
         var _loc2_:HeritageExplanationWin = new HeritageExplanationWin();
         PopUpCenter.addPopUp(Guid.getUID(),_loc2_,true,true);
      }
      
      private function setTargEquipHandler(param1:HeritageEquipEvent) : void
      {
         this.targItem = param1.slotItem;
         if(this.targItem == null)
         {
            this.aimSrcSlot.clearInfo();
            this.aimTargSlot.clearInfo();
            return;
         }
         if(Boolean(this.srcItem) && this.srcItem.item == this.targItem.item)
         {
            this.srcItem = null;
            this.srcSlot.clearInfo();
            this.aimSrcSlot.clearInfo();
            this.aimTargSlot.clearInfo();
            this.targSlot.setItem(this.targItem,false,true,true,false);
            return;
         }
         if(this.checkItem(this.srcItem != null))
         {
            this.targSlot.setItem(this.targItem,false,true,true,false);
            this.setTransferInfo();
         }
         else
         {
            this.targItem = null;
         }
      }
      
      private function setSrcEquipHandler(param1:HeritageEquipEvent) : void
      {
         this.srcItem = param1.slotItem;
         if(this.srcItem == null)
         {
            this.aimSrcSlot.clearInfo();
            this.aimTargSlot.clearInfo();
            return;
         }
         if(Boolean(this.targItem) && this.srcItem.item == this.targItem.item)
         {
            this.targItem = null;
            this.targSlot.clearInfo();
            this.aimSrcSlot.clearInfo();
            this.aimTargSlot.clearInfo();
            this.srcSlot.setItem(this.srcItem,false,true,true,false);
            return;
         }
         if(this.checkItem(this.targItem != null))
         {
            this.srcSlot.setItem(this.srcItem,false,true,true,false);
            this.setTransferInfo();
         }
         else
         {
            this.srcItem = null;
         }
      }
      
      private function setTransferInfo() : void
      {
         var _loc1_:SlotItem = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:SlotItem = null;
         if(Boolean(this.srcItem) && Boolean(this.targItem))
         {
            _loc1_ = new SlotItem();
            _loc1_.item = Equipment(this.srcItem.item).clone();
            Equipment(_loc1_.item).reinforce_level = 0;
            this.btn_select.isCheck && Equipment(_loc1_.item).setTransferEnchanse(null);
            this.aimSrcSlot.setItem(_loc1_,false,false,false,false);
            _loc2_ = int(Equipment(this.srcItem.item).getReinforceNum());
            _loc3_ = int(IEquipmentInterface(this.targItem.item.template).strengthenFeeID);
            _loc4_ = int(StrengthenManager.getItemReforceLVByBelly(_loc3_,_loc2_));
            _loc5_ = new SlotItem();
            _loc5_.item = Equipment(this.targItem.item).clone();
            Equipment(_loc5_.item).reinforce_level = _loc4_;
            this.btn_select.isCheck && Equipment(_loc5_.item).setTransferEnchanse(Equipment(this.targItem.item).arm_enchanse.concat(Equipment(this.srcItem.item).arm_enchanse));
            this.aimTargSlot.setItem(_loc5_,false,false,false,false);
         }
         else
         {
            this.aimSrcSlot.clearInfo();
            this.aimTargSlot.clearInfo();
         }
      }
      
      private function setTargetSlot(param1:HeritageEquipSlot, param2:Equipment) : void
      {
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.item = param2.clone();
         param1.setItem(_loc3_,false,false,false,false);
      }
      
      private function checkItem(param1:Boolean) : Boolean
      {
         var _loc2_:VIPPopWindow = null;
         if(!VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getTransferVIP())
         {
            _loc2_ = new VIPPopWindow(Globalization.getString("Strengthen.82"),null);
            PopUpCenter.addPopUp(Guid.getUID(),_loc2_,true,true);
            return false;
         }
         if(param1 && Template_Equipment(this.srcItem.item.template).type != Template_Equipment(this.targItem.item.template).type)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.75"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return false;
         }
         if(param1 && this.srcItem.item.quality > this.targItem.item.quality)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.86"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return false;
         }
         if(param1 && this.srcItem.item.quality + 1 < this.targItem.item.quality)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.87"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return false;
         }
         if(param1 && Equipment(this.srcItem.item).reinforce_level < Equipment(this.targItem.item).reinforce_level)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.88"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return false;
         }
         return true;
      }
      
      private function initMC() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(206,416);
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("formation_bg");
         _loc2_.x = 9;
         _loc2_.y = 26;
         _loc2_.setSize(192,254);
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("Strengthen.65"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.x = 12;
         _loc3_.y = 2;
         _loc3_.width = 180;
         addChild(_loc3_);
         this.srcSlot = new HeritageEquipSlot(UIManager.getUISkin("fu_equip"));
         this.srcSlot.x = 20;
         this.srcSlot.y = 50;
         this.srcSlot.addEventListener(HeritageEquipEvent.SET_HERITAGE_QUEIP,this.setSrcEquipHandler);
         addChild(this.srcSlot);
         _loc2_ = UIManager.getUISkin("chuancheng");
         _loc2_.x = 84;
         _loc2_.y = 56;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("arrow_left");
         _loc2_.x = 77;
         _loc2_.y = 70;
         addChild(_loc2_);
         this.targSlot = new HeritageEquipSlot(UIManager.getUISkin("main_equip"));
         this.targSlot.x = 138;
         this.targSlot.y = 50;
         this.targSlot.addEventListener(HeritageEquipEvent.SET_HERITAGE_QUEIP,this.setTargEquipHandler);
         addChild(this.targSlot);
         _loc2_ = UIManager.getUISkin("arrow_down");
         _loc2_.x = 30;
         _loc2_.y = 134;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("arrow_down");
         _loc2_.x = 152;
         _loc2_.y = 134;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("chuancheng_hou");
         _loc2_.x = 62;
         _loc2_.y = 140;
         addChild(_loc2_);
         this.aimSrcSlot = new HeritageEquipSlot(UIManager.getUISkin("weizhi_equip"));
         this.aimSrcSlot.x = 20;
         this.aimSrcSlot.y = 204;
         this.aimSrcSlot.setItem(null,false,false,false,false);
         addChild(this.aimSrcSlot);
         this.aimTargSlot = new HeritageEquipSlot(UIManager.getUISkin("weizhi_equip"));
         this.aimTargSlot.x = 138;
         this.aimTargSlot.y = 204;
         this.aimTargSlot.setItem(null,false,false,false,false);
         addChild(this.aimTargSlot);
         _loc2_ = UIManager.getUISkin("text_bg_2");
         _loc2_.setSize(192,22);
         _loc2_.x = 8;
         _loc2_.y = 294;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("text_bg_2");
         _loc2_.setSize(192,22);
         _loc2_.x = 8;
         _loc2_.y = 325;
         addChild(_loc2_);
         var _loc4_:Label = new Label(Globalization.getString("Strengthen.71"),TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         _loc4_.x = 56;
         _loc4_.y = 296;
         addChild(_loc4_);
         this.txt_cost = new Label("",TextFormatLib.format_0xFFF600_12px,[FilterLib.glow_0x272727]);
         this.txt_cost.x = 116;
         this.txt_cost.y = 296;
         addChild(this.txt_cost);
         this.btn_select = new TabButton("",UIManager.getMultiUISkin("btn_check"),Guid.getUID());
         this.btn_select.x = 42;
         this.btn_select.y = 330;
         addChild(this.btn_select);
         var _loc5_:Label = new Label(Globalization.getString("Strengthen.72"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 58;
         _loc5_.y = 328;
         addChild(_loc5_);
         this.btn_explain = new Button(Globalization.getString("Strengthen.73"),TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("button_big"));
         this.btn_explain.x = 22;
         this.btn_explain.y = 362;
         addChild(this.btn_explain);
         this.btn_chuancheng = new Button(Globalization.getString("Strengthen.74"),TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("button_big"));
         this.btn_chuancheng.x = 120;
         this.btn_chuancheng.y = 362;
         addChild(this.btn_chuancheng);
      }
   }
}

