package blacksmith.ui
{
   import blacksmith.events.RefreshEvent;
   import blacksmith.events.ShiftEvent;
   import blacksmith.mc.EquipPotentialityUI;
   import blacksmith.mc.ItemIcon;
   import blacksmith.xmlParser.PotentialityManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.Environment;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Equipment;
   import game.manager.AssetManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class RefreshPanelComponet extends Sprite
   {
      
      private var _ui:EquipPotentialityUI;
      
      private var _equipment:Equipment;
      
      public function RefreshPanelComponet()
      {
         super();
         this._ui = new EquipPotentialityUI();
         addChild(this._ui);
         this.clear();
         this._ui.tabPanel.addEventListener(TabEvent.Tab_IndexChange,this.onTab);
         this._ui.refreshSp.refresh_btn.addEventListener(MouseEvent.CLICK,this.refreshHandler);
         this._ui.refreshSp.getIt_btn.addEventListener(MouseEvent.CLICK,this.getItHandler);
         this._ui.addEventListener("changRadio",this.changeRadioHandler);
         this._ui.shiftPotentMC.left_icon_ldr.addEventListener(ItemIcon.EVENT_DROPITEM,this.dropLeftShiftHandler);
         this._ui.shiftPotentMC.right_icon_ldr.addEventListener(ItemIcon.EVENT_DROPITEM,this.dropRightShiftedHandler);
         this._ui.shiftPotentMC.addEventListener(ItemIcon.CLEARINFO,this.resetShiftHandler);
         this._ui.btn_shift.addEventListener(MouseEvent.CLICK,this.potentialityShiftHandler);
         this.onTab(null);
      }
      
      private function resetShiftHandler(param1:Event) : void
      {
         this._ui.btn_shift.enabled = false;
      }
      
      private function potentialityShiftHandler(param1:MouseEvent) : void
      {
         if(PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            return;
         }
         var _loc2_:Item = this._ui.shiftPotentMC.left_icon_ldr.dropItem;
         var _loc3_:Item = this._ui.shiftPotentMC.right_icon_ldr.dropItem;
         this.dispatchEvent(new ShiftEvent(ShiftEvent.SHIFT_POTENTIALITY,_loc2_.item_id,_loc3_.item_id,this._ui.selectedShiftIndex));
      }
      
      private function dropRightShiftedHandler(param1:Event) : void
      {
         var _loc2_:Equipment = this._ui.shiftPotentMC.right_icon_ldr.dropItem as Equipment;
         var _loc3_:Equipment = this._ui.shiftPotentMC.left_icon_ldr.dropItem as Equipment;
         var _loc4_:Equipment = this._ui.shiftPotentMC.right_icon_ldr.item as Equipment;
         if(Boolean(_loc3_) && (_loc3_.quality > _loc2_.quality || Template_Equipment(_loc3_.template).lvLimit > Template_Equipment(_loc2_.template).lvLimit))
         {
            this._ui.shiftPotentMC.right_icon_ldr.dropItem = _loc4_ ? _loc4_ : null;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fresh.21"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(this.checkPotentMaxValueIsExceed(_loc3_,_loc2_))
         {
            this._ui.shiftPotentMC.right_icon_ldr.dropItem = _loc4_ ? _loc4_ : null;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fresh.26"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.dealDropItem(this._ui.shiftPotentMC.right_icon_ldr,this._ui.shiftPotentMC.left_icon_ldr,_loc4_);
      }
      
      private function dropLeftShiftHandler(param1:Event) : void
      {
         var _loc2_:Equipment = this._ui.shiftPotentMC.right_icon_ldr.dropItem as Equipment;
         var _loc3_:Equipment = this._ui.shiftPotentMC.left_icon_ldr.dropItem as Equipment;
         var _loc4_:Equipment = this._ui.shiftPotentMC.left_icon_ldr.item as Equipment;
         if(Boolean(_loc2_) && (_loc3_.quality > _loc2_.quality || Template_Equipment(_loc3_.template).lvLimit > Template_Equipment(_loc2_.template).lvLimit))
         {
            this._ui.shiftPotentMC.left_icon_ldr.dropItem = _loc4_ ? _loc4_ : null;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fresh.21"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(Boolean(_loc3_) && _loc3_.potentiality.length == 0)
         {
            this._ui.shiftPotentMC.left_icon_ldr.dropItem = _loc4_ ? _loc4_ : null;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fresh.25"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(this.checkPotentMaxValueIsExceed(_loc3_,_loc2_))
         {
            this._ui.shiftPotentMC.left_icon_ldr.dropItem = _loc4_ ? _loc4_ : null;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fresh.26"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.dealDropItem(this._ui.shiftPotentMC.left_icon_ldr,this._ui.shiftPotentMC.right_icon_ldr,_loc4_);
      }
      
      private function dealDropItem(param1:ItemIcon, param2:ItemIcon, param3:Equipment) : void
      {
         var _loc5_:Equipment = null;
         var _loc6_:String = null;
         if(param1.dropItem == null)
         {
            return;
         }
         if(Equipment(param1.dropItem).quality < 5)
         {
            param1.dropItem = param3 ? param3 : null;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fresh.24"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!Equipment(param1.dropItem).canRefresh())
         {
            param1.dropItem = param3 ? param3 : null;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fresh.20"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(param1.dropItem == param2.dropItem)
         {
            param2.dropItem = null;
            if(param2 == this._ui.shiftPotentMC.left_icon_ldr)
            {
               this._ui.shiftPotentMC.clearLeft();
            }
            else
            {
               this._ui.shiftPotentMC.clearRight();
            }
         }
         if(Boolean(param2.dropItem) && Template_Equipment(param1.dropItem.template).type != Template_Equipment(param2.dropItem.template).type)
         {
            param1.dropItem = param3 ? param3 : null;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fresh.19"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc4_:int = this.getEquipmentsMaxPotentialNum(Equipment(param1.dropItem));
         if(param1 == this._ui.shiftPotentMC.left_icon_ldr)
         {
            this._ui.shiftPotentMC.setLeft(Equipment(param1.dropItem),_loc4_);
         }
         else
         {
            this._ui.shiftPotentMC.setRight(Equipment(param1.dropItem),_loc4_);
         }
         this._ui.btn_shift.enabled = param2.dropItem != null;
         if(Boolean(param1.dropItem) && Boolean(param2.dropItem))
         {
            param3 = this._ui.shiftPotentMC.left_icon_ldr.dropItem as Equipment;
            _loc5_ = this._ui.shiftPotentMC.right_icon_ldr.dropItem as Equipment;
            _loc6_ = this.getEquipShiftPotentialListInfo(param3,_loc5_);
            this._ui.shiftPotentMC.setAimPotentialList(_loc6_);
         }
      }
      
      private function getEquipShiftPotentialListInfo(param1:Equipment, param2:Equipment) : String
      {
         var _loc5_:String = null;
         var _loc6_:IAffix = null;
         var _loc3_:int = int(Template_Equipment(param2.template).randomPotentialityID);
         var _loc4_:String = "";
         for(_loc5_ in param1.potentiality)
         {
            if(PotentialityManager.getInstance().hasPotentialityByID(_loc3_,int(_loc5_)))
            {
               _loc6_ = AffixManager.creatAffix(int(_loc5_),param1.potentiality[_loc5_]);
               _loc4_ += _loc6_.print() + "\n";
            }
         }
         return _loc4_;
      }
      
      private function checkPotentMaxValueIsExceed(param1:Equipment, param2:Equipment) : Boolean
      {
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(param1 == null || param2 == null)
         {
            return false;
         }
         var _loc3_:int = int(Template_Equipment(param2.template).randomPotentialityID);
         var _loc4_:int = int(Template_Equipment(param1.template).randomPotentialityID);
         var _loc5_:String = "";
         for(_loc6_ in param1.potentiality)
         {
            if(PotentialityManager.getInstance().hasPotentialityByID(_loc3_,int(_loc6_)))
            {
               _loc7_ = PotentialityManager.getInstance().getPotentialityMaxValue(_loc3_,4,int(_loc6_));
               _loc8_ = PotentialityManager.getInstance().getPotentialityMaxValue(_loc4_,4,int(_loc6_));
               if(_loc8_ > _loc7_)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      private function changeRadioHandler(param1:Event) : void
      {
         this._equipment && this._ui.refreshSp.freshMaxPotentialList(this._equipment,this._ui.selectedTypeIndex);
      }
      
      private function onTab(param1:Event) : void
      {
         if(this.getState() == 0)
         {
            this._ui.refreshSp.visible = true;
            this._equipment && this._ui.refreshSp.setRight(this._equipment,this.getEquipmentsMaxPotentialNum(this._equipment),true,this._ui.selectedTypeIndex);
            this._ui.instruction.setTile(Globalization.getString("blackSmith.21"));
            this._ui.instruction.setInfo(Globalization.getString("blackSmith.3") + "\n" + Globalization.getString("blackSmith.22"));
         }
         else if(this.getState() == 1)
         {
            this._ui.refreshSp.visible = true;
            this._equipment && this._ui.refreshSp.setRight(this._equipment,this.getEquipmentsMaxPotentialNum(this._equipment),false,this._ui.selectedTypeIndex);
            this._ui.instruction.setTile(Globalization.getString("blackSmith.21"));
            this._ui.instruction.setInfo(Globalization.getString("blackSmith.4") + "\n" + Globalization.getString("blackSmith.23"));
         }
         else if(this.getState() == 2)
         {
            this._ui.refreshSp.visible = false;
            this._ui.instruction.setTile(Globalization.getString("blackSmith.36"),"left");
            this._ui.instruction.setInfo(Globalization.getString("blackSmith.37"),"left");
         }
      }
      
      private function getItHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:String = this.getState() == 0 ? RefreshEvent.RANDOM_AFFIRM : RefreshEvent.FIX_AFFIRM;
         dispatchEvent(new RefreshEvent(_loc2_,this._equipment.item_id));
      }
      
      private function refreshHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         param1.stopImmediatePropagation();
         if(PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            return;
         }
         if(this.getState() == 0)
         {
            _loc2_ = RefreshEvent.RANDOM;
            dispatchEvent(new RefreshEvent(_loc2_,this._equipment.item_id,this._ui.radioButtonGroup.selectedIndex));
         }
         else
         {
            _loc2_ = RefreshEvent.FIX;
            dispatchEvent(new RefreshEvent(_loc2_,this._equipment.item_id,this._ui.selectedTypeIndex));
         }
      }
      
      public function freshShiftInfoByEquip(param1:Equipment) : void
      {
         var _loc4_:String = null;
         var _loc2_:Equipment = Equipment(this._ui.shiftPotentMC.left_icon_ldr.dropItem);
         var _loc3_:Equipment = Equipment(this._ui.shiftPotentMC.right_icon_ldr.dropItem);
         if(Boolean(_loc2_) && Boolean(_loc2_.item_id == param1.item_id) || Boolean(_loc3_) && Boolean(_loc3_.item_id == param1.item_id))
         {
            _loc2_ && this._ui.shiftPotentMC.setLeft(_loc2_,this.getEquipmentsMaxPotentialNum(_loc2_));
            _loc3_ && this._ui.shiftPotentMC.setRight(_loc3_,this.getEquipmentsMaxPotentialNum(_loc3_));
            if(Boolean(_loc2_) && Boolean(_loc3_))
            {
               _loc4_ = this.getEquipShiftPotentialListInfo(_loc2_,_loc3_);
               this._ui.shiftPotentMC.setAimPotentialList(_loc4_);
            }
         }
      }
      
      public function freshShiftInfo() : void
      {
         var _loc1_:Equipment = Equipment(this._ui.shiftPotentMC.left_icon_ldr.dropItem);
         var _loc2_:Equipment = Equipment(this._ui.shiftPotentMC.right_icon_ldr.dropItem);
         _loc1_ && this._ui.shiftPotentMC.setLeft(_loc1_,this.getEquipmentsMaxPotentialNum(_loc1_));
         _loc2_ && this._ui.shiftPotentMC.setRight(_loc2_,this.getEquipmentsMaxPotentialNum(_loc2_));
         this._ui.shiftPotentMC.setAimPotentialList("");
         this._ui.btn_shift.enabled = false;
      }
      
      public function setEquipment(param1:Equipment, param2:Array) : void
      {
         this._equipment = param1;
         var _loc3_:int = this.getEquipmentsMaxPotentialNum(this._equipment);
         var _loc4_:Boolean = Boolean(this.getState() == 0);
         this._ui.refreshSp.setLeft(param1,_loc3_);
         this._ui.refreshSp.setRight(param1,_loc3_,_loc4_,this._ui.selectedTypeIndex);
         this.setFixFreshCost(param1,param2);
         this.setRandCost(param1);
      }
      
      private function setFixFreshCost(param1:Equipment, param2:Array) : void
      {
         this._ui.bely_fresh_txt.text = param1.fix_fresh_costbelly.toString();
         param2[1] && (this._ui.specialist_fresh_txt.text = String(param2[1]));
         this._ui.radio_specialList.visible = this._ui.specialist_fresh_txt.visible = Boolean(param2[1]);
         param2[2] && (this._ui.master_fresh_txt.text = String(param2[2]));
         this._ui.radio_master.visible = this._ui.master_fresh_txt.visible = Boolean(param2[2]);
         param2[3] && (this._ui.guru_fresh_txt.text = String(param2[3]));
         this._ui.radio_guru.visible = this._ui.guru_fresh_txt.visible = Boolean(param2[3]);
      }
      
      private function setRandCost(param1:Equipment) : void
      {
         var _loc2_:int = int(param1.random_fresh_costbelly);
         var _loc3_:int = int(Environment.RANDOM_FRESH_COSTGOLD);
         this._ui.costBely_txt.text = _loc2_.toString();
         this._ui.costGold_txt.text = _loc3_.toString();
      }
      
      private function getEquipmentsMaxPotentialNum(param1:Equipment) : int
      {
         return IEquipmentInterface(param1.template).maxNumPotentiality;
      }
      
      public function setShiftInfo(param1:int, param2:int, param3:String, param4:int, param5:Boolean) : void
      {
         this._ui.radio_freeShift.visible = param5;
         this._ui.free_shift_txt.visible = param5;
         this._ui.txt_limit.visible = !param5;
         this._ui.radio_freeShift.enabled = param1 != 0;
         if(param1 == 0)
         {
            this._ui.free_shift_txt.filters = [FilterLib.enbaleFilter];
         }
         else
         {
            this._ui.free_shift_txt.filters = [];
         }
         this._ui.free_shift_txt.htmlText = StringUtil.substitute(Globalization.getString("blackSmith.30"),param1);
         this._ui.gold_shift_txt.htmlText = StringUtil.substitute(Globalization.getString("blackSmith.31"),param2);
         var _loc6_:String = param4 >= 1 ? "#00ffff" : "#ff0000";
         this._ui.item_shift_txt.htmlText = StringUtil.substitute(Globalization.getString("blackSmith.32"),param3,_loc6_,param4);
         if(param5 && param1 != 0)
         {
            this._ui.radio_freeShift.radio.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
         else
         {
            this._ui.radio_goldShift.radio.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
      
      public function showEffect() : void
      {
         this.showMCEffect(this._ui.shiftPotentMC.left_icon_ldr);
         this.showMCEffect(this._ui.shiftPotentMC.right_icon_ldr);
      }
      
      private function showMCEffect(param1:Slot) : void
      {
         var mc:MovieClip = null;
         var st:Slot = param1;
         mc = AssetManager.getMc("exchange.ExchangeItemMC");
         mc.x = st.x + 25;
         mc.y = st.y + 25;
         mc.addEventListener("over",function over():void
         {
            mc.stop();
            mc.parent && mc.parent.removeChild(mc);
         });
         this._ui.shiftPotentMC.addChild(mc);
      }
      
      public function resetShiftPane() : void
      {
         this._ui.shiftPotentMC.clearLeft();
         this._ui.shiftPotentMC.clearRight();
         this._ui.btn_shift.enabled = false;
      }
      
      public function clear() : void
      {
         this._ui.refreshSp.clearLeft();
         this._ui.refreshSp.clearRight();
         this._equipment = null;
      }
      
      private function getState() : int
      {
         return this._ui.tabPanel.selectedIndex;
      }
   }
}

