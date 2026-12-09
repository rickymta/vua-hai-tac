package strengthen.mvc.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.events.BaseEvent;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.templates.Template_DevilFruit;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.SlotItem;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import strengthen.mvc.view.mc.HeritageFruitSlot;
   import util.Globalization;
   
   public class StrengthenDevilFruitPanel extends UISprite
   {
      
      public static const FRUIT_CHUANCHENG:String = "fruitChuancheng";
      
      private var srcSlot:HeritageFruitSlot;
      
      private var targSlot:HeritageFruitSlot;
      
      private var aimSrcSlot:HeritageFruitSlot;
      
      private var aimTargSlot:HeritageFruitSlot;
      
      private var srcItem:SlotItem;
      
      private var targItem:SlotItem;
      
      private var srcHeroHid:int;
      
      private var tarHeroHid:int;
      
      private var hasCostNum:int;
      
      private var hasCostTxt:Label;
      
      public var txt_cost:Label;
      
      public var txt_explain:Label;
      
      public var btn_explain:Button;
      
      public var btn_chuancheng:Button;
      
      public var chuanchengCost:int;
      
      public function StrengthenDevilFruitPanel()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(206,416);
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("formation_bg");
         _loc2_.x = 9;
         _loc2_.y = 26;
         _loc2_.setSize(192,254);
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("Strengthen.138"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.x = 12;
         _loc3_.y = 2;
         _loc3_.width = 180;
         addChild(_loc3_);
         this.srcSlot = new HeritageFruitSlot(UIManager.getUISkin("fu_equip"));
         this.srcSlot.x = 20;
         this.srcSlot.y = 50;
         this.srcSlot.addEventListener(HeritageFruitSlot.SET_HERITAGE_QUEIP,this.setSrcEquipHandler);
         addChild(this.srcSlot);
         _loc2_ = UIManager.getUISkin("chuancheng");
         _loc2_.x = 84;
         _loc2_.y = 56;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("arrow_left");
         _loc2_.x = 77;
         _loc2_.y = 70;
         addChild(_loc2_);
         this.targSlot = new HeritageFruitSlot(UIManager.getUISkin("main_equip"));
         this.targSlot.x = 138;
         this.targSlot.y = 50;
         this.targSlot.addEventListener(HeritageFruitSlot.SET_HERITAGE_QUEIP,this.setTargEquipHandler);
         addChild(this.targSlot);
         _loc2_ = UIManager.getUISkin("arrow_down");
         _loc2_.x = 30;
         _loc2_.y = 126;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("arrow_down");
         _loc2_.x = 152;
         _loc2_.y = 126;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("chuancheng_hou");
         _loc2_.x = 62;
         _loc2_.y = 132;
         addChild(_loc2_);
         this.aimSrcSlot = new HeritageFruitSlot(UIManager.getUISkin("weizhi_equip"));
         this.aimSrcSlot.x = 20;
         this.aimSrcSlot.y = 190;
         this.aimSrcSlot.setItem(null,false,false,false,false);
         addChild(this.aimSrcSlot);
         this.aimTargSlot = new HeritageFruitSlot(UIManager.getUISkin("weizhi_equip"));
         this.aimTargSlot.x = 138;
         this.aimTargSlot.y = 190;
         this.aimTargSlot.setItem(null,false,false,false,false);
         addChild(this.aimTargSlot);
         this.hasCostTxt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.hasCostTxt.x = 35;
         this.hasCostTxt.y = 260;
         addChild(this.hasCostTxt);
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
         this.txt_explain = new Label(Globalization.getString("Strengthen.139"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_explain.x = 58;
         this.txt_explain.y = 328;
         addChild(this.txt_explain);
         this.btn_explain = new Button(Globalization.getString("Strengthen.73"),TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("button_big"));
         this.btn_explain.x = 22;
         this.btn_explain.y = 362;
         addChild(this.btn_explain);
         this.btn_explain.addEventListener(MouseEvent.CLICK,this.explainHandler);
         this.btn_chuancheng = new Button(Globalization.getString("Strengthen.74"),TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("button_big"));
         this.btn_chuancheng.x = 120;
         this.btn_chuancheng.y = 362;
         addChild(this.btn_chuancheng);
         this.btn_chuancheng.addEventListener(MouseEvent.CLICK,this.chuanchengHandler);
      }
      
      private function chuanchengHandler(param1:MouseEvent) : void
      {
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            if(this.srcItem == null || this.targItem == null)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.140"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            dispatchEvent(new BaseEvent(FRUIT_CHUANCHENG,[this.srcItem.item.item_id,this.targItem.item.item_id,this.chuanchengCost,this.srcHeroHid,this.tarHeroHid]));
         }
      }
      
      private function explainHandler(param1:MouseEvent) : void
      {
         var _loc2_:HeritageFuirtExplainWin = new HeritageFuirtExplainWin();
         PopUpCenter.addPopUp(Guid.getUID(),_loc2_,true,true);
      }
      
      private function setSrcEquipHandler(param1:BaseEvent) : void
      {
         this.srcItem = param1.data as SlotItem;
         if(param1.data)
         {
            if(!this.srcItem)
            {
               this.srcItem = param1.data.item as SlotItem;
               this.srcHeroHid = param1.data.hid;
            }
            else
            {
               this.srcHeroHid = 0;
            }
         }
         if(this.srcItem == null)
         {
            this.aimSrcSlot.clearInfo();
            this.aimTargSlot.clearInfo();
            this.hasCostTxt.visible = false;
            return;
         }
         if(Boolean(this.targItem) && this.srcItem.item == this.targItem.item)
         {
            this.srcHeroHid = this.tarHeroHid;
            this.tarHeroHid = 0;
            this.targItem = null;
            this.targSlot.clearInfo();
            this.aimSrcSlot.clearInfo();
            this.aimTargSlot.clearInfo();
            this.hasCostTxt.visible = false;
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
      
      private function setTargEquipHandler(param1:BaseEvent) : void
      {
         var _loc2_:SlotItem = null;
         if(param1.data)
         {
            _loc2_ = param1.data as SlotItem;
            if(!_loc2_)
            {
               _loc2_ = param1.data.item as SlotItem;
            }
            if(DevilFruit(_loc2_.item).level >= Template_DevilFruit(_loc2_.item.template).max_lv)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.150"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
         }
         this.targItem = param1.data as SlotItem;
         if(param1.data)
         {
            if(!this.targItem)
            {
               this.targItem = param1.data.item as SlotItem;
               this.tarHeroHid = param1.data.hid;
            }
            else
            {
               this.tarHeroHid = 0;
            }
         }
         if(this.targItem == null)
         {
            this.aimSrcSlot.clearInfo();
            this.aimTargSlot.clearInfo();
            this.hasCostTxt.visible = false;
            return;
         }
         if(Boolean(this.srcItem) && this.srcItem.item == this.targItem.item)
         {
            this.tarHeroHid = this.srcHeroHid;
            this.srcHeroHid = 0;
            this.srcItem = null;
            this.srcSlot.clearInfo();
            this.aimSrcSlot.clearInfo();
            this.aimTargSlot.clearInfo();
            this.hasCostTxt.visible = false;
            this.targSlot.setItem(this.targItem,false,true,true,false);
            return;
         }
         if(this.checkItem(this.srcItem != null))
         {
            if(DevilFruit(this.targItem.item).level >= Template_DevilFruit(this.targItem.item.template).max_lv)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.150"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               this.targItem = null;
               return;
            }
            if(!DevilFruit(this.targItem.item).canUp())
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.141"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               this.targItem = null;
               return;
            }
            this.targSlot.setItem(this.targItem,false,true,true,false);
            this.setTransferInfo();
         }
         else
         {
            this.targItem = null;
         }
      }
      
      private function checkItem(param1:Boolean) : Boolean
      {
         if(Boolean(this.srcItem) && DevilFruit(this.srcItem.item).exp <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.143"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return false;
         }
         return true;
      }
      
      private function setTransferInfo() : void
      {
         var _loc1_:SlotItem = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:SlotItem = null;
         if(Boolean(this.srcItem) && Boolean(this.targItem))
         {
            _loc1_ = new SlotItem();
            _loc1_.item = DevilFruit(this.srcItem.item).clone();
            DevilFruit(_loc1_.item).level = 0;
            DevilFruit(_loc1_.item).exp = 0;
            DevilFruit(_loc1_.item).evo_level = 0;
            this.aimSrcSlot.setItem(_loc1_,false,false,false,false);
            _loc2_ = DevilFruit(this.srcItem.item).exp + DevilFruit(this.targItem.item).exp;
            _loc3_ = this.getNum(DevilFruit(this.srcItem.item)) + this.getNum(DevilFruit(this.targItem.item));
            _loc4_ = new SlotItem();
            _loc4_.item = DevilFruit(this.targItem.item).clone();
            DevilFruit(_loc4_.item).exp = _loc2_;
            DevilFruit(_loc4_.item).evo_level = this.getLevel(_loc3_,DevilFruit(this.targItem.item));
            this.aimTargSlot.setItem(_loc4_,false,false,false,false);
            this.hasCostTxt.visible = true;
            this.hasCostTxt.text = StringUtil.substitute(Globalization.getString("Strengthen.171"),this.hasCostNum);
         }
         else
         {
            this.hasCostTxt.visible = false;
            this.aimSrcSlot.clearInfo();
            this.aimTargSlot.clearInfo();
         }
      }
      
      public function getLevel(param1:int, param2:DevilFruit) : int
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         if(Template_DevilFruit(param2.template).can_fining == "1")
         {
            _loc4_ = param1;
            _loc5_ = 0;
            while(_loc4_ > 0)
            {
               if(_loc5_ >= Template_DevilFruit(param2.template).fine_max_lv)
               {
                  break;
               }
               _loc6_ = int(Template_DevilFruit(param2.template).fine_cost_materal[_loc5_]);
               if(_loc6_ == 0)
               {
                  _loc7_ = Template_DevilFruit(param2.template).fine_cost_materal.length - 1;
                  _loc6_ = int(Template_DevilFruit(param2.template).fine_cost_materal[_loc7_]);
               }
               if(_loc4_ < _loc6_)
               {
                  break;
               }
               _loc4_ -= _loc6_;
               _loc5_++;
            }
            _loc3_ = _loc5_;
            this.hasCostNum = _loc4_;
         }
         else
         {
            _loc3_ = 0;
            this.hasCostNum = param1;
         }
         return _loc3_;
      }
      
      private function getNum(param1:DevilFruit) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < param1.evo_level)
         {
            _loc2_ += int(Template_DevilFruit(param1.template).fine_cost_materal[_loc3_]);
            _loc3_++;
         }
         return _loc2_;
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
         this.hasCostTxt.visible = false;
      }
      
      public function setData(param1:int) : void
      {
         this.chuanchengCost = 50;
         this.txt_cost.text = StringUtil.substitute(Globalization.getString("sign.7"),this.chuanchengCost);
      }
   }
}

