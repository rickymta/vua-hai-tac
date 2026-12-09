package strengthen.mvc.view.mc
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.drag.DragSourceTypeLib;
   import game.events.BaseEvent;
   import game.items.ItemManager;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_DevilFruit;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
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
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import util.Globalization;
   
   public class DevilFruitReftUpSplitWin extends UISprite
   {
      
      public var itemSlot1:FruitSlot;
      
      public var itemSlot2:FruitSlot;
      
      private var aimSlot:Slot;
      
      private var arrow:UISkin;
      
      public var cost_num:Label;
      
      public var cost_belly:Label;
      
      public var cost_Goldbelly:Label;
      
      public var compositionBtn:Button;
      
      private var tarFruit:DevilFruit;
      
      public var selDevil:DevilFruit;
      
      private var _addDesc:Label;
      
      private var _ui:UISprite;
      
      public function DevilFruitReftUpSplitWin()
      {
         var _loc3_:Label = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(511,200);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("expeditionWorld.94"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.width = 507;
         _loc2_.autoSize = "center";
         _loc2_.y = 1;
         addChild(_loc2_);
         this.itemSlot1 = new FruitSlot();
         this.itemSlot1.x = 263;
         this.itemSlot1.y = 35;
         addChild(this.itemSlot1);
         this.itemSlot1.slotItem.setItem(null,false,false,false);
         this.itemSlot2 = new FruitSlot();
         this.itemSlot2.x = 353;
         this.itemSlot2.y = 35;
         addChild(this.itemSlot2);
         this.itemSlot2.slotItem.setItem(null,false,false,false);
         this.arrow = UIManager.getUISkin("arrow");
         this.arrow.setSize(40,50);
         this.arrow.x = 188;
         this.arrow.y = 35;
         addChild(this.arrow);
         this.aimSlot = new Slot();
         this.aimSlot.x = 108;
         this.aimSlot.y = 35;
         addChild(this.aimSlot);
         this.aimSlot.setItem(this.getSlotItem(null,null),true,true,true);
         this.aimSlot.addEventListener(DataEvent.DATA,this.moveItem_Handler);
         this.aimSlot.addEventListener(MouseEvent.DOUBLE_CLICK,this.clickItem_Handler);
         this._addDesc = new Label("",TextFormatLib.format_0xFFB932_12px_songti,null,true);
         this._addDesc.x = 410;
         this._addDesc.y = 50;
         addChild(this._addDesc);
         this._addDesc.htmlText = Globalization.getString("expeditionWorld.113");
         this._addDesc.addEventListener(MouseEvent.CLICK,this.LookExplain);
         this._addDesc.buttonMode = true;
         _loc3_ = new Label(Globalization.getString("expeditionWorld.95"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc3_.x = 110;
         _loc3_.y = 94;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("expappleUI");
         _loc4_.setSize(25,25);
         _loc4_.x = 196;
         _loc4_.y = 87;
         addChild(_loc4_);
         this.cost_num = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.cost_num.x = 221;
         this.cost_num.y = 94;
         addChild(this.cost_num);
         _loc3_ = new Label(Globalization.getString("expeditionWorld.96"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc3_.x = 110;
         _loc3_.y = 119;
         addChild(_loc3_);
         var _loc5_:UISkin = UIManager.getUISkin("devilson");
         _loc5_.x = 196;
         _loc5_.y = 119;
         addChild(_loc5_);
         this.cost_belly = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.cost_belly.x = 221;
         this.cost_belly.y = 119;
         addChild(this.cost_belly);
         var _loc6_:Label = new Label(Globalization.getString("expeditionWorld.97"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc6_.x = 110;
         _loc6_.y = 142;
         addChild(_loc6_);
         this.cost_Goldbelly = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.cost_Goldbelly.x = 200;
         this.cost_Goldbelly.y = 142;
         addChild(this.cost_Goldbelly);
         this.compositionBtn = new Button(Globalization.getString("expeditionWorld.98"),TextFormatLib.format_0xFFB932_12px_songti,75,UIManager.getMultiUISkin("btn_topMenu"));
         this.compositionBtn.setTextOffset(0,-2);
         this.compositionBtn.x = 215;
         this.compositionBtn.y = 165;
         addChild(this.compositionBtn);
         this.compositionBtn.addEventListener(MouseEvent.CLICK,this.compositionHandler);
         this.aimSlot.setSlotbg(UIManager.getUISkin("fu_equip"));
         this.itemSlot1.slotItem.setSlotbg(UIManager.getUISkin("main_equip"));
         this.itemSlot2.slotItem.setSlotbg(UIManager.getUISkin("main_equip"));
      }
      
      private function LookExplain(param1:MouseEvent) : void
      {
         if(this._ui)
         {
            this._ui.dispose();
            this._ui = null;
            return;
         }
         this._ui = new UISprite();
         this._ui.x = this._addDesc.x - 116;
         this._ui.y = this._addDesc.y + 25;
         var _loc2_:UISkin = UIManager.getUISkin("info_bg");
         _loc2_.setSize(216,128);
         this._ui.addChild(_loc2_);
         var _loc3_:Button = new Button("",null,14,UIManager.getMultiUISkin("btn_close"));
         _loc3_.addEventListener(MouseEvent.CLICK,this.closeIconInfoMC);
         _loc3_.x = 200;
         this._ui.addChild(_loc3_);
         var _loc4_:TextFormat = TextFormatLib.format_0xFFB932_12px;
         _loc4_.leading = 4;
         _loc4_.indent = 8;
         var _loc5_:Label = new Label("");
         _loc5_.y = 10;
         _loc5_.width = 200;
         _loc5_.wordWrap = true;
         _loc5_.htmlText = Globalization.getString("expeditionWorld.114");
         _loc5_.setTextFormat(_loc4_);
         this._ui.addChild(_loc5_);
         this.addChild(this._ui);
      }
      
      private function closeIconInfoMC(param1:MouseEvent) : void
      {
         this._ui.dispose();
      }
      
      private function clickItem_Handler(param1:MouseEvent) : void
      {
         this.clearInfo();
         var _loc2_:SlotItem = param1.currentTarget.slotItem;
         dispatchEvent(new BaseEvent("DELSPILTDEVILFRUIT",_loc2_));
      }
      
      private function moveItem_Handler(param1:DataEvent) : void
      {
         var _loc2_:Array = param1.data.split(",");
         this.tarFruit = ItemManager.getInstance().getItemInstanceByID(_loc2_[0]) as DevilFruit;
         this.setData(this.tarFruit);
      }
      
      public function setData(param1:DevilFruit) : void
      {
         var xml:XML = null;
         var item:DevilFruit = param1;
         this.selDevil = item;
         this.aimSlot.setItem(this.getSlotItem(item,item.template),true,true,true);
         xml = XmlManager.daimonapple_split.elements().(@fuseApple == item.template.id)[0];
         this.itemSlot1.setData(int(xml.@apple1),1,false,true,false);
         this.itemSlot2.setData(int(xml.@apple2),1,false,true,false);
         this.cost_num.text = String(item.exp);
         this.cost_belly.text = String(this.getNum(item));
         this.cost_Goldbelly.text = String(xml.@goldCost);
      }
      
      public function showGetItemMC() : void
      {
         var mc:MovieClip = null;
         var mc1:MovieClip = null;
         mc = AssetManager.getMc("exchange.ExchangeItemMC");
         mc.x = this.itemSlot1.x + 25;
         mc.y = this.itemSlot1.y + 25;
         mc.addEventListener("over",function over():*
         {
            mc.stop();
            mc.parent && mc.parent.removeChild(mc);
         });
         addChild(mc);
         mc1 = AssetManager.getMc("exchange.ExchangeItemMC");
         mc1.x = this.itemSlot2.x + 25;
         mc1.y = this.itemSlot2.y + 25;
         mc1.addEventListener("over",function over():*
         {
            mc1.stop();
            mc1.parent && mc1.parent.removeChild(mc1);
         });
         addChild(mc1);
      }
      
      public function clearInfo() : void
      {
         this.aimSlot.setItem(this.getSlotItem(null,null),true,true,true);
         this.itemSlot1.clearInfo();
         this.itemSlot2.clearInfo();
         this.aimSlot.setSlotbg(UIManager.getUISkin("fu_equip"));
         this.itemSlot1.slotItem.setSlotbg(UIManager.getUISkin("main_equip"));
         this.itemSlot2.slotItem.setSlotbg(UIManager.getUISkin("main_equip"));
         this.cost_num.text = "";
         this.cost_belly.text = "";
         this.cost_Goldbelly.text = "";
         this.selDevil = null;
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
      
      private function getSlotItem(param1:Item, param2:*) : SlotItem
      {
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.dragSourceType = DragSourceTypeLib.FUSION_DEVILFRUIT;
         if(param1 == null)
         {
            return _loc3_;
         }
         _loc3_.num = param1.item_num;
         _loc3_.item = param1;
         return _loc3_;
      }
      
      public function devilFruitSplit() : void
      {
         var xml:XML = null;
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 1)
         {
            if(this.selDevil)
            {
               xml = XmlManager.daimonapple_split.elements().(@fuseApple == selDevil.template.id)[0];
               if(MainData.getInstance().userData.gold_num < int(xml.@goldCost))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("expeditionWorld.99"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_FUSIONDEVILFRUITSPLIT,this.selDevil.item_id);
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.100"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("expeditionWorld.101"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      public function compositionHandler(param1:Event) : void
      {
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            PopUpCenter.confirmWin(Globalization.getString("expeditionWorld.102"),this.devilFruitSplit,null,0,true);
         }
      }
   }
}

