package rondombox.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.text.TextFieldAutoSize;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import rondombox.mediator.RondomBoxOpenMediator;
   import util.Globalization;
   
   public class RondomBoxOpenWindow extends PopUpWindow
   {
      
      public var greenBox:UISkin;
      
      public var purpleBox:UISkin;
      
      public var orangeBox:UISkin;
      
      public var countInput:TextInput;
      
      public var okBtn:Button;
      
      public var alertLabel:Label;
      
      public var greenBoxMc:MovieClip;
      
      public var purpleBoxMc:MovieClip;
      
      public var orangeBoxMc:MovieClip;
      
      public function RondomBoxOpenWindow(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         var _loc5_:DisplayObject = null;
         super(400,230);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("TitlePrompt").bitmapData,-10);
         addChild(_loc5_ = UIManager.getUISkin("pane_bg_light"));
         _loc5_.x = 10;
         _loc5_.y = 30;
         (_loc5_ as UISkin).setSize(380,180);
         addChild(this.greenBox = UIManager.getUISkin("RondomBoxIcon0"));
         addChild(this.purpleBox = UIManager.getUISkin("RondomBoxIcon1"));
         addChild(this.orangeBox = UIManager.getUISkin("RondomBoxIcon2"));
         addChild(this.greenBoxMc = AssetManager.getMc("BronzeBoxBig"));
         addChild(this.purpleBoxMc = AssetManager.getMc("SilverBoxBig"));
         addChild(this.orangeBoxMc = AssetManager.getMc("GoldBoxBig"));
         this.greenBox.x = this.orangeBox.x = this.purpleBox.x = this.greenBoxMc.x = this.purpleBoxMc.x = this.orangeBoxMc.x = 20;
         this.greenBox.y = this.purpleBox.y = this.orangeBox.y = this.greenBoxMc.y = this.purpleBoxMc.y = this.orangeBoxMc.y = 50;
         this.greenBoxMc.gotoAndStop(1);
         this.purpleBoxMc.gotoAndStop(1);
         this.orangeBoxMc.gotoAndStop(1);
         this.greenBoxMc.visible = this.purpleBoxMc.visible = this.orangeBoxMc.visible = false;
         this.greenBoxMc.x += 75;
         this.greenBoxMc.y += 45;
         this.purpleBoxMc.x += 73;
         this.purpleBoxMc.y += 60;
         this.orangeBoxMc.x += 75;
         this.orangeBoxMc.y += 55;
         addChild(this.countInput = new TextInput("",80,TextFormatLib.format_0xFFB932_12px));
         this.countInput.x = 160;
         this.countInput.y = 95;
         addChild(_loc5_ = new Label(Globalization.getString("hero.41"),TextFormatLib.format_0xFFB932_12px));
         _loc5_.x = 250;
         _loc5_.y = 95;
         addChild(this.okBtn = new Button(Globalization.getString("rondombox.1"),null,60,UIManager.getMultiUISkin("btn_topMenu")));
         this.okBtn.x = 280;
         this.okBtn.y = 95;
         addChild(this.alertLabel = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.alertLabel.x = 200;
         this.alertLabel.y = 180;
         this.alertLabel.autoSize = TextFieldAutoSize.CENTER;
         AppFacade.instance.registerMediator(new RondomBoxOpenMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(RondomBoxOpenMediator.NAME);
      }
   }
}

