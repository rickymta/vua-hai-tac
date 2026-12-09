package strengthen.mvc.view.mc
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.DevilFruit;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class DevilFruitFusionPanel extends UISprite
   {
      
      public var itemSlot1:FruitSlot;
      
      public var itemSlot2:FruitSlot;
      
      public var itemSlot3:FruitSlot;
      
      public var itemArr:Array = [];
      
      public var _container:UISprite;
      
      private var scrollPane:ScrollPane;
      
      private var uibox:UIBox;
      
      private var aimSlot:Slot;
      
      private var arrow:UISkin;
      
      public var cost_num:Label;
      
      public var cost_belly:Label;
      
      public var compositionBtn:Button;
      
      private var temId:int = 0;
      
      private var _addDesc:Label;
      
      private var _ui:UISprite;
      
      public function DevilFruitFusionPanel()
      {
         var _loc3_:Label = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(441,189);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("expeditionWorld.86"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.width = 441;
         _loc2_.autoSize = "center";
         _loc2_.y = 1;
         addChild(_loc2_);
         this.itemSlot1 = new FruitSlot();
         this.itemSlot1.x = 50;
         this.itemSlot1.y = 35;
         addChild(this.itemSlot1);
         this.itemSlot2 = new FruitSlot();
         this.itemSlot2.x = 120;
         this.itemSlot2.y = 35;
         addChild(this.itemSlot2);
         this.itemSlot3 = new FruitSlot();
         this.itemSlot3.x = 190;
         this.itemSlot3.y = 35;
         addChild(this.itemSlot3);
         this.itemArr.push(this.itemSlot1,this.itemSlot2,this.itemSlot3);
         this.arrow = UIManager.getUISkin("arrow");
         this.arrow.setSize(40,50);
         this.arrow.x = 255;
         this.arrow.y = 35;
         addChild(this.arrow);
         this.aimSlot = new Slot();
         this.aimSlot.x = 305;
         this.aimSlot.y = 35;
         addChild(this.aimSlot);
         this.itemSlot1.slotItem.setSlotbg(UIManager.getUISkin("fu_equip"));
         this.itemSlot2.slotItem.setSlotbg(UIManager.getUISkin("fu_equip"));
         this._addDesc = new Label("",TextFormatLib.format_0xFFB932_12px_songti,null,true);
         this._addDesc.x = 360;
         this._addDesc.y = 50;
         addChild(this._addDesc);
         this._addDesc.htmlText = Globalization.getString("expeditionWorld.111");
         this._addDesc.addEventListener(MouseEvent.CLICK,this.LookExplain);
         this._addDesc.buttonMode = true;
         _loc3_ = new Label(Globalization.getString("expeditionWorld.87"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc3_.x = 90;
         _loc3_.y = 124;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("purpleSoul");
         _loc4_.x = 150;
         _loc4_.y = 120;
         addChild(_loc4_);
         this.cost_num = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.cost_num.x = 180;
         this.cost_num.y = 124;
         addChild(this.cost_num);
         _loc3_ = new Label(Globalization.getString("expeditionWorld.88"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc3_.x = 230;
         _loc3_.y = 124;
         addChild(_loc3_);
         this.cost_belly = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.cost_belly.x = 288;
         this.cost_belly.y = 124;
         addChild(this.cost_belly);
         this.compositionBtn = new Button(Globalization.getString("expeditionWorld.89"),TextFormatLib.format_0xFFB932_12px_songti,75,UIManager.getMultiUISkin("btn_topMenu"));
         this.compositionBtn.setTextOffset(0,-2);
         this.compositionBtn.x = 192;
         this.compositionBtn.y = 160;
         addChild(this.compositionBtn);
         this.compositionBtn.addEventListener(MouseEvent.CLICK,this.compositionHandler);
         this.setData(1);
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
         this._ui.x = this._addDesc.x - 142;
         this._ui.y = this._addDesc.y + 25;
         var _loc2_:UISkin = UIManager.getUISkin("info_bg");
         _loc2_.setSize(222,180);
         this._ui.addChild(_loc2_);
         var _loc3_:Button = new Button("",null,14,UIManager.getMultiUISkin("btn_close"));
         _loc3_.addEventListener(MouseEvent.CLICK,this.closeIconInfoMC);
         _loc3_.x = 206;
         this._ui.addChild(_loc3_);
         var _loc4_:TextFormat = TextFormatLib.format_0xFFB932_12px;
         _loc4_.leading = 4;
         _loc4_.indent = 8;
         var _loc5_:Label = new Label("");
         _loc5_.y = 10;
         _loc5_.width = 220;
         _loc5_.wordWrap = true;
         _loc5_.htmlText = Globalization.getString("expeditionWorld.112");
         _loc5_.setTextFormat(_loc4_);
         this._ui.addChild(_loc5_);
         this.addChild(this._ui);
      }
      
      private function closeIconInfoMC(param1:MouseEvent) : void
      {
         this._ui.dispose();
      }
      
      public function delData(param1:DevilFruit) : void
      {
         if(param1.template.id == this.itemSlot1.isHasId)
         {
            this.itemSlot1.setDelData();
         }
         if(param1.template.id == this.itemSlot2.isHasId)
         {
            this.itemSlot2.setDelData();
         }
         this.itemSlot1.slotItem.setSlotbg(UIManager.getUISkin("fu_equip"));
         this.itemSlot2.slotItem.setSlotbg(UIManager.getUISkin("fu_equip"));
      }
      
      public function setFruitData(param1:DevilFruit) : void
      {
         if(param1.template.id == this.itemSlot1.isHasId)
         {
            this.itemSlot1.setNewData(param1);
         }
         if(param1.template.id == this.itemSlot2.isHasId)
         {
            this.itemSlot2.setNewData(param1);
         }
      }
      
      public function showGetItemMC() : void
      {
         var mc:MovieClip = null;
         mc = AssetManager.getMc("exchange.ExchangeItemMC");
         mc.x = this.aimSlot.x + 25;
         mc.y = this.aimSlot.y + 25;
         mc.addEventListener("over",function over():*
         {
            mc.stop();
            mc.parent && mc.parent.removeChild(mc);
         });
         addChild(mc);
      }
      
      public function setData(param1:int) : void
      {
         var xml:XML = null;
         var arr1:Array = null;
         var arr2:Array = null;
         var arr3:Array = null;
         var item:IBasicInterface = null;
         var itemTem:SlotTemplete = null;
         var id:int = param1;
         this.temId = id;
         xml = XmlManager.daimonapple_fuse.elements().(@id == id)[0];
         arr1 = String(xml.@apple1).split("|");
         this.itemSlot1.setData(arr1[0],arr1[1],true,false);
         arr2 = String(xml.@apple2).split("|");
         this.itemSlot2.setData(arr2[0],arr2[1],true,false);
         arr3 = String(xml.@itemCost).split("|");
         this.itemSlot3.setData(arr3[0],arr3[1],true,true);
         item = ItemManager.getInstance().getItemTemplate(xml.@fuseApple.toString());
         itemTem = new SlotTemplete();
         itemTem.tempID = item.id;
         itemTem.num = 1;
         this.aimSlot.setItem(itemTem,false,false,false,false);
         this.cost_num.text = String(xml.@soul);
         this.cost_belly.text = String(xml.@belly);
      }
      
      private function compositionHandler(param1:MouseEvent) : void
      {
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            PopUpCenter.confirmWin(Globalization.getString("expeditionWorld.90"),this.compositionFun,null,0,true);
         }
      }
      
      public function compositionFun() : void
      {
         var isNeed:Boolean = false;
         var needItem:Array = null;
         var xml:XML = null;
         var i:int = 0;
         var itemId:int = 0;
         var needNum:int = 0;
         var hasNum:int = 0;
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
         {
            isNeed = false;
            needItem = [];
            xml = XmlManager.daimonapple_fuse.elements().(@id == temId)[0];
            needItem.push(String(xml.@apple1));
            needItem.push(String(xml.@apple2));
            needItem.push(String(xml.@itemCost));
            i = 0;
            while(i < needItem.length)
            {
               itemId = int(needItem[i].split("|")[0]);
               needNum = int(needItem[i].split("|")[1]);
               hasNum = int(MainData.getInstance().bagData.userBag.numItems(itemId));
               if(hasNum < needNum)
               {
                  isNeed = true;
               }
               i++;
            }
            if(MainData.getInstance().userData.belly_num < int(xml.@belly))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("expeditionWorld.91"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(MainData.getInstance().userData.purpleSoul < int(xml.@soul))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("expeditionWorld.92"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(isNeed)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.165"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(this.itemSlot1.itemId == 0 || this.itemSlot2.itemId == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("expeditionWorld.93"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_FUSIONDEVILFRUIT,[this.itemSlot1.itemId,this.itemSlot2.itemId,this.temId,int(xml.@belly)]);
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("Strengthen.166"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
   }
}

