package bank.view
{
   import bank.mediator.BankWindowMediator;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.ModuleData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.TextButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class BankWindow extends PopUpWindow
   {
      
      public static const NAME:String = "BankWindow";
      
      public var goldTxt:TextInput;
      
      public var chipTxt:TextInput;
      
      public var goldEmptyBtn:TextButton;
      
      public var chipEmptyBtn:TextButton;
      
      public var submitBtn:Button;
      
      public var cancelBtn:Button;
      
      public var cardGoldTF:Label;
      
      private var cardGoldTF2:Label;
      
      private var cardChipTF:Label;
      
      private var cardChipTF2:Label;
      
      private var inLbTip:Label;
      
      private var outLbTip:Label;
      
      private var line:UISkin;
      
      private var offY:int = 50;
      
      public var addGoldBtn1:Button;
      
      public var addGoldBtn2:Button;
      
      public var addGoldBtn3:Button;
      
      public var addGoldBtn4:Button;
      
      public var addChipBtn1:Button;
      
      public var addChipBtn2:Button;
      
      public var addChipBtn3:Button;
      
      public var addChipBtn4:Button;
      
      public function BankWindow()
      {
         super(460,395);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("BankModuleTitle").bitmapData,-15);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 4;
         _loc1_.y = 2;
         _loc1_.width = 440;
         _loc1_.height = 300;
         pane.addChild(_loc1_);
         var _loc2_:TextFormat = TextFormatLib.format_0xfff5ce_12px;
         _loc2_.leading = 5;
         var _loc3_:Label = new Label(Globalization.getString("worldBoatBank.1"),_loc2_,[FilterLib.glow_0x272727],false);
         _loc3_.x = 20;
         _loc3_.y = 9;
         _loc3_.width = 365;
         _loc3_.height = 45;
         _loc3_.wordWrap = true;
         pane.addChild(_loc3_);
         _loc2_.leading = 0;
         var _loc4_:UISkin = UIManager.getUISkin("black_bg3");
         _loc4_.x = 12;
         _loc4_.y = 51;
         _loc4_.width = 208;
         _loc4_.height = 188;
         pane.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("black_bg3");
         _loc5_.x = 227;
         _loc5_.y = 51;
         _loc5_.width = 208;
         _loc5_.height = 188;
         pane.addChild(_loc5_);
         this.line = UIManager.getUISkin("line2");
         this.line.width = 170;
         this.line.x = _loc4_.x + 25;
         this.line.y = _loc4_.y + 55;
         addChild(this.line);
         this.line = UIManager.getUISkin("line");
         this.line.width = 170;
         this.line.x = _loc4_.x + 25;
         this.line.y = _loc4_.y + 82;
         addChild(this.line);
         this.line = UIManager.getUISkin("line2");
         this.line.width = 170;
         this.line.x = _loc5_.x + 25;
         this.line.y = _loc4_.y + 55;
         addChild(this.line);
         this.line = UIManager.getUISkin("line");
         this.line.width = 170;
         this.line.x = _loc5_.x + 25;
         this.line.y = _loc4_.y + 82;
         addChild(this.line);
         this.inLbTip = new Label(Globalization.getString("worldBoatStr.14"),TextFormatLib.format_0xFFF000_14px);
         this.inLbTip.x = _loc4_.x + 75;
         this.inLbTip.y = _loc4_.y + 60;
         addChild(this.inLbTip);
         this.outLbTip = new Label(Globalization.getString("worldBoatStr.15"),TextFormatLib.format_0xFFF000_14px);
         this.outLbTip.x = _loc5_.x + 75;
         this.outLbTip.y = _loc5_.y + 60;
         addChild(this.outLbTip);
         var _loc6_:Label = new Label(Globalization.getString("worldBoatBank.2"),TextFormatLib.format_0xffb932_12px_center,[FilterLib.glow_0x272727]);
         _loc6_.x = 20;
         _loc6_.y = 119 + this.offY;
         pane.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("worldBoatBank.3"),TextFormatLib.format_0xffb932_12px_center,[FilterLib.glow_0x272727]);
         _loc7_.x = 230;
         _loc7_.y = 119 + this.offY;
         pane.addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("gold_card");
         _loc8_.x = 25;
         _loc8_.y = 150 + this.offY;
         pane.addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("gold_card");
         _loc9_.x = 250;
         _loc9_.y = 150 + this.offY;
         pane.addChild(_loc9_);
         this.goldTxt = new TextInput("0",100,TextFormatLib.format_0xfffb00_18px,32);
         this.goldTxt.x = 60;
         this.goldTxt.y = 145 + this.offY;
         this.goldTxt.restrict = "0-9";
         this.goldTxt.addEventListener(Event.CHANGE,this.onGoldChangeHandler);
         pane.addChild(this.goldTxt);
         this.chipTxt = new TextInput("0",100,TextFormatLib.format_0x00ffed_18px,32);
         this.chipTxt.x = 280;
         this.chipTxt.y = 145 + this.offY;
         this.chipTxt.addEventListener(Event.CHANGE,this.onChipChangeHandler);
         this.chipTxt.restrict = "0-9";
         pane.addChild(this.chipTxt);
         var _loc10_:TextFormat = new TextFormat("Verdana",14,65280);
         _loc10_.underline = true;
         this.goldEmptyBtn = new TextButton(Globalization.getString("buyKongdaobei1"),50,_loc10_,[FilterLib.glow_0x272727],65280,11337526,95489);
         this.goldEmptyBtn.x = 168;
         this.goldEmptyBtn.y = 150 + this.offY;
         pane.addChild(this.goldEmptyBtn);
         this.chipEmptyBtn = new TextButton(Globalization.getString("buyKongdaobei1"),50,_loc10_,[FilterLib.glow_0x272727],65280,11337526,95489);
         this.chipEmptyBtn.x = 388;
         this.chipEmptyBtn.y = 150 + this.offY;
         pane.addChild(this.chipEmptyBtn);
         _loc10_.underline = false;
         this.submitBtn = new Button(Globalization.getString("Gl.161"),TextFormatLib.format_0xFFED89_12px,85);
         this.submitBtn.x = 120;
         this.submitBtn.y = 315;
         pane.addChild(this.submitBtn);
         this.cancelBtn = new Button(Globalization.getString("Globalization.38"),TextFormatLib.format_0xFFED89_12px,85);
         this.cancelBtn.x = 250;
         this.cancelBtn.y = 315;
         pane.addChild(this.cancelBtn);
         var _loc11_:UISkin = UIManager.getUISkin("black_bg3");
         _loc11_.x = 28;
         _loc11_.y = 57 + this.offY;
         _loc11_.width = 174;
         _loc11_.height = 26;
         pane.addChild(_loc11_);
         var _loc12_:UISkin = UIManager.getUISkin("black_bg3");
         _loc12_.x = 28;
         _loc12_.y = 89 + this.offY;
         _loc12_.width = 174;
         _loc12_.height = 26;
         pane.addChild(_loc12_);
         var _loc13_:UISkin = UIManager.getUISkin("black_bg3");
         _loc13_.x = 244;
         _loc13_.y = 58 + this.offY;
         _loc13_.width = 174;
         _loc13_.height = 26;
         pane.addChild(_loc13_);
         var _loc14_:UISkin = UIManager.getUISkin("black_bg3");
         _loc14_.x = 244;
         _loc14_.y = 89 + this.offY;
         _loc14_.width = 174;
         _loc14_.height = 26;
         pane.addChild(_loc14_);
         var _loc15_:UISkin = UIManager.getUISkin("gold");
         _loc15_.x = 42;
         _loc15_.y = 98 + this.offY;
         this.addChild(_loc15_);
         var _loc16_:UISkin = UIManager.getUISkin("gold");
         _loc16_.x = 42;
         _loc16_.y = 130 + this.offY;
         this.addChild(_loc16_);
         var _loc17_:UISkin = UIManager.getUISkin("gold");
         _loc17_.x = 257;
         _loc17_.y = 101 + this.offY;
         this.addChild(_loc17_);
         var _loc18_:UISkin = UIManager.getUISkin("gold");
         _loc18_.x = 257;
         _loc18_.y = 129 + this.offY;
         this.addChild(_loc18_);
         var _loc19_:Label = new Label(Globalization.getString("worldBoatBank.4"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc19_.x = 60;
         _loc19_.y = 128 + this.offY;
         this.addChild(_loc19_);
         var _loc20_:Label = new Label(Globalization.getString("card.39"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc20_.x = 60;
         _loc20_.y = 96 + this.offY;
         this.addChild(_loc20_);
         this.cardGoldTF = new Label("",TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         this.cardGoldTF.x = 120;
         this.cardGoldTF.y = 126 + this.offY;
         this.addChild(this.cardGoldTF);
         this.cardGoldTF2 = new Label("",TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         this.cardGoldTF2.x = 97;
         this.cardGoldTF2.y = 94 + this.offY;
         this.addChild(this.cardGoldTF2);
         var _loc21_:Label = new Label(Globalization.getString("card.39"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc21_.x = 276;
         _loc21_.y = 128 + this.offY;
         this.addChild(_loc21_);
         var _loc22_:Label = new Label(Globalization.getString("worldBoatBank.4"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc22_.x = 276;
         _loc22_.y = 99 + this.offY;
         this.addChild(_loc22_);
         this.cardChipTF = new Label("",TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         this.cardChipTF.x = 336;
         this.cardChipTF.y = 98 + this.offY;
         this.addChild(this.cardChipTF);
         this.cardChipTF2 = new Label("",TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         this.cardChipTF2.x = 313;
         this.cardChipTF2.y = 126 + this.offY;
         this.addChild(this.cardChipTF2);
         this.addGoldBtn1 = new Button("",TextFormatLib.format_0xFFFFFF_12px,52,UIManager.getMultiUISkin("addChipblue2"));
         this.addGoldBtn1.x = 15;
         this.addGoldBtn1.y = 240;
         this.addGoldBtn1.text = this.formatTxt(100);
         this.addGoldBtn1.name = String(100);
         pane.addChild(this.addGoldBtn1);
         this.addGoldBtn2 = new Button("",TextFormatLib.format_0xFFFFFF_12px,52,UIManager.getMultiUISkin("addChipyellow2"));
         this.addGoldBtn2.x = 65;
         this.addGoldBtn2.y = 240;
         this.addGoldBtn2.text = this.formatTxt(500);
         this.addGoldBtn2.name = String(500);
         pane.addChild(this.addGoldBtn2);
         this.addGoldBtn3 = new Button("",TextFormatLib.format_0xFFFFFF_12px,52,UIManager.getMultiUISkin("addChipred2"));
         this.addGoldBtn3.x = 115;
         this.addGoldBtn3.y = 240;
         this.addGoldBtn3.text = this.formatTxt(1000);
         this.addGoldBtn3.name = String(1000);
         pane.addChild(this.addGoldBtn3);
         this.addGoldBtn4 = new Button("",TextFormatLib.format_0xFFFFFF_12px,52,UIManager.getMultiUISkin("addChippurple2"));
         this.addGoldBtn4.x = 165;
         this.addGoldBtn4.y = 240;
         this.addGoldBtn4.text = this.formatTxt(2000);
         this.addGoldBtn4.name = String(2000);
         pane.addChild(this.addGoldBtn4);
         this.addChipBtn1 = new Button("",TextFormatLib.format_0xFFFFFF_12px,52,UIManager.getMultiUISkin("addChipblue2"));
         this.addChipBtn1.x = 230;
         this.addChipBtn1.y = 240;
         this.addChipBtn1.text = this.formatTxt(100);
         this.addChipBtn1.name = String(100);
         pane.addChild(this.addChipBtn1);
         this.addChipBtn2 = new Button("",TextFormatLib.format_0xFFFFFF_12px,52,UIManager.getMultiUISkin("addChipyellow2"));
         this.addChipBtn2.x = 280;
         this.addChipBtn2.y = 240;
         this.addChipBtn2.text = this.formatTxt(500);
         this.addChipBtn2.name = String(500);
         pane.addChild(this.addChipBtn2);
         this.addChipBtn3 = new Button("",TextFormatLib.format_0xFFFFFF_12px,52,UIManager.getMultiUISkin("addChipred2"));
         this.addChipBtn3.x = 330;
         this.addChipBtn3.y = 240;
         this.addChipBtn3.text = this.formatTxt(1000);
         this.addChipBtn3.name = String(1000);
         pane.addChild(this.addChipBtn3);
         this.addChipBtn4 = new Button("",TextFormatLib.format_0xFFFFFF_12px,52,UIManager.getMultiUISkin("addChippurple2"));
         this.addChipBtn4.x = 380;
         this.addChipBtn4.y = 240;
         this.addChipBtn4.text = this.formatTxt(2000);
         this.addChipBtn4.name = String(2000);
         pane.addChild(this.addChipBtn4);
         this.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         this.initUI();
         AppFacade.instance.registerMediator(new BankWindowMediator(this));
      }
      
      public function initUI() : void
      {
         this.cardGoldTF2.text = "" + MainData.getInstance().userData.gold_num;
         this.cardGoldTF.text = "" + ModuleData.crossServerShipFightGold;
         this.cardChipTF.text = "" + ModuleData.crossServerShipFightGold;
         this.cardChipTF2.text = "" + MainData.getInstance().userData.gold_num;
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         if(param1.target == this.goldEmptyBtn)
         {
            this.goldTxt.text = "0";
         }
         else if(param1.target == this.chipEmptyBtn)
         {
            this.chipTxt.text = "0";
         }
         else if(param1.target == this.addGoldBtn1)
         {
            this.goldTxt.text = "" + (int(this.goldTxt.text) + int(this.addGoldBtn1.name));
            this.setInputGold();
         }
         else if(param1.target == this.addGoldBtn2)
         {
            this.goldTxt.text = "" + (int(this.goldTxt.text) + int(this.addGoldBtn2.name));
            this.setInputGold();
         }
         else if(param1.target == this.addGoldBtn3)
         {
            this.goldTxt.text = "" + (int(this.goldTxt.text) + int(this.addGoldBtn3.name));
            this.setInputGold();
         }
         else if(param1.target == this.addGoldBtn4)
         {
            this.goldTxt.text = "" + (int(this.goldTxt.text) + int(this.addGoldBtn4.name));
            this.setInputGold();
         }
         else if(param1.target == this.addChipBtn1)
         {
            this.chipTxt.text = "" + (int(this.chipTxt.text) + int(this.addChipBtn1.name));
            this.setInputChip();
         }
         else if(param1.target == this.addChipBtn2)
         {
            this.chipTxt.text = "" + (int(this.chipTxt.text) + int(this.addChipBtn2.name));
            this.setInputChip();
         }
         else if(param1.target == this.addChipBtn3)
         {
            this.chipTxt.text = "" + (int(this.chipTxt.text) + int(this.addChipBtn3.name));
            this.setInputChip();
         }
         else if(param1.target == this.addChipBtn4)
         {
            this.chipTxt.text = "" + (int(this.chipTxt.text) + int(this.addChipBtn4.name));
            this.setInputChip();
         }
         else if(param1.target == this.submitBtn)
         {
            if(int(this.goldTxt.text) <= 0 && int(this.chipTxt.text) <= 0)
            {
               this.close();
               return;
            }
            if(this.goldTxt.text != "0")
            {
               _loc2_ = true;
            }
            else
            {
               _loc2_ = false;
            }
            if(_loc2_)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_WORLD_BANK_IN,{"goldNum":int(this.goldTxt.text)});
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_WORLD_BANK_OUT,{"goldNum":int(this.chipTxt.text)});
            }
            this.close();
         }
         else if(param1.target == this.cancelBtn)
         {
            this.close();
         }
      }
      
      private function setInputGold() : void
      {
         this.chipTxt.text = "0";
         if(MainData.getInstance().userData.gold_num < int(this.goldTxt.text))
         {
            this.goldTxt.text = "" + MainData.getInstance().userData.gold_num;
         }
      }
      
      private function setInputChip() : void
      {
         this.goldTxt.text = "0";
         if(!this.canOut())
         {
            this.chipTxt.text = "0";
            return;
         }
         if(ModuleData.crossServerShipFightGold < int(this.chipTxt.text))
         {
            this.chipTxt.text = "" + ModuleData.crossServerShipFightGold;
         }
      }
      
      private function canOut() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Activity = ActivityManager.getActivityByID(15);
         if(_loc2_.isActive())
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("worldBoatStr.13"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            _loc1_ = false;
         }
         else
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      private function onGoldChangeHandler(param1:Event) : void
      {
         TextInput(param1.currentTarget).text = "" + int(TextInput(param1.currentTarget).text);
         this.setInputGold();
      }
      
      private function onChipChangeHandler(param1:Event) : void
      {
         TextInput(param1.currentTarget).text = "" + int(TextInput(param1.currentTarget).text);
         this.setInputChip();
      }
      
      private function formatTxt(param1:int) : String
      {
         var _loc2_:String = "";
         if(param1 >= 1000 && param1 < 10000)
         {
            _loc2_ = "+" + int(param1 / 1000) + Globalization.getString("card.34");
         }
         else if(param1 >= 10000)
         {
            _loc2_ = "+" + int(param1 / 10000) + Globalization.getString("card.35");
         }
         else
         {
            _loc2_ = "+" + param1;
         }
         return _loc2_;
      }
   }
}

