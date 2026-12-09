package user.view
{
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.TextEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;
   import game.Environment;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import user.mediator.UnameChangeMediator;
   import util.Globalization;
   
   public class UnameChangeWindow extends PopUpWindow
   {
      
      private var nowNameLbl:Label;
      
      private var nowNameTxt:Label;
      
      private var newNameLbl:Label;
      
      public var newNameTxt:TextField;
      
      private var nameTxtSkin:UISkin;
      
      public var confirmBtn:Button;
      
      private var explainLbl:Label;
      
      private var upLbl:Label;
      
      private var downLbl:Label;
      
      private var overDownLbl:Label;
      
      private var goldRadio:RadioButton;
      
      private var propRadio:RadioButton;
      
      private var textbg1:UISkin;
      
      private var textbg2:UISkin;
      
      private var proLbl:Label;
      
      private var goldLbl:Label;
      
      private var proNameLbl:Label;
      
      private var costGoldNum:Label;
      
      private var glbl:Label;
      
      private var costProNum:Label;
      
      public var costNumGold:int;
      
      public var changeType:int = 1;
      
      public var needCostNumPro:int;
      
      public var ownNumPro:int;
      
      private var proPid:Number;
      
      private var maxNumLbl:Label;
      
      public function UnameChangeWindow()
      {
         super(425,410);
         setTitleImageData(UIManager.getUISkin("title_changeName").bitmapData);
         this.initUI();
         AppFacade.instance.registerMediator(new UnameChangeMediator(this));
      }
      
      public function initUI() : void
      {
         var _loc4_:int = 0;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 18;
         _loc1_.y = 40;
         addChild(_loc1_);
         _loc1_.setSize(390,250);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.x = 18;
         _loc2_.y = 300;
         addChild(_loc2_);
         _loc2_.setSize(390,90);
         this.nowNameLbl = new Label(Globalization.getString("changeName.20"),TextFormatLib.format_0xFFB932_12px);
         this.nowNameLbl.x = (_loc1_.width - this.nowNameLbl.width) / 2 + 18;
         this.nowNameLbl.y = 68;
         addChild(this.nowNameLbl);
         this.nowNameTxt = new Label("",TextFormatLib.greenBig_14px,null,false);
         this.nowNameTxt.x = (_loc1_.width - this.nowNameTxt.width) / 2 + 18;
         this.nowNameTxt.y = 90;
         var _loc3_:TextFormat = new TextFormat();
         _loc3_.align = "center";
         this.nowNameTxt.defaultTextFormat = _loc3_;
         this.nowNameTxt.text = MainData.getInstance().userData.uname;
         this.nowNameTxt.width = 94;
         addChild(this.nowNameTxt);
         this.newNameLbl = new Label(Globalization.getString("changeName.21"),TextFormatLib.format_0xFFB932_12px);
         this.newNameLbl.x = (_loc1_.width - this.newNameLbl.width) / 2 + 18;
         this.newNameLbl.y = 120;
         addChild(this.newNameLbl);
         if(!Environment.loadingParams.hasOwnProperty("maxChars"))
         {
            _loc4_ = 6;
         }
         else
         {
            _loc4_ = int(Environment.loadingParams.maxChars);
         }
         this.nameTxtSkin = UIManager.getUISkin("pane_normal");
         addChild(this.nameTxtSkin);
         this.newNameTxt = new TextField();
         this.newNameTxt.width = 265;
         this.newNameTxt.height = 30;
         this.newNameTxt.useRichTextClipboard = false;
         this.newNameTxt.type = TextFieldType.INPUT;
         this.newNameTxt.addEventListener(KeyboardEvent.KEY_UP,this.keyupHandler);
         this.newNameTxt.addEventListener(KeyboardEvent.KEY_DOWN,this.keydownHandler);
         this.newNameTxt.addEventListener(TextEvent.TEXT_INPUT,this.textInputHandler);
         var _loc5_:TextFormat = new TextFormat("Verdana",16,16759090);
         _loc5_.align = "center";
         this.newNameTxt.defaultTextFormat = _loc5_;
         this.newNameTxt.x = (_loc1_.width - this.newNameTxt.width) / 2 + 18;
         this.newNameTxt.y = 157;
         this.newNameTxt.maxChars = _loc4_;
         addChild(this.newNameTxt);
         this.nameTxtSkin.width = this.newNameTxt.width;
         this.nameTxtSkin.height = this.newNameTxt.height;
         this.nameTxtSkin.x = this.newNameTxt.x;
         this.nameTxtSkin.y = this.newNameTxt.y - 4;
         var _loc6_:String = Globalization.getString("changeName.1");
         var _loc7_:String = StringUtil.substitute(_loc6_,_loc4_);
         this.maxNumLbl = new Label(_loc7_,TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.maxNumLbl.x = (_loc1_.width - this.maxNumLbl.width) / 2 + 18;
         this.maxNumLbl.y = 187;
         addChild(this.maxNumLbl);
         this.confirmBtn = new Button(Globalization.getString("changeName.2"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.confirmBtn.x = 310;
         this.confirmBtn.y = 240;
         addChild(this.confirmBtn);
         this.explainLbl = new Label(Globalization.getString("changeName.3"),TextFormatLib.format_verdana_0xffed89_12px);
         this.explainLbl.x = 22;
         this.explainLbl.y = 303;
         addChild(this.explainLbl);
         this.upLbl = new Label(Globalization.getString("changeName.4"),TextFormatLib.format_0xFFB932_12px);
         this.upLbl.x = 27;
         this.upLbl.y = 323;
         addChild(this.upLbl);
         this.downLbl = new Label(Globalization.getString("changeName.5"),TextFormatLib.format_0xFFB932_12px);
         this.downLbl.x = 27;
         this.downLbl.y = 342;
         addChild(this.downLbl);
         this.overDownLbl = new Label(Globalization.getString("changeName.6"),TextFormatLib.format_0xFFB932_12px);
         this.overDownLbl.x = 27;
         this.overDownLbl.y = 361;
         addChild(this.overDownLbl);
         this.textbg1 = UIManager.getUISkin("text_bg_2");
         this.textbg1.setSize(270,28);
         this.textbg1.x = 20;
         this.textbg1.y = 210;
         this.textbg2 = UIManager.getUISkin("text_bg_2");
         this.textbg2.setSize(270,28);
         this.textbg2.x = 20;
         this.textbg2.y = 240;
         addChild(this.textbg1);
         addChild(this.textbg2);
         this.goldRadio = new RadioButton("");
         this.propRadio = new RadioButton("");
         this.propRadio.x = 40;
         this.propRadio.y = 215;
         this.goldRadio.x = 40;
         this.goldRadio.y = 246;
         this.propRadio.isCheck = true;
         this.goldRadio.gpName = this.propRadio.gpName = "UnameChangeRadio";
         addChild(this.goldRadio);
         addChild(this.propRadio);
         this.proLbl = new Label(Globalization.getString("changeName.7"),TextFormatLib.format_0xFFB932_12px);
         this.proLbl.x = 60;
         this.proLbl.y = 215;
         addChild(this.proLbl);
         this.goldLbl = new Label(Globalization.getString("changeName.8"),TextFormatLib.format_0xFFB932_12px);
         this.goldLbl.x = 60;
         this.goldLbl.y = 246;
         addChild(this.goldLbl);
         this.proNameLbl = new Label(Globalization.getString("changeName.9"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.proNameLbl.x = this.proLbl.x + this.proLbl.width + 1;
         this.proNameLbl.y = 215;
         addChild(this.proNameLbl);
         this.costGoldNum = new Label("",TextFormatLib.format_0xFFF600_12px_verdana,[FilterLib.glow_0x272727]);
         this.costGoldNum.x = this.goldLbl.x + this.goldLbl.width + 1;
         this.costGoldNum.y = 246;
         addChild(this.costGoldNum);
         this.glbl = new Label(Globalization.getString("changeName.10"),TextFormatLib.format_0xFFB932_12px);
         this.glbl.x = this.costGoldNum.x + this.costGoldNum.width + 30;
         this.glbl.y = 246;
         addChild(this.glbl);
         this.costProNum = new Label("",TextFormatLib.format_verdana_0xff0000_12px,[FilterLib.glow_0x272727]);
         this.costProNum.x = this.proNameLbl.x + this.proNameLbl.width + 1;
         this.costProNum.y = 215;
         addChild(this.costProNum);
         this.refreshDate();
         this.addEvent();
      }
      
      private function addEvent() : void
      {
         addEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
         this.propRadio.addEventListener(ButtonEvent.Button_turnOn,this.proHandler);
         this.goldRadio.addEventListener(ButtonEvent.Button_turnOn,this.goldHandler);
      }
      
      private function proHandler(param1:Event) : void
      {
         this.changeType = 1;
      }
      
      private function goldHandler(param1:Event) : void
      {
         this.changeType = 2;
      }
      
      private function addToStageHandler(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
         this.stage.focus = this.newNameTxt;
      }
      
      private function textInputHandler(param1:TextEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:RegExp = null;
         if(param1.text == "\n")
         {
            param1.preventDefault();
            param1.stopPropagation();
         }
         else
         {
            _loc2_ = this.newNameTxt.caretIndex;
            _loc3_ = "\n";
            _loc4_ = "";
            _loc5_ = param1.text;
            _loc6_ = new RegExp(_loc3_,"g");
            if(_loc6_.test(param1.text))
            {
               param1.preventDefault();
            }
            else
            {
               _loc3_ = "\r";
               _loc6_ = new RegExp(_loc3_,"g");
               if(_loc6_.test(param1.text))
               {
                  param1.preventDefault();
               }
            }
            this.newNameTxt.setSelection(_loc2_,_loc2_);
         }
      }
      
      private function keyupHandler(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
         if(param1.keyCode == Keyboard.ENTER)
         {
            return;
         }
      }
      
      private function keydownHandler(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
         if(param1.keyCode == Keyboard.ENTER)
         {
            return;
         }
      }
      
      public function updateProNum() : void
      {
         this.costNumGold = XmlManager.nameChangeXML.name_exchange.@needbasegold;
         var _loc1_:Array = XmlManager.nameChangeXML.name_exchange.@needgoods.split("|");
         this.proPid = Number(_loc1_[0]);
         this.needCostNumPro = Number(_loc1_[1]);
         this.ownNumPro = MainData.getInstance().bagData.userBag.numItems(this.proPid);
         if(this.ownNumPro >= this.needCostNumPro)
         {
            this.costProNum.defaultTextFormat = TextFormatLib.format_0xFFF600_12px_verdana;
         }
         else
         {
            this.costProNum.defaultTextFormat = TextFormatLib.format_verdana_0xff0000_12px;
         }
         this.costProNum.setText(this.ownNumPro + "/" + this.needCostNumPro);
         this.costGoldNum.setText(this.costNumGold.toString());
      }
      
      public function refreshDate() : void
      {
         this.updateProNum();
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(UnameChangeMediator.NAME);
      }
   }
}

