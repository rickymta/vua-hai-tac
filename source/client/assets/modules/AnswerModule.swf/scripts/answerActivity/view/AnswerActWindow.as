package answerActivity.view
{
   import answerActivity.mediator.AnswerActWindowMediator;
   import flash.events.Event;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   
   public class AnswerActWindow extends PopUpWindow
   {
      
      public var itemIcon:Icon;
      
      private var _groupBg:UISkin;
      
      private var labText:Label;
      
      public var itemConLb:Label;
      
      public var oneLb:Label;
      
      public var secLb:Label;
      
      public var thrLb:Label;
      
      public var upRadioBtn:RadioButton;
      
      public var middleRadioBtn:RadioButton;
      
      public var downRadioBtn:RadioButton;
      
      public var answerType:int = 0;
      
      public var confirmBtn:Button;
      
      public var tab:TabPane;
      
      public var awardLbCon:AwardLbContent;
      
      public var leftNumTodayLb:Label;
      
      public var totelNumLb:Label;
      
      public var itemContent:AwardItemContent;
      
      private var timeLb:Label;
      
      public function AnswerActWindow()
      {
         super(580,420);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("answerTitle").bitmapData,-15);
         this.init();
         AppFacade.instance.registerMediator(new AnswerActWindowMediator(this));
      }
      
      private function init() : void
      {
         this._groupBg = UIManager.getUISkin("answerBg");
         this._groupBg.x = 15;
         this._groupBg.y = 35;
         addChild(this._groupBg);
         this.timeLb = new Label("",TextFormatLib.format_0xFFF000_12px);
         this.timeLb.x = 78;
         this.timeLb.y = 392;
         addChild(this.timeLb);
         var _loc1_:String = XmlManager.answerAct.children()[0].attribute("startTime");
         var _loc2_:String = StringToDate.parseDateToShortString(_loc1_,"chinese",true);
         var _loc3_:String = XmlManager.answerAct.children()[0].attribute("closeTime");
         var _loc4_:String = StringToDate.parseDateToShortString(_loc3_,"chinese",true);
         this.timeLb.text = StringUtil.substitute(Globalization.getString("integralBackModule.9"),_loc2_,_loc4_);
         this.labText = new Label(Globalization.getString("answerAct.1"),TextFormatLib.format_0xFFF000_12px);
         this.labText.x = 255;
         this.labText.y = 40;
         addChild(this.labText);
         this.itemConLb = new Label("",TextFormatLib.format_0xFFF000_12px);
         this.itemConLb.x = this.labText.x + this.labText.width;
         this.itemConLb.y = this.labText.y;
         this.itemConLb.width = 265;
         this.itemConLb.wordWrap = true;
         this.itemConLb.multiline = true;
         addChild(this.itemConLb);
         this.oneLb = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.oneLb.x = 310;
         this.oneLb.y = this.itemConLb.y + 30;
         this.oneLb.width = 225;
         this.oneLb.wordWrap = true;
         this.oneLb.multiline = true;
         addChild(this.oneLb);
         this.secLb = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.secLb.x = this.oneLb.x;
         this.secLb.y = this.oneLb.y + 30;
         this.secLb.width = 225;
         this.secLb.wordWrap = true;
         this.secLb.multiline = true;
         addChild(this.secLb);
         this.thrLb = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.thrLb.x = this.secLb.x;
         this.thrLb.y = this.secLb.y + 30;
         this.thrLb.width = 225;
         this.thrLb.wordWrap = true;
         this.thrLb.multiline = true;
         addChild(this.thrLb);
         this.upRadioBtn = new RadioButton("",null,null,false,UIManager.getMultiUISkin("answerBtn"));
         this.middleRadioBtn = new RadioButton("",null,null,false,UIManager.getMultiUISkin("answerBtn"));
         this.downRadioBtn = new RadioButton("",null,null,false,UIManager.getMultiUISkin("answerBtn"));
         this.upRadioBtn.x = 290;
         this.upRadioBtn.y = this.oneLb.y + 2;
         this.middleRadioBtn.x = this.upRadioBtn.x;
         this.middleRadioBtn.y = this.secLb.y + 2;
         this.downRadioBtn.x = this.upRadioBtn.x;
         this.downRadioBtn.y = this.thrLb.y + 2;
         this.upRadioBtn.gpName = this.middleRadioBtn.gpName = this.downRadioBtn.gpName = "HornChoiceRadio";
         addChild(this.upRadioBtn);
         addChild(this.middleRadioBtn);
         addChild(this.downRadioBtn);
         this.confirmBtn = new Button(Globalization.getString("answerAct.4"),null,70);
         this.confirmBtn.x = 480;
         this.confirmBtn.y = 150;
         addChild(this.confirmBtn);
         this._groupBg = UIManager.getUISkin("group_bg");
         this._groupBg.x = 10;
         this._groupBg.y = 195;
         addChild(this._groupBg);
         this._groupBg.width = 560;
         this._groupBg.height = 195;
         this.tab = new TabPane([Globalization.getString("answerAct.2"),Globalization.getString("answerAct.3")],0,135,20);
         this.tab.Gap = 0;
         this.tab.x = 25;
         this.tab.y = 235;
         addChild(this.tab);
         this._groupBg = UIManager.getUISkin("answerGroupBg");
         this._groupBg.x = 20;
         this._groupBg.y = 230;
         addChild(this._groupBg);
         this._groupBg.width = 535;
         this._groupBg.height = 120;
         this.awardLbCon = new AwardLbContent();
         addChild(this.awardLbCon);
         this.awardLbCon.x = 50;
         this.awardLbCon.y = this._groupBg.y + 25;
         this.itemContent = new AwardItemContent();
         addChild(this.itemContent);
         this.itemContent.x = 35;
         this.itemContent.y = this._groupBg.y + 7;
         this.itemContent.setData();
         this.itemContent.itemScroll.updateUI();
         this.itemContent.visible = false;
         this.leftNumTodayLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.leftNumTodayLb.x = 415;
         this.leftNumTodayLb.y = 358;
         addChild(this.leftNumTodayLb);
         this.totelNumLb = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.totelNumLb.x = 45;
         this.totelNumLb.y = this.leftNumTodayLb.y;
         addChild(this.totelNumLb);
         this.upRadioBtn.addEventListener(ButtonEvent.Button_turnOn,this.upRadioHandler);
         this.middleRadioBtn.addEventListener(ButtonEvent.Button_turnOn,this.middleRadioHandler);
         this.downRadioBtn.addEventListener(ButtonEvent.Button_turnOn,this.downRadioHandler);
      }
      
      private function upRadioHandler(param1:Event) : void
      {
         this.answerType = 1;
      }
      
      private function middleRadioHandler(param1:Event) : void
      {
         this.answerType = 2;
      }
      
      private function downRadioHandler(param1:Event) : void
      {
         this.answerType = 3;
      }
      
      override public function close() : void
      {
         super.close();
         this.dispose();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.itemContent.dispose();
         this.awardLbCon.dispose();
         AppFacade.instance.removeMediator(AnswerActWindowMediator.NAME);
      }
   }
}

