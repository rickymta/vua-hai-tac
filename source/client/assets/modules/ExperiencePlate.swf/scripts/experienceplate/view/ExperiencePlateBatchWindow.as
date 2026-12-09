package experienceplate.view
{
   import experienceplate.mediator.ExperiencePlateBatchMediator;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ExperiencePlateBatchWindow extends PopUpWindow
   {
      
      public var originalBtn:ImgButton;
      
      public var doubleBtn:ImgButton;
      
      public var tripleBtn:ImgButton;
      
      public var fourfoldBtn:ImgButton;
      
      private var batchLabelTag1:Label;
      
      private var batchLabelTag2:Label;
      
      public var batchInput:TextInput;
      
      private var originalLabel:Label;
      
      private var doubleLabel:Label;
      
      private var tripleLabel:Label;
      
      private var fourfoldLabel:Label;
      
      public var okBtn:Button;
      
      public var cancleBtn:Button;
      
      public var infoAlertText:Label;
      
      public function ExperiencePlateBatchWindow()
      {
         var _loc1_:Sprite = null;
         var _loc2_:DisplayObject = null;
         super(350,270);
         this.isLive = false;
         this.setTitleImageData(AssetManager.getImgData("ExperiencePlateTatchTitle"));
         addChild(_loc2_ = UIManager.getUISkin("pane_bg_light"));
         (_loc2_ as UISkin).setSize(328,200);
         _loc2_.x = 10;
         _loc2_.y = 30;
         addChild(_loc2_ = UIManager.getUISkin("text_bg_11"));
         (_loc2_ as UISkin).setSize(300,160);
         _loc2_.x = 30;
         _loc2_.y = 45;
         addChild(this.originalBtn = new ImgButton(UIManager.getMultiUISkin("ExperiencePlateBallBtnRed")));
         this.originalBtn.x = 50;
         this.originalBtn.y = 65;
         addChild(this.doubleBtn = new ImgButton(UIManager.getMultiUISkin("ExperiencePlateBallBtnRed")));
         this.doubleBtn.x = this.originalBtn.x + 68;
         this.doubleBtn.y = this.originalBtn.y;
         addChild(this.tripleBtn = new ImgButton(UIManager.getMultiUISkin("ExperiencePlateBallBtnRed")));
         this.tripleBtn.x = this.doubleBtn.x + 68;
         this.tripleBtn.y = this.originalBtn.y;
         addChild(this.fourfoldBtn = new ImgButton(UIManager.getMultiUISkin("ExperiencePlateBallBtnRed")));
         this.fourfoldBtn.x = this.tripleBtn.x + 68;
         this.fourfoldBtn.y = this.originalBtn.y;
         addChild(this.originalLabel = new Label(Globalization.getString("experienceplate.8"),TextFormatLib.format_0xffb932_14px_verdana));
         this.originalLabel.x = this.originalBtn.x + 10;
         this.originalLabel.y = this.originalBtn.y + 15;
         addChild(this.doubleLabel = new Label(Globalization.getString("experienceplate.9"),TextFormatLib.format_0xffb932_14px_verdana));
         this.doubleLabel.x = this.doubleBtn.x + 10;
         this.doubleLabel.y = this.doubleBtn.y + 15;
         addChild(this.tripleLabel = new Label(Globalization.getString("experienceplate.10"),TextFormatLib.format_0xffb932_14px_verdana));
         this.tripleLabel.x = this.tripleBtn.x + 10;
         this.tripleLabel.y = this.tripleBtn.y + 15;
         addChild(this.fourfoldLabel = new Label(Globalization.getString("experienceplate.11"),TextFormatLib.format_0xffb932_14px_verdana));
         this.fourfoldLabel.x = this.fourfoldBtn.x + 10;
         this.fourfoldLabel.y = this.fourfoldBtn.y + 15;
         this.originalLabel.mouseEnabled = this.doubleLabel.mouseEnabled = this.tripleLabel.mouseEnabled = this.fourfoldLabel.mouseEnabled = false;
         addChild(this.batchLabelTag1 = new Label(Globalization.getString("experienceplate.12"),TextFormatLib.format_0xffb932_12px));
         this.batchLabelTag1.x = 80;
         this.batchLabelTag1.y = 130;
         addChild(this.batchInput = new TextInput("1",70));
         this.batchInput.x = 152;
         this.batchInput.y = this.batchLabelTag1.y;
         this.batchInput.maxChars = 9;
         addChild(this.batchLabelTag2 = new Label(Globalization.getString("experienceplate.13"),TextFormatLib.format_0xffb932_12px));
         this.batchLabelTag2.x = 230;
         this.batchLabelTag2.y = this.batchLabelTag1.y;
         addChild(this.okBtn = new Button(Globalization.getString("Globalization.37"),TextFormatLib.format_0xFFED89_12px,80));
         this.okBtn.x = 75;
         this.okBtn.y = 165;
         addChild(this.cancleBtn = new Button(Globalization.getString("Globalization.38"),TextFormatLib.format_0xFFED89_12px,80));
         this.cancleBtn.x = 195;
         this.cancleBtn.y = this.okBtn.y;
         addChild(this.infoAlertText = new Label("",TextFormatLib.format_0xFFED89_12px));
         this.infoAlertText.x = 32;
         this.infoAlertText.y = 235;
         AppFacade.instance.registerMediator(new ExperiencePlateBatchMediator(ExperiencePlateBatchMediator.NAME,this));
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ExperiencePlateBatchMediator.NAME);
         super.dispose();
      }
   }
}

