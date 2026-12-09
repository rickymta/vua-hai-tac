package hire.view.comp
{
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class HireSayWin extends PopUpWindow
   {
      
      public static const NAME:String = "hire.view.comp.HireSayWin";
      
      private var nowNameTxt:Label;
      
      private var newNameLbl:Label;
      
      public var newNameTxt:TextField;
      
      private var nameTxtSkin:UISkin;
      
      public var confirmBtn:Button;
      
      public var cancelBtn:Button;
      
      private var explainLbl:Label;
      
      private var upLbl:Label;
      
      private var downLbl:Label;
      
      private var overDownLbl:Label;
      
      private var maxNumLbl:Label;
      
      public function HireSayWin()
      {
         super(300,220);
         setTitleImageData(UIManager.getUISkin("HireSayTitle").bitmapData,-20);
         this.titleBmp.x += 25;
         this.initUI();
      }
      
      public function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 12;
         _loc1_.y = 35;
         addChild(_loc1_);
         _loc1_.setSize(275,135);
         var _loc2_:UISkin = UIManager.getUISkin("line2");
         _loc2_.x = 15;
         _loc2_.y = 75;
         _loc2_.width = 270;
         addChild(_loc2_);
         this.nowNameTxt = new Label("",TextFormatLib.format_0xffed89_14px,null,true);
         this.nowNameTxt.x = 52 + 45;
         this.nowNameTxt.y = 45;
         this.nowNameTxt.text = Globalization.getString("hireHero.3");
         addChild(this.nowNameTxt);
         this.nameTxtSkin = UIManager.getUISkin("pane_normal");
         addChild(this.nameTxtSkin);
         this.newNameTxt = new TextField();
         this.newNameTxt.width = 150;
         this.newNameTxt.height = 20;
         this.newNameTxt.useRichTextClipboard = false;
         this.newNameTxt.type = TextFieldType.INPUT;
         this.newNameTxt.addEventListener(KeyboardEvent.KEY_UP,this.keyupHandler);
         this.newNameTxt.addEventListener(KeyboardEvent.KEY_DOWN,this.keydownHandler);
         this.newNameTxt.addEventListener(TextEvent.TEXT_INPUT,this.textInputHandler);
         var _loc3_:TextFormat = new TextFormat("Verdana",12,16777215);
         _loc3_.align = "center";
         this.newNameTxt.defaultTextFormat = _loc3_;
         this.newNameTxt.x = (_loc1_.width - this.newNameTxt.width) / 2 + 8;
         this.newNameTxt.y = 95;
         var _loc4_:int = int(XmlManager.mountain_challengeXml.children().attribute("messageLimit"));
         this.newNameTxt.maxChars = _loc4_;
         addChild(this.newNameTxt);
         this.nameTxtSkin.width = this.newNameTxt.width;
         this.nameTxtSkin.height = this.newNameTxt.height;
         this.nameTxtSkin.x = this.newNameTxt.x;
         this.nameTxtSkin.y = this.newNameTxt.y - 2;
         var _loc5_:String = Globalization.getString("hireHero.4");
         var _loc6_:String = StringUtil.substitute(_loc5_,_loc4_);
         this.maxNumLbl = new Label(_loc6_,TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.maxNumLbl.x = (_loc1_.width - this.maxNumLbl.width) / 2 + 13;
         this.maxNumLbl.y = 130;
         addChild(this.maxNumLbl);
         this.confirmBtn = new Button(Globalization.getString("changeName.2"),TextFormatLib.format_0xFFB932_12px,75);
         this.confirmBtn.x = 45;
         this.confirmBtn.y = 175;
         addChild(this.confirmBtn);
         this.confirmBtn.addEventListener(MouseEvent.CLICK,this.setWordHandler);
         this.cancelBtn = new Button(Globalization.getString("Globalization.38"),TextFormatLib.format_0xFFB932_12px,75);
         this.cancelBtn.x = 155;
         this.cancelBtn.y = 175;
         addChild(this.cancelBtn);
         this.cancelBtn.addEventListener(MouseEvent.CLICK,this.closeHandler);
         this.addEvent();
      }
      
      private function closeHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(HireSayWin.NAME))
         {
            PopUpCenter.removePopUp(HireSayWin.NAME);
         }
      }
      
      private function setWordHandler(param1:MouseEvent) : void
      {
         if(this.newNameTxt.text.replace(/\s/g,"") == "")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("servicechallengeworship.23")});
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.TO_SET_MY_WORD_HIRE,this.newNameTxt.text);
         }
      }
      
      private function addEvent() : void
      {
         addEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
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
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

