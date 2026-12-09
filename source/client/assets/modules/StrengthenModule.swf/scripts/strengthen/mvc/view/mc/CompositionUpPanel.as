package strengthen.mvc.view.mc
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import util.Globalization;
   
   public class CompositionUpPanel extends UISprite
   {
      
      public var itemSlot1:FruitSlot;
      
      public var itemSlot2:FruitSlot;
      
      public var itemSlot3:FruitSlot;
      
      public var itemArr:Array = [];
      
      public var _container:UISprite;
      
      private var scrollPane:ScrollPane;
      
      private var uibox:UIBox;
      
      private var aimSlot:FruitSlot;
      
      private var arrow:UISkin;
      
      public var cost_num:Label;
      
      public var compositionBtn:Button;
      
      private var temId:int = 0;
      
      public function CompositionUpPanel()
      {
         var _loc2_:Label = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(300,189);
         addChild(_loc1_);
         _loc2_ = new Label(Globalization.getString("Strengthen.158"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.width = 300;
         _loc2_.autoSize = "center";
         _loc2_.y = 1;
         addChild(_loc2_);
         this.itemSlot1 = new FruitSlot();
         this.itemSlot1.x = 10;
         this.itemSlot1.y = 40;
         addChild(this.itemSlot1);
         this.itemSlot2 = new FruitSlot();
         this.itemSlot2.x = 80;
         this.itemSlot2.y = 40;
         addChild(this.itemSlot2);
         this.itemSlot3 = new FruitSlot();
         this.itemSlot3.x = 150;
         this.itemSlot3.y = 40;
         addChild(this.itemSlot3);
         this.itemArr.push(this.itemSlot1,this.itemSlot2,this.itemSlot3);
         this.arrow = UIManager.getUISkin("arrow");
         this.arrow.setSize(40,50);
         this.arrow.x = 185;
         this.arrow.y = 40;
         addChild(this.arrow);
         this.aimSlot = new FruitSlot();
         this.aimSlot.x = 235;
         this.aimSlot.y = 40;
         addChild(this.aimSlot);
         var _loc3_:Label = new Label(Globalization.getString("Strengthen.159"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc3_.x = 90;
         _loc3_.y = 127;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("gold");
         _loc4_.x = 150;
         _loc4_.y = 130;
         addChild(_loc4_);
         this.cost_num = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.cost_num.x = 170;
         this.cost_num.y = 127;
         addChild(this.cost_num);
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.x = 300;
         _loc1_.setSize(206,189);
         addChild(_loc1_);
         this.scrollPane = new ScrollPane(222,150);
         this.addChild(this.scrollPane);
         this._container = new UISprite();
         this.addChild(this._container);
         this.scrollPane.x = 280;
         this.scrollPane.y = 25;
         this._container.x = 36;
         this.scrollPane.addToPane(this._container);
         this.uibox = new UIBox();
         this.uibox.leftSpace = 0;
         this.uibox.topSpace = 4;
         this.uibox.lineMaxChildrenNumber = 3;
         this.uibox.rowSpace = 10;
         this.uibox.lineSpace = 10;
         this._container.addChild(this.uibox);
         this.initUI();
         _loc2_ = new Label(Globalization.getString("Strengthen.160"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 300;
         _loc2_.width = 200;
         _loc2_.autoSize = "center";
         _loc2_.y = 1;
         addChild(_loc2_);
         var _loc5_:UISkin = UIManager.getUISkin("split_vertical");
         _loc5_.x = 300;
         _loc5_.y = 20;
         _loc5_.height = 166;
         addChild(_loc5_);
         this.itemSlotHanlder(null);
         this.compositionBtn = new Button(Globalization.getString("Strengthen.161"),TextFormatLib.format_0xFFB932_12px_songti,75,UIManager.getMultiUISkin("btn_topMenu"));
         this.compositionBtn.setTextOffset(0,-2);
         this.compositionBtn.x = 112;
         this.compositionBtn.y = 155;
         addChild(this.compositionBtn);
         this.compositionBtn.addEventListener(MouseEvent.CLICK,this.compositionHandler);
      }
      
      private function compositionHandler(param1:MouseEvent) : void
      {
         var _confirmPOP:Function;
         var xml:XML = null;
         var itemZhu:IBasicInterface = null;
         var needItem:Array = null;
         var needCost:String = null;
         var str:String = null;
         var i:int = 0;
         var itemId:String = null;
         var needNum:String = null;
         var item:IBasicInterface = null;
         var event:MouseEvent = param1;
         if(this.temId != 0)
         {
            if(!MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_FRUITCOMPOSITION_COSTGOLD))
            {
               _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
               {
                  var pop:ConfirmSwitchShowWindow = null;
                  var dt:Array = null;
                  var _check:Function = null;
                  var popTXT:String = param1;
                  var note:String = param2;
                  var node:int = param3;
                  var onlyName:String = param4;
                  _check = function():void
                  {
                     dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                     AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
                  };
                  pop = PopUpCenter.confirmSwitchShowWin(Core.guideView,onlyName,popTXT,compositionFun,null,0,true);
                  pop && (pop.cbAlertAgain.isCheck = false);
                  (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
               };
               xml = XmlManager.fruitCreate.elements().(@id == temId)[0];
               itemZhu = ItemManager.getInstance().getItemTemplate(this.temId.toString());
               needItem = String(xml.@item_need).split(",");
               needCost = String(xml.@cost_gold);
               str = Globalization.getString("Strengthen.162") + needCost + Globalization.getString("Strengthen.163");
               i = 0;
               while(i < needItem.length)
               {
                  itemId = needItem[i].split("|")[0];
                  needNum = needItem[i].split("|")[1];
                  item = ItemManager.getInstance().getItemTemplate(itemId);
                  str += item.name + "*" + needNum + ",";
                  i++;
               }
               str += Globalization.getString("Strengthen.161") + itemZhu.name + "？";
               _confirmPOP(str,NoticeConst.CS_COMPOSITIONFRUIT,CloseNoticeFuncNode.NODE_FRUITCOMPOSITION_COSTGOLD,"NODE_FRUITCOMPOSITION_COSTGOLD");
            }
            else
            {
               this.compositionFun();
            }
         }
      }
      
      public function compositionFun() : void
      {
         var isNeed:Boolean = false;
         var xml:XML = null;
         var needItem:Array = null;
         var i:int = 0;
         var itemId:int = 0;
         var needNum:int = 0;
         var hasNum:int = 0;
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
         {
            isNeed = false;
            xml = XmlManager.fruitCreate.elements().(@id == temId)[0];
            needItem = String(xml.@item_need).split(",");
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
            if(MainData.getInstance().userData.gold_num < int(xml.@cost_gold))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.164"),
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
            AppFacade.instance.sendNotification(NoticeConst.CS_COMPOSITIONFRUIT,this.temId);
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("Strengthen.166"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      public function initUI() : void
      {
         var _loc3_:FruitSlot = null;
         this.uibox.clearAllChild(this.uibox);
         var _loc1_:XMLList = XmlManager.fruitCreate.children();
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length())
         {
            _loc3_ = new FruitSlot();
            _loc3_.setData(_loc1_[_loc2_].@id);
            _loc3_.slotItem.addEventListener(MouseEvent.CLICK,this.itemSlotHanlder);
            this.uibox.addChild(_loc3_);
            _loc2_++;
         }
         this.scrollPane.nowUpdateUI();
         this.scrollPane.scrollTo(0);
      }
      
      public function updateData() : void
      {
         this.setSlotItem(this.temId);
      }
      
      private function itemSlotHanlder(param1:MouseEvent) : void
      {
         if(param1 != null)
         {
            this.temId = SlotTemplete(param1.currentTarget.slotItem).tempID;
         }
         else
         {
            this.temId = XmlManager.fruitCreate.children()[0].@id;
         }
         this.setSlotItem(this.temId);
      }
      
      public function setSlotItem(param1:int) : void
      {
         var xml:XML = null;
         var needItem:Array = null;
         var i:int = 0;
         var temId:int = param1;
         xml = XmlManager.fruitCreate.elements().(@id == temId)[0];
         needItem = String(xml.@item_need).split(",");
         this.itemSlot2.visible = true;
         this.itemSlot3.visible = true;
         if(needItem.length == 1)
         {
            this.arrow.x = 154;
            this.itemSlot1.x = 70;
            this.itemSlot2.visible = false;
            this.itemSlot3.visible = false;
         }
         else if(needItem.length == 2)
         {
            this.arrow.x = 190;
            this.itemSlot1.x = 50;
            this.itemSlot2.x = 130;
            this.itemSlot3.visible = false;
         }
         else
         {
            this.arrow.x = 190;
            this.itemSlot1.x = 24;
            this.itemSlot2.x = 80;
            this.itemSlot3.x = 136;
         }
         i = 0;
         while(i < this.itemArr.length)
         {
            if(needItem.length > i)
            {
               FruitSlot(this.itemArr[i]).clearInfo();
               FruitSlot(this.itemArr[i]).setData(needItem[i].split("|")[0],needItem[i].split("|")[1],true);
            }
            else
            {
               FruitSlot(this.itemArr[i]).clearInfo();
            }
            i++;
         }
         this.aimSlot.clearInfo();
         this.aimSlot.setData(temId);
         this.cost_num.text = String(xml.@cost_gold);
      }
   }
}

